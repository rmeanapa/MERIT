"""Prepare model data and Fortran routines from pinned author releases at build time."""
import io
import re
import tarfile
import textwrap
import zipfile
import zlib

import numpy as np

from scripts.format_fortran import format_source_text, normalize_procedures, remove_terminal_returns


def module(name, entry, constants, procedures):
    source = (f"! Generated from the authors' release; see the adjacent surface license.\nmodule {name}\n"
            "    use chempeslib_kinds, only: wp\n"
            "    use, intrinsic :: ieee_arithmetic, only: ieee_quiet_nan, ieee_value\n"
            f"    implicit none\n    private\n    public :: {entry}\n{constants}\n    contains\n\n"
            f"{procedures}\nend module {name}\n")
    source = normalize_procedures(source)
    source = "\n".join(remove_terminal_returns(source.splitlines())) + "\n"
    return format_source_text(source)



def array(name, values):
    numbers = [format(v, ".17e") + "_wp" for v in values]
    rows = textwrap.wrap(", ".join(numbers), 100, break_long_words=False, break_on_hyphens=False)
    return (f"    real(wp), parameter :: {name}(*) = [ &\n"
            + " &\n".join("        " + row for row in rows) + " ]\n")


def fixed_statements(text):
    statements = []
    for raw in text.splitlines():
        if not raw or raw[0].lower() in "c*!" or not raw.strip() or raw.lstrip().startswith("!"):
            continue
        code = raw.split("!")[0].rstrip()
        if len(code) <= 6:
            continue
        if code[5] not in " 0":
            statements[-1] += code[6:].strip().lower()
        else:
            statements.append((code[:5].strip() + " " + code[6:].strip()).strip().lower())
    return statements


def fhf(pdf):
    lines = []
    for stream in re.findall(rb"stream\r?\n(.*?)\r?\n?endstream", pdf, re.S):
        try:
            page = zlib.decompress(stream)
        except zlib.error:
            continue
        rows = {}
        for baseline, literal in re.findall(rb"[-.\d]+ ([-.\d]+)\s+Tm\s+/TT1\s+1\s+Tf\s+\(((?:\\.|[^()\\])*)\)\s*Tj", page):
            rows.setdefault(baseline, []).append(re.sub(rb"\\([()\\])", rb"\1", literal).decode("latin1"))
        lines.extend("".join(parts).rstrip() for parts in rows.values())
    routines = "\n".join(fixed_statements("\n".join(lines))).split("\nend\n")
    procedures = []
    for routine in routines:
        if not routine.strip():
            continue
        lines = routine.splitlines()
        header = lines.pop(0).replace("real*8", "real(wp)")
        args = header[header.index("(" ,header.index("function") if "function" in header else 0)+1:-1].split(",")
        shape = {}
        for line in lines:
            if line.startswith("dimension "):
                shape.update(re.findall(r"(\w+)\(([^)]+)\)", line))
        body = [l for l in lines if not l.startswith(("implicit ", "dimension ")) and l not in ("return", "end")]
        words = set(re.findall(r"\b[a-z]\w*\b"," ".join(body+args)))
        words -= set("acos call cos do else endif enddo eq exp ff fhfm ge if le sin sp sqrt swhf swff tanh th then v2b".split())
        words.update(args)
        if "function" in header:
            words.discard(re.search(r"function (\w+)",header)[1])
        variables = sorted(words-{"i"})
        declarations = textwrap.wrap(", ".join(v+"("+shape[v]+")" if v in shape else v for v in variables), 95)
        declarations = " &\n            ".join(declarations)
        procedures.append("    !> @brief Evaluate a term of the Cornaton–Marquardt bifluoride fit.\n    "+header
                          +"\n        real(wp) :: "+declarations+"\n"+("        integer :: i\n" if "i" in words else "")
                          +"\n".join("        "+l for l in body)+"\n    end "+("function" if "function" in header else "subroutine"))
    return module("chempeslib_fhfm_cm_fit", "fhfm", "", "\n\n".join(procedures))


def n2op(archive):
    constants = ""; procedures = []
    with zipfile.ZipFile(archive) as source:
        for key, n, inputs in [("noplus", 6, 1), ("n2", 6, 1), ("n2o", 15, 3)]:
            weights, biases = [np.loadtxt(io.BytesIO(source.read(key+"_"+suffix+".txt"))).ravel()
                               for suffix in ("weights", "biases")]
            assert weights.size == inputs*n+n*n+n and biases.size == 2*n+1
            constants += array("weights_"+key, weights) + array("biases_"+key, biases)
            procedures.append(f"""    !> @brief Evaluate the published {key} tanh network.
    pure function network_{key}( q ) result(energy)
        real(wp), intent(in) :: q({inputs})
        real(wp) :: energy, a({n}), b({n})
        integer  :: i
        do i = 1, {n}
            a(i) = tanh(dot_product(weights_{key}((i-1)*{inputs}+1:i*{inputs}),q)+biases_{key}(i))
        enddo
        do i = 1, {n}
            b(i) = tanh(dot_product(weights_{key}({inputs*n}+(i-1)*{n}+1:{inputs*n}+i*{n}),a)+biases_{key}({n}+i))
        enddo
        energy = dot_product(weights_{key}({inputs*n+n*n+1}:),b)+biases_{key}({2*n+1})
    end function network_{key}""")
    procedures.append("""    !> @brief Combine the three-body PIP network with the two diatomic asymptotes in hartree.
    pure function energy_at( q ) result(energy)
        real(wp), intent(in) :: q(3,3)
        real(wp) :: r(3), y(3), energy, switch(3)
        ! Preserve the original binary32 literals used when the published network was trained.
        r = real(0.5291772083,wp)*[norm2(q(1,:)-q(2,:)),norm2(q(1,:)-q(3,:)),norm2(q(2,:)-q(3,:))]
        y = exp(-real(0.8,wp)*r)
        switch = 1.0_wp-0.5_wp*(1.0_wp+tanh(r-real(4.3,wp))/real(0.95,wp))
        energy = (network_n2o([(y(1)+y(2))/2,y(1)*y(2),y(3)])*product(switch) + &
            network_noplus(r(1:1))+network_noplus(r(2:2))+network_n2(r(3:3)))*real(0.03674931,wp)
    end function energy_at""")
    return module("chempeslib_n2op_quartet_fit", "energy_at", constants, "\n\n".join(procedures))


def working_precision(statement):
    """Preserve the release's double literals and math at the library working kind."""
    def literal(match):
        mantissa, exponent = match.groups()
        if int(exponent):
            return f"{mantissa}e{exponent}_wp"
        if "." not in mantissa:
            mantissa += ".0"
        return mantissa + "_wp"

    statement = re.sub(r"(?<!\w)(\d+\.?\d*|\.\d+)d([+-]?\d+)", literal, statement)
    statement = re.sub(r"\bd(abs|acos|cos|exp|sin|sqrt)\(", r"\1(", statement)
    return statement


def narb(archive):
    with zipfile.ZipFile(archive) as outer, tarfile.open(fileobj=io.BytesIO(outer.read("PES-Program.tar"))) as source:
        files = {m.name: source.extractfile(m).read().decode("latin1") for m in source.getmembers() if m.isfile()}
    constants = ""; procedures = []
    for key in "abc":
        values = np.array([float(v) for v in files[f"W{key}.txt"].lower().split("tansig")[0].split()])
        assert len(values) == 4317, len(values)
        # Split to keep each Fortran statement within the continuation limit.
        chunks = [f"w{key}{i}" for i in range(0,len(values),400)]
        for i, label in zip(range(0,len(values),400),chunks):
            constants += array(label, values[i:i+400])
        constants += f"    real(wp), parameter :: w{key}(*) = [ &\n        "+", ".join(chunks)+" ]\n"
    for key in ("na2","rb2","narb"):
        xy = np.loadtxt(io.StringIO(files[key+"_ab_con.txt"]))
        constants += array("x_"+key, xy[:,0])+array("y_"+key,xy[:,1])
        procedures.append(f"""    !> @brief Interpolate the published {key} dimer potential.
    function v_{key}( r ) result(energy)
        use chempeslib_interpolation, only: cubic_spline_coefficients, evaluate_cubic_spline
        real(wp), intent(in) :: r
        real(wp) :: energy, second(size(x_{key}))
        call cubic_spline_coefficients(x_{key},y_{key},1.e30_wp,1.e30_wp,second)
        call evaluate_cubic_spline(x_{key},y_{key},second,r,energy)
    end function v_{key}""")
    procedures.append("""    !> @brief Apply the 32–50–50–1 network and restore the published wavenumber scale.
    function network( x, w ) result(value)
        real(wp), intent(in) :: x(32), w(4317)
        real(wp) :: value, a(50), b(50), features(32), ranges(2,32)
        ranges = reshape(w(4252:4315),[2,32])
        features = 2*(x-ranges(1,:))/(ranges(2,:)-ranges(1,:))-1
        a = tanh(matmul(features,reshape(w(1:1600),[32,50]))+w(1601:1650))
        b = tanh(matmul(a,reshape(w(1651:4150),[50,50]))+w(4151:4200))
        value = (w(4317)-w(4316))*(dot_product(w(4201:4250),b)+w(4251)+1)/2+w(4316)
    end function network""")
    sr=fixed_statements(files["1-sr_nnpes.F90"])
    sr=sr[:sr.index("subroutine nnfit_1(ndim,ntot,r0,vx)")]+sr[sr.index("subroutine bemsav(x,p)"):]
    for i,key in enumerate("abc",1):
        sr=[f"v{key}(1) = network(txinput,w{key})" if l.startswith(f"call nnfit_{i}(") else l for l in sr]
    coords=fixed_statements(files["coordinate.f"])
    segments=[sr, *[fixed_statements(files[f]) for f in ("2-narbnarb_lrpes.f","3-na2rb2_lrpes.f")],
              coords[coords.index("subroutine ctstojcb(mass,ctsq,jcbq)"):coords.index("subroutine change_atoms_order_q(q1,q2)")],
              fixed_statements(files["pes_interface.f"])]
    # Separate the last dispersion term at an additive boundary in both asymptotes.
    # The legacy continuation lines form one expression longer than 132 columns.
    for segment in segments:
        lines=[]
        for l in segment:
            if l == "integer i,j" and segment is sr:
                continue
            l = l.replace("u_el,u_ind,u_disp,vdd,vdq,vqq,vdo", "u_el,u_ind,u_disp")
            if l == "real*8 u_dd,u_dq1,u_dq2,u_qq":
                l = "real*8 u_qq"
            if l.startswith("term(1)=-1.5d0") and len(l) > 115:
                l = l.replace("+1.5d0*gaa*gab", " &\n            +1.5d0*gaa*gab")
            if l == "cosine=q1q2/(absq1*absq2)":
                l = "cosine=1.0_wp"
            if l == "if(absq1.le.1.d-8.or.absq2.le.1.d-8) then":
                l = "if(absq1>1.e-8_wp.and.absq2>1.e-8_wp)then"
            if l == "cosine=1.d0":
                l = "cosine=max(-1.0_wp,min(1.0_wp,q1q2/(absq1*absq2)))"
            if "external" in l or l.startswith("include "):
                continue
            if l.startswith("function "): current=l.split("(")[0].split()[1]
            if " stop " in l:
                l=l.split(" stop ")[0]+f" then\n            {current} = ieee_value(0.0_wp,ieee_quiet_nan)\n            return\n        endif"
            if l.startswith("stop "): l="vtot = ieee_value(0.0_wp,ieee_quiet_nan)"
            if l.startswith("data mass"): continue
            if l=="real*8 :: mass1(4),mass2(4)":
                l="real(wp), parameter :: mass1(4) = [23,87,23,87], mass2(4) = [23,23,87,87]"
            if "goto 1010" in l:
                l=l.replace("goto 1010","then\n            vpes = vcut\n            return\n        endif")
            if l.startswith("1010 "): continue
            l=l.replace("real*8","real(wp)").replace("double precision","real(wp)")
            l = re.sub(r"^(real\(wp\)|integer)\s+(?!::)(?=\w)", r"\1 :: ", l)
            if re.match(r"(function|subroutine) ",l):
                lines.append("\n    !> @brief Evaluate the "+l.split("(")[0].split()[1]+" part of the sodium-rubidium fit.")
            lines.append("        "+working_precision(l))
        procedures.append("\n".join(lines))
    return module("chempeslib_na2rb2_liu_fit","pes_interface",constants,"\n\n".join(procedures))


def heh2p_sahoo(archive_path):
    """Extract the 2024 HeH2+ AP fit, retaining the release's default-real rounding."""
    with tarfile.open(archive_path) as archive:
        source = archive.extractfile("pes_heh2p.f90").read().decode("ascii").lower()

    def indexed(pattern, count):
        matches = re.findall(pattern, source)
        if [int(i) for i, _ in matches] != list(range(1, count + 1)):
            raise ValueError("Incomplete or unordered HeH2+ parameter table")
        return [s for _, s in matches]

    lines = ["! Fit data from Sahoo et al.; see HeH2p_AP_LR_2024.license.",
             "module chempeslib_heh2p_sahoo_parameters", "    use chempeslib_kinds, only: wp",
             "    implicit none", "    private",
             "    public :: heh, hh, powers, copies, coefficients, decay"]
    for name, routine in (("heh", "heh"), ("hh", "h2")):
        body = source.split("subroutine aguado_paniagua_"+routine+"(", 1)[1].split("end subroutine", 1)[0]
        values = re.findall(r"^\s*a\((\d+)\)\s*=\s*(\S+)", body, re.M)
        if [int(i) for i, _ in values] != list(range(1,14)):
            raise ValueError("Incomplete HeH2+ pair fit")
        lines.append(array(name, [float(v.replace("d", "e")) for _, v in values]).rstrip())
    indices = [indexed(r"i"+str(j)+r"\(\s*(\d+)\)/\s*(\d+)/", 78) for j in (1,3,2,4)]
    powers = ", ".join(v for term in zip(*indices[:3]) for v in term)
    lines.append("    integer, parameter :: powers(3,78) = reshape([ &\n        "
                 + " &\n        ".join(textwrap.wrap(powers, 96))+" ], [3, 78])")
    lines.append("    integer, parameter :: copies(78) = [ &\n        "
                 + " &\n        ".join(textwrap.wrap(", ".join(indices[3]), 96))+" ]")
    # E-exponent literals in the authors' DATA and VEX statements are binary32 before widening.
    values = indexed(r"data cf\(\s*(\d+)\)/([^/]+)/", 78)
    decay = re.findall(r"^\s*vex[12]=([^\s]+)", source, re.M)
    if len(decay) != 2:
        raise ValueError("Expected two three-body damping exponents")
    for name, table in (("coefficients", values), ("decay", [decay[0], decay[0], decay[1]])):
        lines.append(array(name, [float(np.float32(v)) for v in table]).rstrip())
    return "\n".join(lines)+"\nend module chempeslib_heh2p_sahoo_parameters\n"


def h2o_esa(source_path):
    """Prepare the ESS short-range coefficients and the initialized Legendre interpolation."""
    import math

    source = source_path.read_text().lower()

    def data(name, count):
        blocks = re.findall(r"\bdata\s+"+name+r"/([^/]+)/", source)
        if not blocks:
            raise ValueError(f"Missing ESA {name} table")
        text = blocks[-1]
        vals = re.findall(r"[-+]?(?:\d*\.\d+|\d+\.?)(?:[de][-+]?\d+)?", text)
        if len(vals) != count:
            raise ValueError(f"Expected {count} values in the ESA {name} table")
        return [float(x.replace("d","e")) for x in vals]

    # RINTI constructs its angular basis in default REAL, then solves in double precision.
    f32 = np.float32
    nodes = []
    for degrees in data("gamma", 5):
        x = f32(math.cos(float(f32(1.7453292e-2)*f32(degrees))))
        basis = [f32(1), x]
        for n in range(2, 5):
            product = x*basis[-1]
            basis.append(product+product-basis[-2]+(basis[-2]-product)/f32(n))
        nodes.append(basis)
    table = np.array(data("b",30), dtype=np.float32).astype(float).reshape((5,6),order="F")
    fitted = np.linalg.solve(np.array(nodes,dtype=float),table)
    # Round well below the precision of the released angular interpolation.
    fitted = [float(f"{v:.11f}") for v in fitted.ravel(order="F")]
    return ("! Engel-Schinke-Staemmler fit. See H2O_ESA_1988.license.\n"
            "module chempeslib_h2o_esa_parameters\n    use chempeslib_kinds, only: wp\n"
            "    implicit none\n    private\n    public :: short_fit, angular_fit\n"
            +array("short_fit",data("c",50))+array("angular_fit",fitted)
            +"end module chempeslib_h2o_esa_parameters\n")


def mizatep(archive_path):
    """Extract the ground-state polynomial and pair parameters at author precision."""
    with tarfile.open(archive_path) as archive:
        source = archive.extractfile("1H3_p__MiZATeP_PES.f").read().decode().lower()
        adiabatic = archive.extractfile("f.31.symAC").read().decode().splitlines()
    def table(label, text, pattern):
        values = re.findall(pattern, text)
        return array(label, [float(v.replace("d", "e")) if "d" in v else float(np.float32(v)) for v in values])
    def literals(section):
        return re.findall(r"[-+]?\d*\.\d+(?:[ed][-+]?\d+)?", section)
    def data_block(label, section):
        return array(label, [float(np.float32(v)) for v in literals(section)])
    body = data_block("three", source.split("data x /")[1].split("/")[0])
    body += data_block("rel", "-" + source.split("data cv/-")[1].split("/")[0])
    body += array("adi", [float(row[:20]) for row in adiabatic[:98]])
    for label, marker in (("neutral", "function pothhx(r)"), ("ion", "function xh2pd(r)")):
        section = source.split(marker)[1].split("      return")[0]
        body += table(label+"_ai", section, r"(?m)^\s*ai\(\d+\)\s*=\s*([^\s]+)")
        body += table(label+"_c", section, r"(?m)^\s*c\(\d+\)\s*=\s*([^\s]+)")
    section = source.split("function ah2pd(r)")[1].split("v=coef")[0]
    body += table("gap", section, r"(?m)^\s*coef\(\s*\d+\s*\)\s*=\s*([^\s]+)")
    return ("module chempeslib_mizatep_parameters\n    use chempeslib_kinds, only: wp\n"
            "    implicit none\n    private\n    public :: three, rel, adi, neutral_ai, neutral_c, ion_ai, ion_c, gap\n"
            + body + "end module chempeslib_mizatep_parameters\n")


def ar2hp(source, coefficients):
    """Embed the ordered PIP table and encapsulate Koner's radial evaluator."""
    rows = [line.split() for line in coefficients.read_text().splitlines() if line.strip()]
    if len(rows) != 255 or [int(row[0]) for row in rows] != list(range(1, 256)):
        raise ValueError("Unexpected Ar2H+ polynomial table")
    constants = "    integer, parameter :: nc = 255\n"
    constants += array("a", [float(row[4]) for row in rows])
    indices = ", ".join(str(int(v)) for row in rows for v in row[1:4])
    constants += "    integer, parameter :: indx(3,nc) = reshape([ &\n" + " &\n".join(
        "        " + row for row in textwrap.wrap(indices, 96)) + " ], [3,nc])\n"
    body = source.read_text().lower().split("subroutine ar2hpes", 1)[1]
    body = "subroutine ar2hpes" + body.replace("use triatomic", "")
    body = re.sub(r"real\*8,dimension\(:\)([^:\n]*)::", r"real(wp)\1 ::", body)
    body = body.replace("real*8", "real(wp)").replace("dexp(", "exp(").replace("dfloat(", "real(")
    body = re.sub(r"(\d)d0\b", r"\1_wp", body)
    body = body.replace("x1, f2n,", "x1,").replace("dylong, df2n,", "dylong,")
    body = body.replace(",fact,sum2", ",sum2").replace("sum1,fact", "sum1")
    body = body.replace("integer::i,j\n", "integer::i\n")
    body = body.replace("subroutine ar2_pes(x,ener,der1)", "subroutine ar2_pes(x,ener,der1)\n"
                        "use chempeslib_legacy_units, only: published_hartree_to_kcal_mol")
    body = body.replace("627.509_wp", "published_hartree_to_kcal_mol")
    return module("chempeslib_ar2hp_fit", "ar2hpes", constants, body)

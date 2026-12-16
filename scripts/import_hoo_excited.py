"""Embed the ragged angular splines and long-range parameters from Smite."""
import re
from pathlib import Path

from scripts.format_fortran import format_source_text

from scripts.import_reactive_fits import fixed_statements


def curvature(x, y):
    """Second derivatives of the released zero-end-slope cubic interpolant."""
    n = len(x)
    z = [-0.5] * n
    u = [3*(y[1]-y[0])/(x[1]-x[0])**2] * n
    for i in range(1, n-1):
        span = x[i+1]-x[i-1]
        sig = (x[i]-x[i-1])/span
        p = sig*z[i-1]+2
        z[i] = (sig-1)/p
        slope = (y[i+1]-y[i])/(x[i+1]-x[i])-(y[i]-y[i-1])/(x[i]-x[i-1])
        u[i] = (6*slope/span-sig*u[i-1])/p
    z[-1] = (-3*(y[-1]-y[-2])/(x[-1]-x[-2])**2-0.5*u[-2])/(0.5*z[-2]+1)
    for i in reversed(range(n-1)):
        z[i] = z[i]*z[i+1]+u[i]
    return z


def generate(source, grid, long_range):
    constants = []
    def table(name, values):
        v = list(values)
        integer = all(isinstance(n, int) for n in v)
        kind = "integer" if integer else "real(wp)"
        blocks = []
        for start in range(0, len(v), 192):
            part = v[start:start+192]
            block = f"{name}_{start//192}"
            blocks.append(block)
            numbers = [str(n) if integer else f"{n:.17e}_wp" for n in part]
            lines = [", ".join(numbers[i:i+3]) for i in range(0,len(part),3)]
            constants.append(f"{kind}, parameter :: {block}(*) = [ &\n"+", &\n".join(lines)+" ]")
        constants.append(f"{kind}, parameter :: {name}(*) = [ &\n"+", &\n".join(blocks)+" ]")
    groups = {}
    for line in Path(grid).read_text().splitlines():
        _, r,s,t,v = map(float,line.split())
        if r+s+t:
            groups.setdefault((r,s),[]).append((t,min(v+150.7148428,12/27.2114)))
    roo=sorted({r for r,s in groups}); roh=sorted({s for r,s in groups})
    offsets=[1]; angles=[]; energies=[]; second=[]
    for r in roo:
        for s in roh:
            t,v=zip(*groups[r,s])
            angles.extend(t); energies.extend(v); second.extend(curvature(t,v)); offsets.append(len(angles)+1)
    for key, val in [('roo',roo),('roh',roh),('offset',offsets),('angles',angles),('energies',energies),('second',second)]:
        table(key,val)
    lines=[l for l in Path(long_range).read_text().splitlines() if l.strip()]
    table('rl',[float(l.split()[-1]) for l in lines[::4]])
    table('coeff',[float(n) for l in lines if ':' in l for n in l.split(':')[1].split()])
    text=Path(source).read_text().expandtabs(8)
    code='\n'.join(fixed_statements(text))
    code=re.sub(r'subroutine potread\b.*?\nend\n','',code,flags=re.S)
    code=re.sub(r'if \(first\) then.*?end if','',code,flags=re.S)
    code=re.sub(r'^\d+ format\(.*$', '', code,flags=re.M)
    code=re.sub(r'^.*write\(6,.*$', '', code,flags=re.M)
    code=re.sub(r'common /pes/.*','',code)
    code=code.replace('common /bvcut/vcut','real(wp), parameter :: vcut=12.0_wp/27.2114_wp')
    code=code.replace('ind(i,j)','(offset((i-1)*noh+j+1)-offset((i-1)*noh+j))')
    for old,new in [('thth','angles'),('ve','energies'),('vs','second')]:
        code=code.replace(old+'(i,j,k)',new+'(offset((i-1)*noh+j)+k-1)')
    code=re.sub(r'call readlr\((.*?)\)',r'call readlr(\1,vl,dvtab,dth)',code)
    code=re.sub(r'call spl1\((.*?)\)',r'call spl1(\1,vl,dvtab,dth)',code)
    for routine in ['pesabc','splined']:
        code=re.sub(r'(subroutine '+routine+r'\([^\n]+\)\nimplicit [^\n]+)',r'\1\nreal(wp) :: vl(13),dvtab(13),dth(13)',code)
    code=code.replace('subroutine readlr(r,ang)','subroutine readlr(r,ang,vl,dv,dth)').replace('subroutine spl1(ra,v,np,drv)','subroutine spl1(ra,v,np,drv,vl,dv,dth)')
    code=code.replace('common /datalr/ rl(nb),vl(nb),dv(nb),dth(nb)','real(wp) :: vl(nb),dv(nb),dth(nb)')
    code=re.sub(r"open\(15,[^\n]+\ndo i=1,nb.*?\ncth=", 'do i=1,nb\na=coeff(9*i-8:9*i)\ncth=',code,flags=re.S)
    code=code.replace('close(15)','').replace('data first/.true./,','data ').replace('logical first,linear','logical linear')
    code=code.replace('\nvpot=vcut\nreturn','\nvpot=vcut\ndrv=0\nreturn')
    # Replace declarations inherited from implicit typing with explicit locals.
    code = code.replace('character*80  str','').replace('data angstrom/0.52917706d0/','real(wp), parameter :: angstrom=0.52917706d0')
    code = re.sub(r'data (\w+)/([^/]+)/,(\w+)/([^/]+)/', r'real(wp), parameter :: \1=\2,\3=\4', code)
    code = re.sub(r'data (\w+),(\w+)/([^,]+),([^/]+)/', r'real(wp), parameter :: \1=\3,\2=\4', code)
    code = re.sub(r'data (\w+)/([^/]+)/', r'real(wp), parameter :: \1=\2',code)
    code = re.sub(r'^parameter *\((.*)\)$',lambda m: ('integer' if m[1][0] in 'ijklmn' else 'real(wp)')+', parameter :: '+m[1],code,flags=re.M)
    code = code.replace('real*8 vv,drv(3)','real(wp) :: vv,drv(3)').replace('dimension ','real(wp) :: ')
    code = code.replace('10 r(i) = r(i)/angstrom','r(i) = r(i)/angstrom\nenddo')
    code = re.sub(r'^do \d+ ', 'do ',code,flags=re.M)
    code = re.sub(r'^\d+ continue','enddo',code,flags=re.M)
    code = code.replace('1 if (khi-klo.gt.1) then','do while (khi-klo.gt.1)').replace('goto 1\nendif','enddo')
    code = code.replace('real(wp), parameter :: rbohr=0.5291771','')
    code = re.sub(r'(?m)^logical linear','logical :: linear',code)
    routines = re.split(r'(?m)(?=^(?:double precision function|subroutine) )',code)[1:]
    # Explicit scalar declarations for the pinned original procedures.
    declarations = {
        "ho2excsmooth": ('integer :: i, ider',
            'real(wp) :: droh, dsmdr, sgn, sm, va, vav, vb, vor, x'),
        "ho2excpot": ('integer :: i, ider, isym',
            'real(wp) :: costeta, denomi, epot, gamma, teta, tmp'),
        "pesabc": ('integer :: ider',
            'real(wp) :: ang, cth, pi, r1, r2'),
        "readlr": ('integer :: i, ii, ij, ik, il',
            'real(wp) :: ang, cth, dsum, dtsum, f1, ff, gg, pi, r, sum, x2'),
        "spl1": ('integer :: i, khi, klo, np, nr1',
            'real(wp) :: a, b, c, d, h, ra, v'),
        "ho2pes": ('integer :: ider',
            'real(wp) :: cth, cthi, r1, r10, r2, r20, r3, th, vpot'),
        "spl3": ('integer :: i, ider, j, k, khi, klo, nh, nthth',
            'real(wp) :: a, b, c, d, dd, h, r1, r2, th, vpot'),
        "splint": ('integer :: k, khi, klo, n',
            'real(wp) :: a, b, h, x, y'),
        "spline": ('integer :: i, k, n',
            'real(wp) :: p, qn, sig, un, yp1, ypn'),
        "splined": ('integer :: i, k, n',
            'real(wp) :: dv, p, qn, r1, r2, sig, th, un, yp1, ypn'),
        "msplint": ('integer :: k, khi, klo, n',
            'real(wp) :: a, b, c, d, h, x, y'),
    }
    for i,routine in enumerate(routines):
        routine = re.sub(r'implicit [^\n]+','implicit none',routine)
        if routine.startswith('subroutine pesabc'):
            routine=re.sub(r'\broo\b','r1',routine);routine=re.sub(r'\broh\b','r2',routine)
            routine=routine.replace('r1=r1','').replace('r2=r2','')
        name = re.search(r'(?:function|subroutine) (\w+)', routine)[1]
        decl = declarations[name]
        routines[i]=routine.replace('implicit none','implicit none\n'+'\n'.join(decl)).replace('double precision function','real(wp) function')
    code='\n'.join(routines)
    code = code.replace(',nth=30','').replace('m=100,n=100','m=100')
    code = code.replace('real(wp), parameter :: angstrom=0.52917706d0','',1)
    code = re.sub(r'(?<![a-z0-9_])(\d+\.?\d*|\.\d+)d([+-]?\d+)',r'\1e\2_wp',code)
    code = re.sub(r'\bd(acos|sin|cos|sqrt)\(',r'\1(',code)
    # Use the core cubic spline on the occupied prefix of each work array.
    code = re.sub(r'(?ms)^subroutine (?:spline|splint)\(.*?^end$', '', code)
    code = re.sub(r'call spline\((\w+),(\w+),(\w+),(\w+),(\w+),(\w+)\)',
                  r'call cubic_spline_coefficients(\1(:\3),\2(:\3),\4,\5,\6(:\3))', code)
    code = re.sub(r'call splint\((\w+),(\w+),(\w+),(\w+),',
                  r'call evaluate_cubic_spline(\1(:\4),\2(:\4),\3(:\4),', code)
    return format_source_text('module chempeslib_hoo_excited_fit\nuse chempeslib_kinds, only: wp\nuse chempeslib_interpolation, only: cubic_spline_coefficients, evaluate_cubic_spline\nimplicit none\nprivate\npublic :: ho2excsmooth\n'
            +'\n'.join(constants)+'\n\ncontains\n\n'+code+'\nend module\n')

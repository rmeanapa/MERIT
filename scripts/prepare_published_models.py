"""Materialize release-specific Fortran modules from authenticated author archives."""
import hashlib
import os
from pathlib import Path
import subprocess
import tarfile
import tempfile
import zipfile

from scripts import import_c2h2cl, import_yuan
from scripts import import_qaqua
from scripts import import_hoo_excited, import_lih2p_hernandez
from scripts import import_xy3_inversions
from scripts import import_cnh_makhnev, import_exomol_inversions, import_heh2p_grid, import_lifh_ap
from scripts import import_reactive_fits, import_reactive_pips


RELEASES = {
    "c2h2cl": ("41467_2025_58121_MOESM6_ESM.zip", "505059f83aabe96e429b6acb61a2228eab3f7e8012a13a51d87afa38d179accf",
        "https://static-content.springer.com/esm/art%3A10.1038%2Fs41467-025-58121-w/MediaObjects/41467_2025_58121_MOESM6_ESM.zip"),
    "LiH2_Yuan_2015": ("LiH2_Yuan_2015.f", "cf34352c11e29f54443ad315c5832c786b71ce5afaa8b68ea03a28c47f331643",
        "https://raw.githubusercontent.com/Jiuchuang/Potential-energy-surfaces/337f09c3aa0aa02937ec21db2e5dda970cd71d6b/LiH2_PES_%202A%27%20.f"),
    "H2S_Yuan_2015": ("H2S_Yuan_2015.f", "2b61fade0faed5dca2079583c7a262ac26f1f53eb51f3942c375cb0fe4547fe8",
        "https://raw.githubusercontent.com/Jiuchuang/Potential-energy-surfaces/337f09c3aa0aa02937ec21db2e5dda970cd71d6b/SH2_PES_1A%27.f"),
    "qaqua": ("qAQUA_v1.zip", import_qaqua.DIGEST,
        "https://raw.githubusercontent.com/jmbowma/q-AQUA/91c90d264eee1a7ba9b5de36f6dd7228c0080a02/qAQUA_v1.zip"),
    "hoo_lr": ("hoo-para-ex.txt", "40cb61c001499f3c27fd6926d947673695e39a712f357050eaee2d25200302e5",
        "https://raw.githubusercontent.com/peter88szabo/Smite/cce2d547e7ebe2a4d5f547a16ce1517d1c0fcf3a/peslib/HO2_1Deltag/para-ex.txt"),
    "hoo_grid": ("hoo-ho2pes-excited.dat", "9b6e12d99b315699841875f77360b54f26e73d370be44d87f298dfc3c35b37f4",
        "https://raw.githubusercontent.com/peter88szabo/Smite/cce2d547e7ebe2a4d5f547a16ce1517d1c0fcf3a/peslib/HO2_1Deltag/ho2pes-excited.dat"),
    "hoo_source": ("hoo-ho2expesfast_own_switch_2015_10_19_okk.f", "7217e8fdcb267248a660c22668163f5d85dcbda8aad08360733ee319a5aacce0",
        "https://raw.githubusercontent.com/peter88szabo/Smite/cce2d547e7ebe2a4d5f547a16ce1517d1c0fcf3a/peslib/HO2_1Deltag/ho2expesfast_own_switch_2015_10_19_okk.f"),
    "ar2h_coef": ("ar2hp-coeff.dat", "29db9f70180bf933a0a37d46de6c4811d58c82464889dedafd1f971304895dcc",
        "https://raw.githubusercontent.com/dkoner/Ar2HplusPES/c325a6b977d9543a85b7acefdc5dc79f10e719ae/coeff.dat"),
    "ar2h_src": ("ar2hp-Ar2H+.f90", "74b03132856fd1cfbbd06eac91f5121ebbd4e1335cda55b0207a58a91f312d3f",
        "https://raw.githubusercontent.com/dkoner/Ar2HplusPES/c325a6b977d9543a85b7acefdc5dc79f10e719ae/Ar2H+.f90"),
    "mizatep": ("mizatep.tar.gz", "e3b77b0bc8355c251bf2983553faebb765249026d588211c3c73cbea31a774f0",
        "https://www.exomol.com/db/H3_p/1H3_p/MiZATeP/1H3_p__MiZATeP_model.tar.gz"),
    "h2o_esa": ("HHO_ESA.f", "7a4a23c9be3286054e1840696482c61784c707265b3331730c247b342b315279",
        "https://home.iitk.ac.in/~nsath/potentials/HHO_ESA.f"),
    "heh2p_sahoo": ("HeH2p-2024.tar", "79dc59d5ccb848e85b563abb312be1dab15ddecabfda900b7314b189708ec12b",
        "https://ndownloader.figshare.com/files/49373554"),
    "lih2p_hernandez": ("lih2p-hernandez.pdf", "a0d6c89490c53e1080f3c4dd76f93a1408100063ef273c5d7cb474d7b4ff772b",
        "https://web.archive.org/web/20240415103507id_/https://www.rsc.org/suppdata/d3/cp/d3cp02959j/d3cp02959j1.pdf"),
    "arsine_supplement": ("arsine-supplement.zip", "23a1800867c99d1bd21931cc6906cb5593185495a998e38c6825d27c87c796d0",
        "https://web.archive.org/web/20220420051417id_/https://www.rsc.org/suppdata/c8/cp/c8cp07110a/c8cp07110a1.zip"),
    "ph3_salty": ("salty.inp", "51a564ad19a9a9c0011e545f7855a75c6367a9f3d688cab79beb74d1caf6bc67",
        "https://www.exomol.com/db/PH3/31P-1H3/SAlTY/31P-1H3__SAlTY__TROVE.model"),
    "nh3_roman": ("roman.f90", "2e59ccef3a56fc1b3d62bda685d1aaef2423332a4cfc3ceca588a5b85cbd629b",
        "https://raw.githubusercontent.com/Trovemaster/TROVE/d7ad47c5cbbc6409372e52e88bf18391aaec1f8b/pot_NH3_Roman.f90"),
    "nh3_byte": ("byte-release.inp", "302aaba10cb0805b1fb199f6d9f124e463d7dd90c4928a6094a25bb68caf66dd",
        "https://www.exomol.com/db/NH3/14N-1H3/BYTe/14N-1H3__BYTe__TROVE__step1.inp"),
    "nh3_coyute": ("coyute.inp", "1e53795754077029b4ae628fbcbe073ec7a7e84edd2272a965b879d545421e07",
        "https://www.exomol.com/db/NH3/14N-1H3/CoYuTe/14N-1H3__CoYuTe__model-TROVE.inp"),
    "trove_xy3": ("pot_xy3.f90", "142ddeea872086d2c4e58315732677e8a9fcf67779f4434b568b82cc8b65c5c5",
        "https://raw.githubusercontent.com/Trovemaster/TROVE/d7ad47c5cbbc6409372e52e88bf18391aaec1f8b/pot_xy3.f90"),
    "exel": ("exel.inp", "33b0722d9a995ea8c0756d3921c3cf472f6a5ad088bea385812d1958544cd7b1",
        "https://www.exomol.com/db/H3O_p/1H3-16O_p/eXeL/1H3-16O_p__eXeL__model-TROVE.inp"),
    "apty": ("apty.inp", "9f97fa95d09abebb7cd363a7f93d78b62ba053ccff3413c1075b8d5f9ba291bb",
        "https://www.exomol.com/db/H2O2/1H2-16O2/APTY/1H2-16O2__APTY__TROVE_step1.model"),
    "lifh_ap": ("LiHF_AP.f", "09b79002ca5f7c69bcf80d0e1335748d88436eea6d978ffbb030943024a10f54",
        "https://home.iitk.ac.in/~nsath/potentials/LiHF_AP.f"),
    "cnh": ("jp7b10483_si_004.zip", "0810e12d7c82349ffd6324c1ed0ae6b8742803f4484b7c87860149ca03598160",
        "https://ndownloader.figshare.com/files/10325601"),
    "pippes": ("pippes.tar.gz", "f8efc1c146cf4a98ede4ea8cb4d94f5bf8470acc60049a2934543201a6242b9f",
        "https://codeload.github.com/szquchen/pippes/tar.gz/faddf3a8648282ff8266a4c12c980a5d06b68060"),
    "fhf": ("fhf-source.pdf", "9a3bad272e8c551db163eb2c7715f06a7a98e8159cbb62fec0220e4e26654752",
        "https://ndownloader.figshare.com/files/5522396"),
    "n2o": ("n2op.zip", "ef59d05e07bbc5ead39c3b578ce718cb66f78692ecfeb807d0cd680ca70949d6",
        "https://ndownloader.figshare.com/files/61849169"),
    "narb": ("narb-next.zip", "f8f7217858e54b780312eeea435d23e84aa1d3c2e4ac402be5282f9939bd6352",
        "https://ndownloader.figshare.com/files/38303878"),
    "he": ("diab.zip", "248ce1252acf8c89445f4205d8dabbc1247efd2b2d8b108ae0418a3488828f5f",
        "https://ndownloader.figshare.com/files/40292750"),
}
OUTPUTS = {
    "C2H2Cl_FI_NN_2025": ("C2H2Cl/merit_c2h2cl_parameters.f90",
        "8538cf2ab3269c67dd6617d96d0fa6a853cb96d4318c020c39894ac8b4375ccc"),
    "LiH2_Yuan_2015": ("LiH2/merit_lih2_yuan_fit.f90", "b59b3650aa6a72f27c07d8486a779e258a31d8414ea5c3017e5d38cb62f6e1f1"),
    "H2S_Yuan_2015": ("H2S/merit_h2s_yuan_fit.f90", "fe7a45985a403366d6ab27bfdbabff674efa463a643160b12f28382b9cd0014b"),
    "WaterCluster_qAQUA_2022": ("WaterCluster/merit_qaqua.f90",
        "06e9dd560b77f3fa078c85f16f3782af57559f4961b7ad9b48680f820a551588"),
    "HOO_Xie_Guo_1Delta": ("HOO/merit_hoo_excited_fit.f90", "7d06f75b55f33bc583f66d76c7f184847474b0091d04c8a80b08376d15d61fc5"),
    "Ar2Hp_Koner_PIP": ("Ar2Hp/merit_ar2hp_fit.f90",
        "cdedaa737d8ebfa45a198d88f360ac28301c6c03adbddc0a12bc8b6628fb0f53"),
    "H3p_MiZATeP_2017": ("H3p/merit_mizatep_parameters.f90",
        "b55ebd8f8a7e85eeb5c6892ac96d6ba1179bcc60debc8fd820fc39d2b9504d03"),
    "H2O_ESA_1988": ("H2O/merit_h2o_esa_parameters.f90",
        "38d45ed0675364b792380a5b89395d5b4705963adc1675fb157f60fc928ce460"),
    "HeH2p_AP_LR_2024": ("HeH2p/merit_heh2p_sahoo_parameters.f90",
        "da330f08119b1e48b85f3940652407ae9300da9574f64d70bd100247d0241c49"),
    "XY3_MORBID_basis": ("core/merit_xy3_morbid_basis.f90",
        "ad9def6f118663eebaf5ce8ebdb3efdb4578a3b1b1dc4c8dc417b2a1ce700283"),
    "LiH2p_1_1Ap_2023": ("LiH2p/merit_lih2p_1_1ap_2023_fit.f90",
        "aed6d5c527028789fddc5b0a52df589c99a556f47b5e27fad3f076d00b127a2a"),
    "LiH2p_2_1Ap_2023": ("LiH2p/merit_lih2p_2_1ap_2023_fit.f90",
        "22ddd80d4f79f6eca064fb3598f45163968b5571a12eb86f1fe5f36e3bd39e6e"),
    "LiH2p_1_1App_2023": ("LiH2p/merit_lih2p_1_1app_2023_fit.f90",
        "e0d01719845aec822b04eb757bf25290c4816c15a61c121c2fcfa78b275c50ae"),
    "LiH2p_1_3Ap_2023": ("LiH2p/merit_lih2p_1_3ap_2023_fit.f90",
        "231c5fcd27dfe8216058c401834a2969e74854713b0afaa81cbccf5f5bdd3bf7"),
    "LiH2p_2_3Ap_2023": ("LiH2p/merit_lih2p_2_3ap_2023_fit.f90",
        "da99a4e463b129f5b1829bb7084489fc5f28e15ee844444b88837daf3ed608b9"),
    "LiH2p_1_3App_2023": ("LiH2p/merit_lih2p_1_3app_2023_fit.f90",
        "2e39b2a27ea4a6ab1fa44270d8464ef53768273537b8a2fdb89c5675f7648207"),
    "AsH3_AVQZ_DK_2019": ("AsH3/merit_ash3_avqz_dk_2019_fit.f90",
        "d4c3d117d2c786bb99a537ae30d750b091f87e9ec3edce5cf5b5e91e8d1f5f2c"),
    "AsH3_VQZ_PP_F12_2019": ("AsH3/merit_ash3_vqz_pp_f12_2019_fit.f90",
        "289615e5c4f3c54542b8555aca05626721a9953774a57f261d7281e301b15b59"),
    "AsH3_CYT18_2019": ("AsH3/merit_ash3_cyt18_2019_fit.f90",
        "b94cc1f0ac530933d3d68d73a43ae3c371b0a28bc07854da1ee444e54a661db7"),
    "PH3_SAlTY_2015": ("PH3/merit_ph3_salty_2015_fit.f90",
        "7302e6ce17998bdefef9cfcba0bdd22875bf792250b8f74c65abf31d4ec39e58"),
    "NH3_BYTe_2011": ("NH3/merit_nh3_byte_2011_fit.f90",
        "bba549ba302193cfa96aa0153e77f593673ea69bddd85618ec0b814d03753b69"),
    "NH3_CoYuTe_2019": ("NH3/merit_nh3_coyute_2019_fit.f90",
        "31eb5ad6070f03bafd54ee11fcc1a16010a1af1eeed76938d0d92220a7c7b0f9"),
    "H3Op_eXeL_2020": ("H3Op/merit_h3op_exel_2020_fit.f90",
        "fa81f76abcd718ccd33b43b9687ce572071a86f969fddf967dd21ccb57c18f88"),
    "H2O2_APTY_2016": ("H2O2/merit_h2o2_apty_2016_fit.f90",
        "9093c7c4ab0e6110fac30be3949b9fc951634347729b0ec5d1d0a222e4849bc5"),
    "C3H7NO_NMA_DeltaPIP_2021": ("C3H7NO/merit_c3h7no_nma_deltapip_2021_fit.f90",
        "9e3f4d91acef466ca23f0050cb5cd448859f3eefc58a56148d7c509b00ab36f5"),
    "C2H6O_Ethanol_DeltaPIP_2022": ("C2H6O/merit_c2h6o_ethanol_deltapip_2022_fit.f90",
        "c3588dee27f56a7509aa2f159b2985ce5e2673e3533bacbcf88b4939a240af23"),
    "LiFH_AP_IITK": ("LiFH/merit_lifh_ap_parameters.f90",
        "f4a72896280fea8ff0dcae25b574b72dba1e2a1e3b523aedaa13749d8681f187"),
    "CNH_Makhnev_2018": ("CNH/merit_cnh_makhnev_parameters.f90",
        "84b264318fc75175448734a7edd19ad8bf60738b183481e23f9d5da0b89e5e68"),
    "HC2O4m_PIP_2026": ("HC2O4m/merit_hc2o4m_pip_2026_fit.f90",
        "08f3143b174dc2021126d9b947bf1c142fa5e14f4b2ce015282ca143490b05eb"),
    "CH5p_Qu_PIP_2024": ("CH5p/merit_ch5p_qu_pip_2024_fit.f90",
        "a6b95f50c0d6dffb4f2cbbbad58c0533dc1851efa06435f0f4a9d732bf0343d9"),
    "N2Op_Quartet_PIPNN_2026": ("N2Op/merit_n2op_quartet_fit.f90",
        "b0a2d9426571d87a369c6730de896f4db12b8849903fe3fb5d1613db675e550a"),
    "FHFm_CM_2016": ("FHFm/merit_fhfm_cm_fit.f90",
        "e592295bdfce7d4cc090d18ac448bddd7ce31d3d26fa3f408cb384d7974f7cfd"),
    "Na2Rb2_PIPNN_2022": ("Na2Rb2/merit_na2rb2_liu_fit.f90",
        "adf52eb5b81516af9d1ce5ab3eed68e0c672a0927cbf67210b74aa7c6e25bc56"),
    "HeH2p_ADT_2023_DPEM": ("HeH2p/merit_heh2p_adt_grid.f90",
        "edc60f15cdd0a7d27dbef150bf41e5785e9bedb074ca83588a0775e3716beb7f"),
}


def digest(path):
    if not path.is_file():
        return None
    with path.open("rb") as source:
        checksum = hashlib.sha256()
        for block in iter(lambda: source.read(1024*1024), b""):
            checksum.update(block)
    return checksum.hexdigest()


def prepare(package, cache):
    """Verify both the download and generated module before installing it atomically."""
    needed = {name for name, (path, sha) in OUTPUTS.items() if digest(package/path) != sha}
    if not needed:
        return
    with tempfile.TemporaryDirectory(prefix=".prepare-published-", dir=package) as tmp:
        work = Path(tmp)
        cache = Path(cache) if cache else work
        cache.mkdir(exist_ok=True, parents=True)

        def release(key):
            filename, sha, url = RELEASES[key]
            saved = cache/filename
            if digest(saved) != sha:
                with tempfile.NamedTemporaryFile(dir=cache, delete=False) as stream:
                    staging = Path(stream.name)
                try:
                    subprocess.run(["curl","--disable","--fail","--silent","--show-error","--location",
                                    "--proto","=https","--proto-redir","=https","--retry","3","--max-time","240",
                                    "--max-filesize","67108864","--output",str(staging),url],check=True)
                    if digest(staging) != sha:
                        raise ValueError(f"Unexpected release checksum for {url}")
                    os.replace(staging,saved)
                finally:
                    staging.unlink(missing_ok=True)
            return saved

        lih2p_sources = {}
        for name in sorted(needed):
            relative, sha = OUTPUTS[name]
            out = work/Path(relative).name
            if name == "C2H2Cl_FI_NN_2025":
                out.write_text(import_c2h2cl.parameters(release("c2h2cl")))
            elif name == "WaterCluster_qAQUA_2022":
                import_qaqua.prepare(release("qaqua"), out)
            elif name == "H2O2_APTY_2016":
                out.write_text(import_exomol_inversions.generate(name, release("apty")))
            elif name in import_lih2p_hernandez.MODELS:
                if not lih2p_sources:
                    lih2p_sources = import_lih2p_hernandez.listings(release("lih2p_hernandez").read_bytes())
                out.write_text(import_lih2p_hernandez.parameters(name, lih2p_sources[name]))
            elif name == "XY3_MORBID_basis":
                out.write_text(import_xy3_inversions.basis(release("trove_xy3")))
            elif name.startswith("AsH3_"):
                fit = "-".join(name.split("_")[1:-1]).lower()
                with zipfile.ZipFile(release("arsine_supplement")) as archive:
                    deck = archive.read(f"ash3_{fit}_pes.inp").decode("ascii")
                out.write_text(import_xy3_inversions.arsine_parameters(name, deck))
            elif name == "PH3_SAlTY_2015":
                out.write_text(import_xy3_inversions.parameters(name, release("ph3_salty")))
            elif name == "NH3_BYTe_2011":
                out.write_text(import_xy3_inversions.parameters(name, release("nh3_byte")))
            elif name == "NH3_CoYuTe_2019":
                out.write_text(import_xy3_inversions.parameters(name, release("nh3_coyute"), release("nh3_roman")))
            elif name == "H3Op_eXeL_2020":
                out.write_text(import_exomol_inversions.generate(name, release("exel"), release("trove_xy3")))
            elif name in ("C2H6O_Ethanol_DeltaPIP_2022", "C3H7NO_NMA_DeltaPIP_2021"):
                folder, natoms = ("04_ethanol", 9) if name.startswith("C2H6O_") else ("05_NMA", 12)
                components = []
                with tarfile.open(release("pippes")) as archive:
                    root = "pippes-faddf3a8648282ff8266a4c12c980a5d06b68060/" + folder
                    for part in ("DFT", "Delta"):
                        paths = []
                        for member in (f"src/basis_{part.lower()}.f90", f"coeff/coeff_{part}.dat"):
                            dest = work / Path(member).name
                            with archive.extractfile(root + "/" + member) as source:
                                dest.write_bytes(source.read())
                            paths.append(dest)
                        components.append(paths)
                import_reactive_pips.generate_delta(name, natoms, components, out)
            elif name.startswith(("CH5p_", "HC2O4m_")):
                ox = name.startswith("HC2O4m_")
                prefix = "02_oxalate" if ox else "03_ch5p"
                files = (("src/bemsa421.f90","coeff/coeff_421_oxa.dat") if ox
                         else ("src/bemsa.f90","coeff/coeff_CH5+_51_6"))
                with tarfile.open(release("pippes")) as archive:
                    paths = []
                    for member in files:
                        item, = [m for m in archive.getmembers() if m.isfile() and m.name.endswith("/"+prefix+"/"+member)]
                        dest = work/Path(member).name
                        dest.write_bytes(archive.extractfile(item).read())
                        paths.append(dest)
                import_reactive_pips.generate(name, 7 if ox else 6, *paths, out)
            elif name == "LiFH_AP_IITK":
                out.write_text(import_lifh_ap.parameters(release("lifh_ap")))
            elif name == "CNH_Makhnev_2018":
                out.write_text(import_cnh_makhnev.parameters(release("cnh")))
            elif name == "HOO_Xie_Guo_1Delta":
                out.write_text(import_hoo_excited.generate(release("hoo_source"), release("hoo_grid"), release("hoo_lr")))
            elif name in ("LiH2_Yuan_2015", "H2S_Yuan_2015"):
                out.write_text(import_yuan.generate(name.split("_")[0], release(name)))
            elif name == "Ar2Hp_Koner_PIP":
                out.write_text(import_reactive_fits.ar2hp(release("ar2h_src"), release("ar2h_coef")))
            elif name == "H3p_MiZATeP_2017":
                out.write_text(import_reactive_fits.mizatep(release("mizatep")))
            elif name == "H2O_ESA_1988":
                out.write_text(import_reactive_fits.h2o_esa(release("h2o_esa")))
            elif name == "HeH2p_AP_LR_2024":
                out.write_text(import_reactive_fits.heh2p_sahoo(release("heh2p_sahoo")))
            elif name == "HeH2p_ADT_2023_DPEM":
                import_heh2p_grid.generate(release("he"),out)
            elif name.startswith("N2Op_"):
                out.write_text(import_reactive_fits.n2op(release("n2o")))
            elif name.startswith("Na2Rb2_"):
                out.write_text(import_reactive_fits.narb(release("narb")))
            else:
                out.write_text(import_reactive_fits.fhf(release("fhf").read_bytes()))
            if digest(out) != sha:
                raise ValueError(f"Generated module differs from the validated {name} release")
        for name in needed:
            relative, _ = OUTPUTS[name]
            os.replace(work/Path(relative).name,package/relative)

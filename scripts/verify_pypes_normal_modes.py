"""Compare embedded native-mode Fortran against the original PyPES derivative routines."""
import argparse
from concurrent.futures import ProcessPoolExecutor
import importlib
from pathlib import Path
import subprocess
import sys
import tempfile

import numpy as np


def symbolic_reference(x, field, state, pes_derivs, useful):
    """Evaluate PyPES's symbolic basis once per point before applying its polynomial evaluator."""
    import sympy
    coords = useful.get_internal_coordinates(x,state.conn,state.internal_params,simple=False)
    coords = pes_derivs.check_torsion(coords,field.equilibrium_coords_int,state.conn)
    coords = pes_derivs.check_BL_units(coords,field.units,state.conn)
    values = []
    jacobian = []
    for expression in field.ff_vrbs:
        derivatives = [[0.0],[0.0]*state.Nint]
        pes_derivs.evaluate_derivs(sympy.sympify(expression),coords,field.int_vrbs,[1,0,0,0,0,0],derivatives)
        values.append(derivatives[0][0])
        jacobian.append(derivatives[1])
    totals = [[0.0],[0.0]*len(values)]
    for term in pes_derivs.change_to_powers(field.ff,len(values)):
        pes_derivs.evaluate_derivs_analytical(totals,term,values,1)
    derivatives = [totals[0], np.dot(totals[1],jacobian).tolist()]
    return pes_derivs.convert_units(derivatives,field.units,[1,0,0,0,0,0])


def compare(args):
    release, module = args
    sys.path.insert(0, str(release))
    import pes_derivs
    import state
    importlib.reload(state)
    model, option = module.stem.split("_")[-2:]
    state.pesn = option
    field = importlib.import_module("force_field.molecule_" + model.upper()).initialise_force_field()
    field.n_ff_vrbs = len(field.ff_vrbs)  # PyPES read_input.initialise
    expected = []
    if state.normal_mode_ff:
        nq = state.Nq
        tensor = pes_derivs.expand_ff(field.ff, nq)
        degrees = [int(i < len(tensor)-1) for i in range(6)]
        terms = pes_derivs.contract_derivs(tensor, degrees, nq)
        vectors = [np.zeros(nq), np.linspace(-0.35, 0.61, nq), np.cos(np.arange(nq))*1.7]
        for q in vectors:
            values = [[0.0], [0.0]*nq]
            for term in terms:
                pes_derivs.evaluate_derivs_analytical(values, term, q, 1)
            expected.append(values[0] + values[1])
    else:
        import useful
        nq = state.Nint
        state.dlvl_int = 1
        vectors = []
        cart = np.asarray(field.equilibrium_coords_cart)
        for scale in [0.003,-0.017,0.032]:
            displacement = np.sin(np.arange(cart.size)+scale*30).reshape(cart.shape)
            x = (cart+scale*displacement).tolist()
            vectors.append(useful.get_internal_coordinates(x,state.conn,state.internal_params,simple=False))
            if field.ff_vrbs and len(field.ff)>100 and not field.special_expression[0]:
                values = symbolic_reference(x,field,state,pes_derivs,useful)
            else:
                values = pes_derivs.get_derivatives(x,field)
            expected.append(values[0]+values[1])
    driver = """
program test
    use merit_kinds, only: wp
    use {name}, only: evaluate_native
    implicit none
    real(wp) :: q({nq}), e, g({nq})
    integer :: i
    do i=1,3
        read(*,*) q
        call evaluate_native(q,e,g)
        write(*,'(*(es25.16,1x))') e,g
    enddo
end program
""".format(name=module.stem, nq=nq)
    with tempfile.TemporaryDirectory() as tmp:
        src = Path(tmp, "driver.f90")
        src.write_text(driver)
        subprocess.run(["gfortran", "-std=f2008", module.parents[1]/"core/merit_kinds.f90",
                        module, src, "-o", "compare"], cwd=tmp, check=True)
        inp = "\n".join(" ".join(map(str,q)) for q in vectors)+"\n"
        out = subprocess.check_output(["./compare"], input=inp, text=True, cwd=tmp)
    actual = np.fromstring(out,sep=" ").reshape(len(vectors),nq+1)
    np.testing.assert_allclose(actual, expected, rtol=1e-10, atol=1e-14)
    err = abs(actual-expected)
    return module.stem, err[:,0].max(), err[:,1:].max()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("release_code", type=Path)
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    with ProcessPoolExecutor(max_workers=6) as pool:
        for result in pool.map(compare, [(args.release_code.resolve(), p) for p in
                                         sorted((root/"src/pypes_native").glob("*.f90"))]):
            print(*result, flush=True)

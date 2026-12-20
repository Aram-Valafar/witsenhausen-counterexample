import Discharge.CoreStepsCert

/-! Fixed-point evaluation of the nominal Gram matrix.
One allowance per band or seam covers all absolute steps and the unit secant.
It includes both orientations and the eight active orders of each band. -/

open MeasureTheory Set

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Gram.Fixed

open Parameters Reference CentralNorm Panel CoreShrinkWitness

noncomputable section
set_option maxHeartbeats 2000000

def fee : Site → ℝ
    | .face i _ _ => ![2.54e-17,2.34e-17,3.62e-17,7.92e-17,3.98e-16,1.512e-14] i
    | .seam j => ![1.748e-18,3.64e-18,1.064e-17,4.86e-17,1.356e-15] j

def Paid (E : Slot → Slot → ℝ) (b : Request) (scale : ℝ) : Prop :=
    ∀ t u, Endpoints s.model b t u → ∀ l a,
        let D := shifts b.two t u
        toll E l a D + price E b D l a ≤ scale * fee a

end
end Witsenhausen.Anchor.Discharge.CoreStepsCert.Gram.Fixed

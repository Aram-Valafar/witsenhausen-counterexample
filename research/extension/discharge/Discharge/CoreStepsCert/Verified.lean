import Discharge.CoreStepsCert.Compact
import Discharge.CoreStepsCert.GramCharges
import Discharge.CoreStepsCert.CellScan

/-!
# The absolute and secant tests for the core sweep

The Gram and observation scans use independent approximations. Compare the
integrated observation costs and the fixed charges to the price in each row
before applying the common compact estimate.
-/

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert

open Panel CoreShrinkWitness Envelope.Numeric

set_option maxHeartbeats 500000000 in
set_option maxRecDepth 30000 in
theorem fees : ∀ a, Mesh.Sufficient a (Mesh.totals a) := by
    decide +kernel

theorem steps :
        ∀ j : Fin 12, RowTests s.model (absolute (s.boxes j.castSucc)) (s.rates j) :=
    Mesh.rows Gram.Fixed.verified Gram.Fixed.absolute_paid Mesh.verified fees

theorem tests :
        ∀ t : ℝ, 0 < t → RowTests s.model (sec s t) (R.times t) :=
    Mesh.tests Gram.Fixed.verified Gram.Fixed.secant_paid Mesh.verified fees

end Witsenhausen.Anchor.Discharge.CoreStepsCert

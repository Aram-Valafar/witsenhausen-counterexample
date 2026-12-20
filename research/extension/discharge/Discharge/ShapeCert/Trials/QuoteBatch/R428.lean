import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7482_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7482_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7540_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R428

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 1)
        (cond (Nat.ble i 0)
            (entry Q7418_15.valid)
            (entry Q7482_13.valid))
        (cond (Nat.ble i 2)
            (entry Q7482_15.valid)
            (entry Q7540_4.valid)))

theorem valid : RowData.Span 27392 27456 := by
    apply RowData.certify (l := 27392) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R428

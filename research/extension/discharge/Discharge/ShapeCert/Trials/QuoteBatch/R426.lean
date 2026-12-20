import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7482_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7482_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7482_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7482_15

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R426

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 5)
        (cond (Nat.ble i 2)
            (cond (Nat.ble i 0)
                (entry Q7354_3.valid)
                (cond (Nat.ble i 1)
                    (entry Q7354_13.valid)
                    (entry Q7354_15.valid)))
            (cond (Nat.ble i 3)
                (entry Q7418_3.valid)
                (cond (Nat.ble i 4)
                    (entry Q7418_5.valid)
                    (entry Q7418_11.valid))))
        (cond (Nat.ble i 8)
            (cond (Nat.ble i 6)
                (entry Q7418_13.valid)
                (cond (Nat.ble i 7)
                    (entry Q7418_15.valid)
                    (entry Q7482_3.valid)))
            (cond (Nat.ble i 9)
                (entry Q7482_5.valid)
                (cond (Nat.ble i 10)
                    (entry Q7482_13.valid)
                    (entry Q7482_15.valid)))))

theorem valid : RowData.Span 27264 27328 := by
    apply RowData.certify (l := 27264) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R426

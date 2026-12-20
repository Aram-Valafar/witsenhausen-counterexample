import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q7306_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7310_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q7311_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7313_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7314_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7322_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7322_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q7338_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7338_13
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

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R425

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 9)
        (cond (Nat.ble i 4)
            (cond (Nat.ble i 1)
                (cond (Nat.ble i 0)
                    (entry Q7306_5.valid)
                    (entry Q7310_9.valid))
                (cond (Nat.ble i 2)
                    (entry Q7311_6.valid)
                    (cond (Nat.ble i 3)
                        (entry Q7313_11.valid)
                        (entry Q7314_6.valid))))
            (cond (Nat.ble i 6)
                (cond (Nat.ble i 5)
                    (entry Q7322_11.valid)
                    (entry Q7322_14.valid))
                (cond (Nat.ble i 7)
                    (entry Q7338_5.valid)
                    (cond (Nat.ble i 8)
                        (entry Q7338_13.valid)
                        (entry Q7354_3.valid)))))
        (cond (Nat.ble i 14)
            (cond (Nat.ble i 11)
                (cond (Nat.ble i 10)
                    (entry Q7354_13.valid)
                    (entry Q7354_15.valid))
                (cond (Nat.ble i 12)
                    (entry Q7418_3.valid)
                    (cond (Nat.ble i 13)
                        (entry Q7418_5.valid)
                        (entry Q7418_11.valid))))
            (cond (Nat.ble i 17)
                (cond (Nat.ble i 15)
                    (entry Q7418_13.valid)
                    (cond (Nat.ble i 16)
                        (entry Q7418_15.valid)
                        (entry Q7482_3.valid)))
                (cond (Nat.ble i 18)
                    (entry Q7482_5.valid)
                    (cond (Nat.ble i 19)
                        (entry Q7482_13.valid)
                        (entry Q7482_15.valid))))))

theorem valid : RowData.Span 27200 27264 := by
    apply RowData.certify (l := 27200) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R425

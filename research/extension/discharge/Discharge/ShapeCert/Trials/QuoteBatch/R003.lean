import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3774_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3774_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3778_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3778_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3782_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3782_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3782_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3786_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3786_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3786_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3786_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3786_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3790_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3794_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3798_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R003

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 14)
        (cond (Nat.ble i 6)
            (cond (Nat.ble i 2)
                (cond (Nat.ble i 0)
                    (entry Q3770_2.valid)
                    (cond (Nat.ble i 1)
                        (entry Q3770_3.valid)
                        (entry Q3770_4.valid)))
                (cond (Nat.ble i 4)
                    (cond (Nat.ble i 3)
                        (entry Q3770_6.valid)
                        (entry Q3770_7.valid))
                    (cond (Nat.ble i 5)
                        (entry Q3770_11.valid)
                        (entry Q3770_12.valid))))
            (cond (Nat.ble i 10)
                (cond (Nat.ble i 8)
                    (cond (Nat.ble i 7)
                        (entry Q3770_13.valid)
                        (entry Q3770_14.valid))
                    (cond (Nat.ble i 9)
                        (entry Q3770_15.valid)
                        (entry Q3774_9.valid)))
                (cond (Nat.ble i 12)
                    (cond (Nat.ble i 11)
                        (entry Q3774_11.valid)
                        (entry Q3778_9.valid))
                    (cond (Nat.ble i 13)
                        (entry Q3778_11.valid)
                        (entry Q3782_7.valid)))))
        (cond (Nat.ble i 22)
            (cond (Nat.ble i 18)
                (cond (Nat.ble i 16)
                    (cond (Nat.ble i 15)
                        (entry Q3782_9.valid)
                        (entry Q3782_11.valid))
                    (cond (Nat.ble i 17)
                        (entry Q3786_5.valid)
                        (entry Q3786_7.valid)))
                (cond (Nat.ble i 20)
                    (cond (Nat.ble i 19)
                        (entry Q3786_9.valid)
                        (entry Q3786_11.valid))
                    (cond (Nat.ble i 21)
                        (entry Q3786_13.valid)
                        (entry Q3790_9.valid))))
            (cond (Nat.ble i 26)
                (cond (Nat.ble i 24)
                    (cond (Nat.ble i 23)
                        (entry Q3794_9.valid)
                        (entry Q3798_9.valid))
                    (cond (Nat.ble i 25)
                        (entry Q3834_12.valid)
                        (entry Q3898_2.valid)))
                (cond (Nat.ble i 28)
                    (cond (Nat.ble i 27)
                        (entry Q3898_3.valid)
                        (entry Q3898_4.valid))
                    (cond (Nat.ble i 29)
                        (entry Q3898_14.valid)
                        (entry Q4026_3.valid))))))

theorem valid : RowData.Span 192 256 := by
    apply RowData.certify (l := 192) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R003

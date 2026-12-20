import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3774_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3778_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3782_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3786_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3786_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3786_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3786_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3786_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3790_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3790_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3790_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3794_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3794_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3798_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3798_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R004

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 15)
        (cond (Nat.ble i 7)
            (cond (Nat.ble i 3)
                (cond (Nat.ble i 1)
                    (cond (Nat.ble i 0)
                        (entry Q3770_2.valid)
                        (entry Q3770_3.valid))
                    (cond (Nat.ble i 2)
                        (entry Q3770_4.valid)
                        (entry Q3770_12.valid)))
                (cond (Nat.ble i 5)
                    (cond (Nat.ble i 4)
                        (entry Q3770_13.valid)
                        (entry Q3770_14.valid))
                    (cond (Nat.ble i 6)
                        (entry Q3770_15.valid)
                        (entry Q3774_9.valid))))
            (cond (Nat.ble i 11)
                (cond (Nat.ble i 9)
                    (cond (Nat.ble i 8)
                        (entry Q3778_9.valid)
                        (entry Q3782_9.valid))
                    (cond (Nat.ble i 10)
                        (entry Q3786_5.valid)
                        (entry Q3786_7.valid)))
                (cond (Nat.ble i 13)
                    (cond (Nat.ble i 12)
                        (entry Q3786_9.valid)
                        (entry Q3786_11.valid))
                    (cond (Nat.ble i 14)
                        (entry Q3786_13.valid)
                        (entry Q3790_7.valid)))))
        (cond (Nat.ble i 23)
            (cond (Nat.ble i 19)
                (cond (Nat.ble i 17)
                    (cond (Nat.ble i 16)
                        (entry Q3790_9.valid)
                        (entry Q3790_11.valid))
                    (cond (Nat.ble i 18)
                        (entry Q3794_7.valid)
                        (entry Q3794_9.valid)))
                (cond (Nat.ble i 21)
                    (cond (Nat.ble i 20)
                        (entry Q3798_9.valid)
                        (entry Q3798_11.valid))
                    (cond (Nat.ble i 22)
                        (entry Q3802_5.valid)
                        (entry Q3802_6.valid))))
            (cond (Nat.ble i 27)
                (cond (Nat.ble i 25)
                    (cond (Nat.ble i 24)
                        (entry Q3802_7.valid)
                        (entry Q3802_11.valid))
                    (cond (Nat.ble i 26)
                        (entry Q3802_12.valid)
                        (entry Q3802_13.valid)))
                (cond (Nat.ble i 29)
                    (cond (Nat.ble i 28)
                        (entry Q3898_2.valid)
                        (entry Q3898_3.valid))
                    (cond (Nat.ble i 30)
                        (entry Q3898_4.valid)
                        (cond (Nat.ble i 31)
                            (entry Q3898_14.valid)
                            (entry Q4026_3.valid)))))))

theorem valid : RowData.Span 256 320 := by
    apply RowData.certify (l := 256) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R004

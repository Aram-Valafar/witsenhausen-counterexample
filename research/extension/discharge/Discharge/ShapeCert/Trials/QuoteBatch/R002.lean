import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3774_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3774_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3774_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3778_7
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3894_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3896_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3900_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R002

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 17)
        (cond (Nat.ble i 8)
            (cond (Nat.ble i 3)
                (cond (Nat.ble i 1)
                    (cond (Nat.ble i 0)
                        (entry Q3770_2.valid)
                        (entry Q3770_3.valid))
                    (cond (Nat.ble i 2)
                        (entry Q3770_4.valid)
                        (entry Q3770_5.valid)))
                (cond (Nat.ble i 5)
                    (cond (Nat.ble i 4)
                        (entry Q3770_6.valid)
                        (entry Q3770_7.valid))
                    (cond (Nat.ble i 6)
                        (entry Q3770_9.valid)
                        (cond (Nat.ble i 7)
                            (entry Q3770_11.valid)
                            (entry Q3770_12.valid)))))
            (cond (Nat.ble i 12)
                (cond (Nat.ble i 10)
                    (cond (Nat.ble i 9)
                        (entry Q3770_13.valid)
                        (entry Q3770_14.valid))
                    (cond (Nat.ble i 11)
                        (entry Q3770_15.valid)
                        (entry Q3774_7.valid)))
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 13)
                        (entry Q3774_9.valid)
                        (entry Q3774_11.valid))
                    (cond (Nat.ble i 15)
                        (entry Q3778_7.valid)
                        (cond (Nat.ble i 16)
                            (entry Q3778_9.valid)
                            (entry Q3778_11.valid))))))
        (cond (Nat.ble i 26)
            (cond (Nat.ble i 21)
                (cond (Nat.ble i 19)
                    (cond (Nat.ble i 18)
                        (entry Q3782_7.valid)
                        (entry Q3782_9.valid))
                    (cond (Nat.ble i 20)
                        (entry Q3782_11.valid)
                        (entry Q3786_5.valid)))
                (cond (Nat.ble i 23)
                    (cond (Nat.ble i 22)
                        (entry Q3786_7.valid)
                        (entry Q3786_9.valid))
                    (cond (Nat.ble i 24)
                        (entry Q3786_11.valid)
                        (cond (Nat.ble i 25)
                            (entry Q3786_13.valid)
                            (entry Q3790_9.valid)))))
            (cond (Nat.ble i 31)
                (cond (Nat.ble i 28)
                    (cond (Nat.ble i 27)
                        (entry Q3834_12.valid)
                        (entry Q3894_9.valid))
                    (cond (Nat.ble i 29)
                        (entry Q3896_9.valid)
                        (cond (Nat.ble i 30)
                            (entry Q3898_2.valid)
                            (entry Q3898_3.valid))))
                (cond (Nat.ble i 33)
                    (cond (Nat.ble i 32)
                        (entry Q3898_4.valid)
                        (entry Q3898_12.valid))
                    (cond (Nat.ble i 34)
                        (entry Q3898_14.valid)
                        (cond (Nat.ble i 35)
                            (entry Q3900_10.valid)
                            (entry Q4026_3.valid)))))))

theorem valid : RowData.Span 128 192 := by
    apply RowData.certify (l := 128) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R002

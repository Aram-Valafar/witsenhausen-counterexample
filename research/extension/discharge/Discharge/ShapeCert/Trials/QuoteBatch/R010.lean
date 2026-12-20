import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3774_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3778_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3782_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3806_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3806_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3806_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3810_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3810_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3810_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3810_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3810_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3810_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3814_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3814_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3814_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3822_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R010

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 20)
        (cond (Nat.ble i 9)
            (cond (Nat.ble i 4)
                (cond (Nat.ble i 1)
                    (cond (Nat.ble i 0)
                        (entry Q3770_3.valid)
                        (entry Q3770_4.valid))
                    (cond (Nat.ble i 2)
                        (entry Q3770_14.valid)
                        (cond (Nat.ble i 3)
                            (entry Q3770_15.valid)
                            (entry Q3774_9.valid))))
                (cond (Nat.ble i 6)
                    (cond (Nat.ble i 5)
                        (entry Q3778_9.valid)
                        (entry Q3782_9.valid))
                    (cond (Nat.ble i 7)
                        (entry Q3802_5.valid)
                        (cond (Nat.ble i 8)
                            (entry Q3802_6.valid)
                            (entry Q3802_7.valid)))))
            (cond (Nat.ble i 14)
                (cond (Nat.ble i 11)
                    (cond (Nat.ble i 10)
                        (entry Q3802_9.valid)
                        (entry Q3802_11.valid))
                    (cond (Nat.ble i 12)
                        (entry Q3802_12.valid)
                        (cond (Nat.ble i 13)
                            (entry Q3802_13.valid)
                            (entry Q3806_7.valid))))
                (cond (Nat.ble i 17)
                    (cond (Nat.ble i 15)
                        (entry Q3806_9.valid)
                        (cond (Nat.ble i 16)
                            (entry Q3806_11.valid)
                            (entry Q3810_6.valid)))
                    (cond (Nat.ble i 18)
                        (entry Q3810_7.valid)
                        (cond (Nat.ble i 19)
                            (entry Q3810_9.valid)
                            (entry Q3810_11.valid))))))
        (cond (Nat.ble i 31)
            (cond (Nat.ble i 25)
                (cond (Nat.ble i 22)
                    (cond (Nat.ble i 21)
                        (entry Q3810_12.valid)
                        (entry Q3810_13.valid))
                    (cond (Nat.ble i 23)
                        (entry Q3814_7.valid)
                        (cond (Nat.ble i 24)
                            (entry Q3814_9.valid)
                            (entry Q3814_11.valid))))
                (cond (Nat.ble i 28)
                    (cond (Nat.ble i 26)
                        (entry Q3818_5.valid)
                        (cond (Nat.ble i 27)
                            (entry Q3818_6.valid)
                            (entry Q3818_7.valid)))
                    (cond (Nat.ble i 29)
                        (entry Q3818_9.valid)
                        (cond (Nat.ble i 30)
                            (entry Q3818_11.valid)
                            (entry Q3818_12.valid)))))
            (cond (Nat.ble i 36)
                (cond (Nat.ble i 33)
                    (cond (Nat.ble i 32)
                        (entry Q3818_13.valid)
                        (entry Q3822_9.valid))
                    (cond (Nat.ble i 34)
                        (entry Q3834_5.valid)
                        (cond (Nat.ble i 35)
                            (entry Q3834_6.valid)
                            (entry Q3898_2.valid))))
                (cond (Nat.ble i 39)
                    (cond (Nat.ble i 37)
                        (entry Q3898_3.valid)
                        (cond (Nat.ble i 38)
                            (entry Q3898_4.valid)
                            (entry Q3898_14.valid)))
                    (cond (Nat.ble i 40)
                        (entry Q3898_15.valid)
                        (cond (Nat.ble i 41)
                            (entry Q4026_3.valid)
                            (entry Q4026_4.valid)))))))

theorem valid : RowData.Span 640 704 := by
    apply RowData.certify (l := 640) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R010

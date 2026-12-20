import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3774_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3778_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3782_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3810_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3814_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3822_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3822_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3826_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3826_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3826_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3826_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3830_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3830_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3830_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3830_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3838_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3838_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3838_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3840_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R015

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 23)
        (cond (Nat.ble i 11)
            (cond (Nat.ble i 5)
                (cond (Nat.ble i 2)
                    (cond (Nat.ble i 0)
                        (entry Q3770_3.valid)
                        (cond (Nat.ble i 1)
                            (entry Q3770_4.valid)
                            (entry Q3770_14.valid)))
                    (cond (Nat.ble i 3)
                        (entry Q3770_15.valid)
                        (cond (Nat.ble i 4)
                            (entry Q3774_9.valid)
                            (entry Q3778_7.valid))))
                (cond (Nat.ble i 8)
                    (cond (Nat.ble i 6)
                        (entry Q3782_7.valid)
                        (cond (Nat.ble i 7)
                            (entry Q3810_9.valid)
                            (entry Q3814_9.valid)))
                    (cond (Nat.ble i 9)
                        (entry Q3818_5.valid)
                        (cond (Nat.ble i 10)
                            (entry Q3818_6.valid)
                            (entry Q3818_7.valid)))))
            (cond (Nat.ble i 17)
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 12)
                        (entry Q3818_9.valid)
                        (cond (Nat.ble i 13)
                            (entry Q3818_12.valid)
                            (entry Q3818_13.valid)))
                    (cond (Nat.ble i 15)
                        (entry Q3822_9.valid)
                        (cond (Nat.ble i 16)
                            (entry Q3822_11.valid)
                            (entry Q3826_7.valid))))
                (cond (Nat.ble i 20)
                    (cond (Nat.ble i 18)
                        (entry Q3826_9.valid)
                        (cond (Nat.ble i 19)
                            (entry Q3826_11.valid)
                            (entry Q3826_13.valid)))
                    (cond (Nat.ble i 21)
                        (entry Q3830_7.valid)
                        (cond (Nat.ble i 22)
                            (entry Q3830_9.valid)
                            (entry Q3830_10.valid))))))
        (cond (Nat.ble i 35)
            (cond (Nat.ble i 29)
                (cond (Nat.ble i 26)
                    (cond (Nat.ble i 24)
                        (entry Q3830_11.valid)
                        (cond (Nat.ble i 25)
                            (entry Q3834_5.valid)
                            (entry Q3834_6.valid)))
                    (cond (Nat.ble i 27)
                        (entry Q3834_7.valid)
                        (cond (Nat.ble i 28)
                            (entry Q3834_9.valid)
                            (entry Q3834_10.valid))))
                (cond (Nat.ble i 32)
                    (cond (Nat.ble i 30)
                        (entry Q3834_11.valid)
                        (cond (Nat.ble i 31)
                            (entry Q3834_12.valid)
                            (entry Q3834_13.valid)))
                    (cond (Nat.ble i 33)
                        (entry Q3838_8.valid)
                        (cond (Nat.ble i 34)
                            (entry Q3838_9.valid)
                            (entry Q3838_11.valid)))))
            (cond (Nat.ble i 41)
                (cond (Nat.ble i 38)
                    (cond (Nat.ble i 36)
                        (entry Q3840_9.valid)
                        (cond (Nat.ble i 37)
                            (entry Q3842_10.valid)
                            (entry Q3842_11.valid)))
                    (cond (Nat.ble i 39)
                        (entry Q3842_13.valid)
                        (cond (Nat.ble i 40)
                            (entry Q3898_2.valid)
                            (entry Q3898_3.valid))))
                (cond (Nat.ble i 44)
                    (cond (Nat.ble i 42)
                        (entry Q3898_4.valid)
                        (cond (Nat.ble i 43)
                            (entry Q3898_12.valid)
                            (entry Q3898_14.valid)))
                    (cond (Nat.ble i 45)
                        (entry Q3898_15.valid)
                        (cond (Nat.ble i 46)
                            (entry Q4026_3.valid)
                            (entry Q4026_4.valid)))))))

theorem valid : RowData.Span 960 1024 := by
    apply RowData.certify (l := 960) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R015

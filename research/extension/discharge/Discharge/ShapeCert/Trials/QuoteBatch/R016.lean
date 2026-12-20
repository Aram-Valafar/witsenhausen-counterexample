import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3774_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3774_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3778_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3782_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3806_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3810_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3814_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3822_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3826_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3830_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3830_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3838_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3838_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3838_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3838_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3838_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3840_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3844_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R016

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 26)
        (cond (Nat.ble i 12)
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
                            (entry Q3774_7.valid)
                            (entry Q3774_9.valid))))
                (cond (Nat.ble i 8)
                    (cond (Nat.ble i 6)
                        (entry Q3778_7.valid)
                        (cond (Nat.ble i 7)
                            (entry Q3782_7.valid)
                            (entry Q3802_5.valid)))
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q3806_9.valid)
                            (entry Q3810_9.valid))
                        (cond (Nat.ble i 11)
                            (entry Q3814_9.valid)
                            (entry Q3818_5.valid)))))
            (cond (Nat.ble i 19)
                (cond (Nat.ble i 15)
                    (cond (Nat.ble i 13)
                        (entry Q3822_9.valid)
                        (cond (Nat.ble i 14)
                            (entry Q3826_9.valid)
                            (entry Q3830_9.valid)))
                    (cond (Nat.ble i 17)
                        (cond (Nat.ble i 16)
                            (entry Q3830_10.valid)
                            (entry Q3834_5.valid))
                        (cond (Nat.ble i 18)
                            (entry Q3834_6.valid)
                            (entry Q3834_7.valid))))
                (cond (Nat.ble i 22)
                    (cond (Nat.ble i 20)
                        (entry Q3834_9.valid)
                        (cond (Nat.ble i 21)
                            (entry Q3834_10.valid)
                            (entry Q3834_11.valid)))
                    (cond (Nat.ble i 24)
                        (cond (Nat.ble i 23)
                            (entry Q3834_12.valid)
                            (entry Q3834_13.valid))
                        (cond (Nat.ble i 25)
                            (entry Q3838_7.valid)
                            (entry Q3838_8.valid))))))
        (cond (Nat.ble i 40)
            (cond (Nat.ble i 33)
                (cond (Nat.ble i 29)
                    (cond (Nat.ble i 27)
                        (entry Q3838_9.valid)
                        (cond (Nat.ble i 28)
                            (entry Q3838_11.valid)
                            (entry Q3838_12.valid)))
                    (cond (Nat.ble i 31)
                        (cond (Nat.ble i 30)
                            (entry Q3840_9.valid)
                            (entry Q3842_5.valid))
                        (cond (Nat.ble i 32)
                            (entry Q3842_6.valid)
                            (entry Q3842_7.valid))))
                (cond (Nat.ble i 36)
                    (cond (Nat.ble i 34)
                        (entry Q3842_9.valid)
                        (cond (Nat.ble i 35)
                            (entry Q3842_10.valid)
                            (entry Q3842_11.valid)))
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q3842_12.valid)
                            (entry Q3842_13.valid))
                        (cond (Nat.ble i 39)
                            (entry Q3844_9.valid)
                            (entry Q3846_8.valid)))))
            (cond (Nat.ble i 47)
                (cond (Nat.ble i 43)
                    (cond (Nat.ble i 41)
                        (entry Q3846_9.valid)
                        (cond (Nat.ble i 42)
                            (entry Q3846_11.valid)
                            (entry Q3846_12.valid)))
                    (cond (Nat.ble i 45)
                        (cond (Nat.ble i 44)
                            (entry Q3866_12.valid)
                            (entry Q3898_2.valid))
                        (cond (Nat.ble i 46)
                            (entry Q3898_3.valid)
                            (entry Q3898_4.valid))))
                (cond (Nat.ble i 50)
                    (cond (Nat.ble i 48)
                        (entry Q3898_5.valid)
                        (cond (Nat.ble i 49)
                            (entry Q3898_12.valid)
                            (entry Q3898_13.valid)))
                    (cond (Nat.ble i 52)
                        (cond (Nat.ble i 51)
                            (entry Q3898_14.valid)
                            (entry Q3898_15.valid))
                        (cond (Nat.ble i 53)
                            (entry Q4026_3.valid)
                            (entry Q4026_4.valid)))))))

theorem valid : RowData.Span 1024 1088 := by
    apply RowData.certify (l := 1024) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R016

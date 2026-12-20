import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3774_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3774_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3778_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3786_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3790_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3794_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3810_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3814_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_13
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3848_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3852_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3854_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3854_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3854_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3854_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3856_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3892_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3894_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3896_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3900_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3902_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R019

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 34)
        (cond (Nat.ble i 16)
            (cond (Nat.ble i 7)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q3770_3.valid)
                            (entry Q3770_4.valid))
                        (cond (Nat.ble i 2)
                            (entry Q3770_14.valid)
                            (entry Q3770_15.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q3774_7.valid)
                            (entry Q3774_9.valid))
                        (cond (Nat.ble i 6)
                            (entry Q3778_7.valid)
                            (entry Q3786_5.valid))))
                (cond (Nat.ble i 11)
                    (cond (Nat.ble i 9)
                        (cond (Nat.ble i 8)
                            (entry Q3790_9.valid)
                            (entry Q3794_9.valid))
                        (cond (Nat.ble i 10)
                            (entry Q3802_5.valid)
                            (entry Q3810_7.valid)))
                    (cond (Nat.ble i 13)
                        (cond (Nat.ble i 12)
                            (entry Q3814_7.valid)
                            (entry Q3834_6.valid))
                        (cond (Nat.ble i 14)
                            (entry Q3834_12.valid)
                            (cond (Nat.ble i 15)
                                (entry Q3834_13.valid)
                                (entry Q3838_12.valid))))))
            (cond (Nat.ble i 25)
                (cond (Nat.ble i 20)
                    (cond (Nat.ble i 18)
                        (cond (Nat.ble i 17)
                            (entry Q3840_9.valid)
                            (entry Q3842_5.valid))
                        (cond (Nat.ble i 19)
                            (entry Q3842_6.valid)
                            (entry Q3842_7.valid)))
                    (cond (Nat.ble i 22)
                        (cond (Nat.ble i 21)
                            (entry Q3842_9.valid)
                            (entry Q3842_10.valid))
                        (cond (Nat.ble i 23)
                            (entry Q3842_11.valid)
                            (cond (Nat.ble i 24)
                                (entry Q3842_12.valid)
                                (entry Q3842_13.valid)))))
                (cond (Nat.ble i 29)
                    (cond (Nat.ble i 27)
                        (cond (Nat.ble i 26)
                            (entry Q3844_9.valid)
                            (entry Q3846_6.valid))
                        (cond (Nat.ble i 28)
                            (entry Q3846_7.valid)
                            (entry Q3846_8.valid)))
                    (cond (Nat.ble i 31)
                        (cond (Nat.ble i 30)
                            (entry Q3846_9.valid)
                            (entry Q3846_11.valid))
                        (cond (Nat.ble i 32)
                            (entry Q3846_12.valid)
                            (cond (Nat.ble i 33)
                                (entry Q3848_9.valid)
                                (entry Q3850_5.valid)))))))
        (cond (Nat.ble i 51)
            (cond (Nat.ble i 42)
                (cond (Nat.ble i 38)
                    (cond (Nat.ble i 36)
                        (cond (Nat.ble i 35)
                            (entry Q3850_6.valid)
                            (entry Q3850_7.valid))
                        (cond (Nat.ble i 37)
                            (entry Q3850_9.valid)
                            (entry Q3850_11.valid)))
                    (cond (Nat.ble i 40)
                        (cond (Nat.ble i 39)
                            (entry Q3850_12.valid)
                            (entry Q3850_13.valid))
                        (cond (Nat.ble i 41)
                            (entry Q3852_9.valid)
                            (entry Q3854_7.valid))))
                (cond (Nat.ble i 46)
                    (cond (Nat.ble i 44)
                        (cond (Nat.ble i 43)
                            (entry Q3854_9.valid)
                            (entry Q3854_11.valid))
                        (cond (Nat.ble i 45)
                            (entry Q3854_12.valid)
                            (entry Q3856_9.valid)))
                    (cond (Nat.ble i 48)
                        (cond (Nat.ble i 47)
                            (entry Q3858_7.valid)
                            (entry Q3858_11.valid))
                        (cond (Nat.ble i 49)
                            (entry Q3858_12.valid)
                            (cond (Nat.ble i 50)
                                (entry Q3858_13.valid)
                                (entry Q3866_5.valid))))))
            (cond (Nat.ble i 60)
                (cond (Nat.ble i 55)
                    (cond (Nat.ble i 53)
                        (cond (Nat.ble i 52)
                            (entry Q3866_6.valid)
                            (entry Q3866_11.valid))
                        (cond (Nat.ble i 54)
                            (entry Q3866_12.valid)
                            (entry Q3866_13.valid)))
                    (cond (Nat.ble i 57)
                        (cond (Nat.ble i 56)
                            (entry Q3892_10.valid)
                            (entry Q3894_9.valid))
                        (cond (Nat.ble i 58)
                            (entry Q3896_10.valid)
                            (cond (Nat.ble i 59)
                                (entry Q3898_2.valid)
                                (entry Q3898_3.valid)))))
                (cond (Nat.ble i 64)
                    (cond (Nat.ble i 62)
                        (cond (Nat.ble i 61)
                            (entry Q3898_4.valid)
                            (entry Q3898_12.valid))
                        (cond (Nat.ble i 63)
                            (entry Q3898_13.valid)
                            (entry Q3898_14.valid)))
                    (cond (Nat.ble i 66)
                        (cond (Nat.ble i 65)
                            (entry Q3898_15.valid)
                            (entry Q3900_10.valid))
                        (cond (Nat.ble i 67)
                            (entry Q3902_9.valid)
                            (cond (Nat.ble i 68)
                                (entry Q4026_3.valid)
                                (entry Q4026_4.valid))))))))

theorem valid : RowData.Span 1216 1280 := by
    apply RowData.certify (l := 1216) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R019

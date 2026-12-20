import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3778_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3782_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3782_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3786_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3790_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3794_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3798_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3806_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3810_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3844_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_11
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3862_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3862_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3862_12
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q3904_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R020

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 32)
        (cond (Nat.ble i 15)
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
                            (entry Q3778_7.valid)
                            (entry Q3782_7.valid))
                        (cond (Nat.ble i 6)
                            (entry Q3782_9.valid)
                            (entry Q3786_5.valid))))
                (cond (Nat.ble i 11)
                    (cond (Nat.ble i 9)
                        (cond (Nat.ble i 8)
                            (entry Q3790_9.valid)
                            (entry Q3794_9.valid))
                        (cond (Nat.ble i 10)
                            (entry Q3798_9.valid)
                            (entry Q3802_5.valid)))
                    (cond (Nat.ble i 13)
                        (cond (Nat.ble i 12)
                            (entry Q3806_9.valid)
                            (entry Q3810_9.valid))
                        (cond (Nat.ble i 14)
                            (entry Q3834_12.valid)
                            (entry Q3834_13.valid)))))
            (cond (Nat.ble i 23)
                (cond (Nat.ble i 19)
                    (cond (Nat.ble i 17)
                        (cond (Nat.ble i 16)
                            (entry Q3842_5.valid)
                            (entry Q3842_6.valid))
                        (cond (Nat.ble i 18)
                            (entry Q3842_10.valid)
                            (entry Q3842_11.valid)))
                    (cond (Nat.ble i 21)
                        (cond (Nat.ble i 20)
                            (entry Q3842_12.valid)
                            (entry Q3842_13.valid))
                        (cond (Nat.ble i 22)
                            (entry Q3844_9.valid)
                            (entry Q3846_8.valid))))
                (cond (Nat.ble i 27)
                    (cond (Nat.ble i 25)
                        (cond (Nat.ble i 24)
                            (entry Q3846_9.valid)
                            (entry Q3846_11.valid))
                        (cond (Nat.ble i 26)
                            (entry Q3848_9.valid)
                            (entry Q3850_5.valid)))
                    (cond (Nat.ble i 29)
                        (cond (Nat.ble i 28)
                            (entry Q3850_6.valid)
                            (entry Q3850_7.valid))
                        (cond (Nat.ble i 30)
                            (entry Q3850_9.valid)
                            (cond (Nat.ble i 31)
                                (entry Q3850_11.valid)
                                (entry Q3850_12.valid)))))))
        (cond (Nat.ble i 49)
            (cond (Nat.ble i 40)
                (cond (Nat.ble i 36)
                    (cond (Nat.ble i 34)
                        (cond (Nat.ble i 33)
                            (entry Q3850_13.valid)
                            (entry Q3852_9.valid))
                        (cond (Nat.ble i 35)
                            (entry Q3854_7.valid)
                            (entry Q3854_9.valid)))
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q3854_11.valid)
                            (entry Q3854_12.valid))
                        (cond (Nat.ble i 39)
                            (entry Q3856_9.valid)
                            (entry Q3858_5.valid))))
                (cond (Nat.ble i 44)
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q3858_6.valid)
                            (entry Q3858_7.valid))
                        (cond (Nat.ble i 43)
                            (entry Q3858_11.valid)
                            (entry Q3858_12.valid)))
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q3858_13.valid)
                            (entry Q3862_7.valid))
                        (cond (Nat.ble i 47)
                            (entry Q3862_11.valid)
                            (cond (Nat.ble i 48)
                                (entry Q3862_12.valid)
                                (entry Q3866_12.valid))))))
            (cond (Nat.ble i 57)
                (cond (Nat.ble i 53)
                    (cond (Nat.ble i 51)
                        (cond (Nat.ble i 50)
                            (entry Q3866_13.valid)
                            (entry Q3892_10.valid))
                        (cond (Nat.ble i 52)
                            (entry Q3894_9.valid)
                            (entry Q3896_10.valid)))
                    (cond (Nat.ble i 55)
                        (cond (Nat.ble i 54)
                            (entry Q3898_2.valid)
                            (entry Q3898_3.valid))
                        (cond (Nat.ble i 56)
                            (entry Q3898_4.valid)
                            (entry Q3898_12.valid))))
                (cond (Nat.ble i 61)
                    (cond (Nat.ble i 59)
                        (cond (Nat.ble i 58)
                            (entry Q3898_13.valid)
                            (entry Q3898_14.valid))
                        (cond (Nat.ble i 60)
                            (entry Q3898_15.valid)
                            (entry Q3900_10.valid)))
                    (cond (Nat.ble i 63)
                        (cond (Nat.ble i 62)
                            (entry Q3902_9.valid)
                            (entry Q3904_10.valid))
                        (cond (Nat.ble i 64)
                            (entry Q4026_3.valid)
                            (cond (Nat.ble i 65)
                                (entry Q4026_4.valid)
                                (entry Q4026_14.valid))))))))

theorem valid : RowData.Span 1280 1344 := by
    apply RowData.certify (l := 1280) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R020

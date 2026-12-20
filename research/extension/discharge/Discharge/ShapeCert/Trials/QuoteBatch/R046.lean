import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3940_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3942_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3942_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3944_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3948_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3950_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3950_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3951_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3951_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3951_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3953_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3953_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3953_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3955_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3955_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3956_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3956_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3957_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3957_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3958_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3958_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3958_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3958_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3958_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3958_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3959_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3959_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3960_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3961_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3961_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3963_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3963_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3965_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3965_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3966_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4274_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q4282_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4282_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4286_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q4290_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q4294_8

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R046

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 41)
        (cond (Nat.ble i 20)
            (cond (Nat.ble i 9)
                (cond (Nat.ble i 4)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q3770_4.valid)
                            (entry Q3898_3.valid))
                        (cond (Nat.ble i 2)
                            (entry Q3898_4.valid)
                            (cond (Nat.ble i 3)
                                (entry Q3898_5.valid)
                                (entry Q3898_6.valid))))
                    (cond (Nat.ble i 6)
                        (cond (Nat.ble i 5)
                            (entry Q3898_11.valid)
                            (entry Q3898_13.valid))
                        (cond (Nat.ble i 7)
                            (entry Q3898_14.valid)
                            (cond (Nat.ble i 8)
                                (entry Q3898_15.valid)
                                (entry Q3930_7.valid)))))
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 11)
                        (cond (Nat.ble i 10)
                            (entry Q3930_8.valid)
                            (entry Q3930_9.valid))
                        (cond (Nat.ble i 12)
                            (entry Q3930_12.valid)
                            (cond (Nat.ble i 13)
                                (entry Q3930_13.valid)
                                (entry Q3938_5.valid))))
                    (cond (Nat.ble i 17)
                        (cond (Nat.ble i 15)
                            (entry Q3938_6.valid)
                            (cond (Nat.ble i 16)
                                (entry Q3938_7.valid)
                                (entry Q3940_9.valid)))
                        (cond (Nat.ble i 18)
                            (entry Q3942_7.valid)
                            (cond (Nat.ble i 19)
                                (entry Q3942_9.valid)
                                (entry Q3944_9.valid))))))
            (cond (Nat.ble i 30)
                (cond (Nat.ble i 25)
                    (cond (Nat.ble i 22)
                        (cond (Nat.ble i 21)
                            (entry Q3946_5.valid)
                            (entry Q3946_6.valid))
                        (cond (Nat.ble i 23)
                            (entry Q3946_7.valid)
                            (cond (Nat.ble i 24)
                                (entry Q3946_11.valid)
                                (entry Q3946_12.valid))))
                    (cond (Nat.ble i 27)
                        (cond (Nat.ble i 26)
                            (entry Q3946_13.valid)
                            (entry Q3948_9.valid))
                        (cond (Nat.ble i 28)
                            (entry Q3950_9.valid)
                            (cond (Nat.ble i 29)
                                (entry Q3950_10.valid)
                                (entry Q3951_8.valid)))))
                (cond (Nat.ble i 35)
                    (cond (Nat.ble i 32)
                        (cond (Nat.ble i 31)
                            (entry Q3951_9.valid)
                            (entry Q3951_10.valid))
                        (cond (Nat.ble i 33)
                            (entry Q3953_8.valid)
                            (cond (Nat.ble i 34)
                                (entry Q3953_9.valid)
                                (entry Q3953_10.valid))))
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 36)
                            (entry Q3954_5.valid)
                            (cond (Nat.ble i 37)
                                (entry Q3954_6.valid)
                                (entry Q3954_7.valid)))
                        (cond (Nat.ble i 39)
                            (entry Q3954_9.valid)
                            (cond (Nat.ble i 40)
                                (entry Q3954_11.valid)
                                (entry Q3954_12.valid)))))))
        (cond (Nat.ble i 62)
            (cond (Nat.ble i 51)
                (cond (Nat.ble i 46)
                    (cond (Nat.ble i 43)
                        (cond (Nat.ble i 42)
                            (entry Q3954_13.valid)
                            (entry Q3955_8.valid))
                        (cond (Nat.ble i 44)
                            (entry Q3955_10.valid)
                            (cond (Nat.ble i 45)
                                (entry Q3956_7.valid)
                                (entry Q3956_9.valid))))
                    (cond (Nat.ble i 48)
                        (cond (Nat.ble i 47)
                            (entry Q3957_8.valid)
                            (entry Q3957_10.valid))
                        (cond (Nat.ble i 49)
                            (entry Q3958_6.valid)
                            (cond (Nat.ble i 50)
                                (entry Q3958_7.valid)
                                (entry Q3958_9.valid)))))
                (cond (Nat.ble i 56)
                    (cond (Nat.ble i 53)
                        (cond (Nat.ble i 52)
                            (entry Q3958_11.valid)
                            (entry Q3958_12.valid))
                        (cond (Nat.ble i 54)
                            (entry Q3958_13.valid)
                            (cond (Nat.ble i 55)
                                (entry Q3959_7.valid)
                                (entry Q3959_10.valid))))
                    (cond (Nat.ble i 59)
                        (cond (Nat.ble i 57)
                            (entry Q3960_9.valid)
                            (cond (Nat.ble i 58)
                                (entry Q3961_8.valid)
                                (entry Q3961_10.valid)))
                        (cond (Nat.ble i 60)
                            (entry Q3962_4.valid)
                            (cond (Nat.ble i 61)
                                (entry Q3962_5.valid)
                                (entry Q3962_6.valid))))))
            (cond (Nat.ble i 73)
                (cond (Nat.ble i 67)
                    (cond (Nat.ble i 64)
                        (cond (Nat.ble i 63)
                            (entry Q3962_7.valid)
                            (entry Q3962_11.valid))
                        (cond (Nat.ble i 65)
                            (entry Q3962_12.valid)
                            (cond (Nat.ble i 66)
                                (entry Q3962_13.valid)
                                (entry Q3963_8.valid))))
                    (cond (Nat.ble i 70)
                        (cond (Nat.ble i 68)
                            (entry Q3963_10.valid)
                            (cond (Nat.ble i 69)
                                (entry Q3965_8.valid)
                                (entry Q3965_10.valid)))
                        (cond (Nat.ble i 71)
                            (entry Q3966_11.valid)
                            (cond (Nat.ble i 72)
                                (entry Q4026_2.valid)
                                (entry Q4026_3.valid)))))
                (cond (Nat.ble i 78)
                    (cond (Nat.ble i 75)
                        (cond (Nat.ble i 74)
                            (entry Q4026_4.valid)
                            (entry Q4026_13.valid))
                        (cond (Nat.ble i 76)
                            (entry Q4026_14.valid)
                            (cond (Nat.ble i 77)
                                (entry Q4026_15.valid)
                                (entry Q4154_3.valid))))
                    (cond (Nat.ble i 81)
                        (cond (Nat.ble i 79)
                            (entry Q4274_8.valid)
                            (cond (Nat.ble i 80)
                                (entry Q4282_3.valid)
                                (entry Q4282_4.valid)))
                        (cond (Nat.ble i 82)
                            (entry Q4286_10.valid)
                            (cond (Nat.ble i 83)
                                (entry Q4290_8.valid)
                                (entry Q4294_8.valid))))))))

theorem valid : RowData.Span 2944 3008 := by
    apply RowData.certify (l := 2944) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R046

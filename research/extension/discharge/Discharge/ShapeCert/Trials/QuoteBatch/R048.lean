import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3951_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3953_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3955_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3955_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3957_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3957_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3958_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3958_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3958_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3959_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3960_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3961_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3961_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3963_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3963_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3964_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3964_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3965_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3965_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3966_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3966_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3966_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3966_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3966_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3966_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3967_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3967_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3967_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3969_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3970_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3970_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3970_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3970_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3970_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3970_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3970_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3971_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3973_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3973_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3978_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3978_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3978_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3994_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3994_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4282_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4410_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4410_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R048

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 40)
        (cond (Nat.ble i 19)
            (cond (Nat.ble i 9)
                (cond (Nat.ble i 4)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q3770_4.valid)
                            (entry Q3898_3.valid))
                        (cond (Nat.ble i 2)
                            (entry Q3898_4.valid)
                            (cond (Nat.ble i 3)
                                (entry Q3898_6.valid)
                                (entry Q3898_11.valid))))
                    (cond (Nat.ble i 6)
                        (cond (Nat.ble i 5)
                            (entry Q3898_13.valid)
                            (entry Q3898_14.valid))
                        (cond (Nat.ble i 7)
                            (entry Q3898_15.valid)
                            (cond (Nat.ble i 8)
                                (entry Q3930_6.valid)
                                (entry Q3946_6.valid)))))
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 11)
                        (cond (Nat.ble i 10)
                            (entry Q3946_7.valid)
                            (entry Q3946_12.valid))
                        (cond (Nat.ble i 12)
                            (entry Q3946_13.valid)
                            (cond (Nat.ble i 13)
                                (entry Q3951_8.valid)
                                (entry Q3953_8.valid))))
                    (cond (Nat.ble i 16)
                        (cond (Nat.ble i 15)
                            (entry Q3954_5.valid)
                            (entry Q3954_6.valid))
                        (cond (Nat.ble i 17)
                            (entry Q3954_7.valid)
                            (cond (Nat.ble i 18)
                                (entry Q3954_9.valid)
                                (entry Q3954_12.valid))))))
            (cond (Nat.ble i 29)
                (cond (Nat.ble i 24)
                    (cond (Nat.ble i 21)
                        (cond (Nat.ble i 20)
                            (entry Q3954_13.valid)
                            (entry Q3955_8.valid))
                        (cond (Nat.ble i 22)
                            (entry Q3955_10.valid)
                            (cond (Nat.ble i 23)
                                (entry Q3957_8.valid)
                                (entry Q3957_10.valid))))
                    (cond (Nat.ble i 26)
                        (cond (Nat.ble i 25)
                            (entry Q3958_9.valid)
                            (entry Q3958_12.valid))
                        (cond (Nat.ble i 27)
                            (entry Q3958_13.valid)
                            (cond (Nat.ble i 28)
                                (entry Q3959_10.valid)
                                (entry Q3960_9.valid)))))
                (cond (Nat.ble i 34)
                    (cond (Nat.ble i 31)
                        (cond (Nat.ble i 30)
                            (entry Q3961_8.valid)
                            (entry Q3961_10.valid))
                        (cond (Nat.ble i 32)
                            (entry Q3962_5.valid)
                            (cond (Nat.ble i 33)
                                (entry Q3962_6.valid)
                                (entry Q3962_7.valid))))
                    (cond (Nat.ble i 37)
                        (cond (Nat.ble i 35)
                            (entry Q3962_9.valid)
                            (cond (Nat.ble i 36)
                                (entry Q3962_11.valid)
                                (entry Q3962_12.valid)))
                        (cond (Nat.ble i 38)
                            (entry Q3962_13.valid)
                            (cond (Nat.ble i 39)
                                (entry Q3963_8.valid)
                                (entry Q3963_10.valid)))))))
        (cond (Nat.ble i 61)
            (cond (Nat.ble i 50)
                (cond (Nat.ble i 45)
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q3964_7.valid)
                            (entry Q3964_10.valid))
                        (cond (Nat.ble i 43)
                            (entry Q3965_8.valid)
                            (cond (Nat.ble i 44)
                                (entry Q3965_10.valid)
                                (entry Q3966_6.valid))))
                    (cond (Nat.ble i 47)
                        (cond (Nat.ble i 46)
                            (entry Q3966_7.valid)
                            (entry Q3966_9.valid))
                        (cond (Nat.ble i 48)
                            (entry Q3966_11.valid)
                            (cond (Nat.ble i 49)
                                (entry Q3966_12.valid)
                                (entry Q3966_13.valid)))))
                (cond (Nat.ble i 55)
                    (cond (Nat.ble i 52)
                        (cond (Nat.ble i 51)
                            (entry Q3967_7.valid)
                            (entry Q3967_9.valid))
                        (cond (Nat.ble i 53)
                            (entry Q3967_10.valid)
                            (cond (Nat.ble i 54)
                                (entry Q3969_10.valid)
                                (entry Q3970_5.valid))))
                    (cond (Nat.ble i 58)
                        (cond (Nat.ble i 56)
                            (entry Q3970_6.valid)
                            (cond (Nat.ble i 57)
                                (entry Q3970_7.valid)
                                (entry Q3970_9.valid)))
                        (cond (Nat.ble i 59)
                            (entry Q3970_11.valid)
                            (cond (Nat.ble i 60)
                                (entry Q3970_12.valid)
                                (entry Q3970_13.valid))))))
            (cond (Nat.ble i 71)
                (cond (Nat.ble i 66)
                    (cond (Nat.ble i 63)
                        (cond (Nat.ble i 62)
                            (entry Q3971_10.valid)
                            (entry Q3973_9.valid))
                        (cond (Nat.ble i 64)
                            (entry Q3973_10.valid)
                            (cond (Nat.ble i 65)
                                (entry Q3978_5.valid)
                                (entry Q3978_6.valid))))
                    (cond (Nat.ble i 68)
                        (cond (Nat.ble i 67)
                            (entry Q3978_12.valid)
                            (entry Q3994_6.valid))
                        (cond (Nat.ble i 69)
                            (entry Q3994_12.valid)
                            (cond (Nat.ble i 70)
                                (entry Q4026_2.valid)
                                (entry Q4026_3.valid)))))
                (cond (Nat.ble i 76)
                    (cond (Nat.ble i 73)
                        (cond (Nat.ble i 72)
                            (entry Q4026_4.valid)
                            (entry Q4026_5.valid))
                        (cond (Nat.ble i 74)
                            (entry Q4026_11.valid)
                            (cond (Nat.ble i 75)
                                (entry Q4026_13.valid)
                                (entry Q4026_14.valid))))
                    (cond (Nat.ble i 79)
                        (cond (Nat.ble i 77)
                            (entry Q4026_15.valid)
                            (cond (Nat.ble i 78)
                                (entry Q4154_3.valid)
                                (entry Q4154_4.valid)))
                        (cond (Nat.ble i 80)
                            (entry Q4282_4.valid)
                            (cond (Nat.ble i 81)
                                (entry Q4410_3.valid)
                                (entry Q4410_4.valid))))))))

theorem valid : RowData.Span 3072 3136 := by
    apply RowData.certify (l := 3072) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R048

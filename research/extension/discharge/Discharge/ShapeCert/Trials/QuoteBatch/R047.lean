import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3948_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3950_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3951_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3953_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3953_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3954_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3955_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3955_10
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q3960_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3960_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3960_10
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q3965_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3965_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3966_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3966_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3966_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3966_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3967_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3967_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3969_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3970_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3970_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3978_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3978_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4282_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4410_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4410_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R047

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 37)
        (cond (Nat.ble i 18)
            (cond (Nat.ble i 8)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q3770_4.valid)
                            (entry Q3898_3.valid))
                        (cond (Nat.ble i 2)
                            (entry Q3898_4.valid)
                            (entry Q3898_6.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q3898_7.valid)
                            (entry Q3898_8.valid))
                        (cond (Nat.ble i 6)
                            (entry Q3898_11.valid)
                            (cond (Nat.ble i 7)
                                (entry Q3898_13.valid)
                                (entry Q3898_14.valid)))))
                (cond (Nat.ble i 13)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q3898_15.valid)
                            (entry Q3930_13.valid))
                        (cond (Nat.ble i 11)
                            (entry Q3946_5.valid)
                            (cond (Nat.ble i 12)
                                (entry Q3946_6.valid)
                                (entry Q3946_7.valid))))
                    (cond (Nat.ble i 15)
                        (cond (Nat.ble i 14)
                            (entry Q3948_9.valid)
                            (entry Q3950_9.valid))
                        (cond (Nat.ble i 16)
                            (entry Q3951_8.valid)
                            (cond (Nat.ble i 17)
                                (entry Q3953_8.valid)
                                (entry Q3953_10.valid))))))
            (cond (Nat.ble i 27)
                (cond (Nat.ble i 22)
                    (cond (Nat.ble i 20)
                        (cond (Nat.ble i 19)
                            (entry Q3954_5.valid)
                            (entry Q3954_6.valid))
                        (cond (Nat.ble i 21)
                            (entry Q3954_7.valid)
                            (entry Q3954_11.valid)))
                    (cond (Nat.ble i 24)
                        (cond (Nat.ble i 23)
                            (entry Q3954_12.valid)
                            (entry Q3954_13.valid))
                        (cond (Nat.ble i 25)
                            (entry Q3955_8.valid)
                            (cond (Nat.ble i 26)
                                (entry Q3955_10.valid)
                                (entry Q3957_8.valid)))))
                (cond (Nat.ble i 32)
                    (cond (Nat.ble i 29)
                        (cond (Nat.ble i 28)
                            (entry Q3957_10.valid)
                            (entry Q3958_6.valid))
                        (cond (Nat.ble i 30)
                            (entry Q3958_7.valid)
                            (cond (Nat.ble i 31)
                                (entry Q3958_9.valid)
                                (entry Q3958_11.valid))))
                    (cond (Nat.ble i 34)
                        (cond (Nat.ble i 33)
                            (entry Q3958_12.valid)
                            (entry Q3958_13.valid))
                        (cond (Nat.ble i 35)
                            (entry Q3959_7.valid)
                            (cond (Nat.ble i 36)
                                (entry Q3959_10.valid)
                                (entry Q3960_7.valid)))))))
        (cond (Nat.ble i 56)
            (cond (Nat.ble i 46)
                (cond (Nat.ble i 41)
                    (cond (Nat.ble i 39)
                        (cond (Nat.ble i 38)
                            (entry Q3960_9.valid)
                            (entry Q3960_10.valid))
                        (cond (Nat.ble i 40)
                            (entry Q3961_8.valid)
                            (entry Q3961_10.valid)))
                    (cond (Nat.ble i 43)
                        (cond (Nat.ble i 42)
                            (entry Q3962_5.valid)
                            (entry Q3962_6.valid))
                        (cond (Nat.ble i 44)
                            (entry Q3962_7.valid)
                            (cond (Nat.ble i 45)
                                (entry Q3962_9.valid)
                                (entry Q3962_11.valid)))))
                (cond (Nat.ble i 51)
                    (cond (Nat.ble i 48)
                        (cond (Nat.ble i 47)
                            (entry Q3962_12.valid)
                            (entry Q3962_13.valid))
                        (cond (Nat.ble i 49)
                            (entry Q3963_8.valid)
                            (cond (Nat.ble i 50)
                                (entry Q3963_10.valid)
                                (entry Q3965_8.valid))))
                    (cond (Nat.ble i 53)
                        (cond (Nat.ble i 52)
                            (entry Q3965_10.valid)
                            (entry Q3966_9.valid))
                        (cond (Nat.ble i 54)
                            (entry Q3966_11.valid)
                            (cond (Nat.ble i 55)
                                (entry Q3966_12.valid)
                                (entry Q3966_13.valid))))))
            (cond (Nat.ble i 65)
                (cond (Nat.ble i 60)
                    (cond (Nat.ble i 58)
                        (cond (Nat.ble i 57)
                            (entry Q3967_9.valid)
                            (entry Q3967_10.valid))
                        (cond (Nat.ble i 59)
                            (entry Q3969_10.valid)
                            (entry Q3970_6.valid)))
                    (cond (Nat.ble i 62)
                        (cond (Nat.ble i 61)
                            (entry Q3970_11.valid)
                            (entry Q3978_6.valid))
                        (cond (Nat.ble i 63)
                            (entry Q3978_12.valid)
                            (cond (Nat.ble i 64)
                                (entry Q4026_2.valid)
                                (entry Q4026_3.valid)))))
                (cond (Nat.ble i 70)
                    (cond (Nat.ble i 67)
                        (cond (Nat.ble i 66)
                            (entry Q4026_4.valid)
                            (entry Q4026_5.valid))
                        (cond (Nat.ble i 68)
                            (entry Q4026_11.valid)
                            (cond (Nat.ble i 69)
                                (entry Q4026_13.valid)
                                (entry Q4026_14.valid))))
                    (cond (Nat.ble i 72)
                        (cond (Nat.ble i 71)
                            (entry Q4026_15.valid)
                            (entry Q4154_3.valid))
                        (cond (Nat.ble i 73)
                            (entry Q4282_4.valid)
                            (cond (Nat.ble i 74)
                                (entry Q4410_3.valid)
                                (entry Q4410_4.valid))))))))

theorem valid : RowData.Span 3008 3072 := by
    apply RowData.certify (l := 3008) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R047

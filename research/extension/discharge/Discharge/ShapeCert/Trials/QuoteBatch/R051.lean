import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3966_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3966_13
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q3974_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3974_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3974_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3974_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3974_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3974_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3974_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3974_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3975_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3975_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3975_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3976_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3976_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3976_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3977_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3977_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3978_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3978_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3978_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3978_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3978_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3978_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3978_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3980_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3980_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3982_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3982_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3984_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3986_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3986_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3994_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3994_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3994_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3994_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q4030_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q4150_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4282_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4282_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4410_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4410_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R051

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 36)
        (cond (Nat.ble i 17)
            (cond (Nat.ble i 8)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q3770_4.valid)
                            (entry Q3898_3.valid))
                        (cond (Nat.ble i 2)
                            (entry Q3898_4.valid)
                            (entry Q3898_14.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q3898_15.valid)
                            (entry Q3962_6.valid))
                        (cond (Nat.ble i 6)
                            (entry Q3962_7.valid)
                            (cond (Nat.ble i 7)
                                (entry Q3962_11.valid)
                                (entry Q3962_12.valid)))))
                (cond (Nat.ble i 12)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q3962_13.valid)
                            (entry Q3966_12.valid))
                        (cond (Nat.ble i 11)
                            (entry Q3966_13.valid)
                            (entry Q3967_10.valid)))
                    (cond (Nat.ble i 14)
                        (cond (Nat.ble i 13)
                            (entry Q3969_10.valid)
                            (entry Q3970_5.valid))
                        (cond (Nat.ble i 15)
                            (entry Q3970_6.valid)
                            (cond (Nat.ble i 16)
                                (entry Q3970_7.valid)
                                (entry Q3970_9.valid))))))
            (cond (Nat.ble i 26)
                (cond (Nat.ble i 21)
                    (cond (Nat.ble i 19)
                        (cond (Nat.ble i 18)
                            (entry Q3970_11.valid)
                            (entry Q3970_12.valid))
                        (cond (Nat.ble i 20)
                            (entry Q3970_13.valid)
                            (entry Q3971_10.valid)))
                    (cond (Nat.ble i 23)
                        (cond (Nat.ble i 22)
                            (entry Q3973_9.valid)
                            (entry Q3973_10.valid))
                        (cond (Nat.ble i 24)
                            (entry Q3974_6.valid)
                            (cond (Nat.ble i 25)
                                (entry Q3974_7.valid)
                                (entry Q3974_8.valid)))))
                (cond (Nat.ble i 31)
                    (cond (Nat.ble i 28)
                        (cond (Nat.ble i 27)
                            (entry Q3974_9.valid)
                            (entry Q3974_10.valid))
                        (cond (Nat.ble i 29)
                            (entry Q3974_11.valid)
                            (cond (Nat.ble i 30)
                                (entry Q3974_12.valid)
                                (entry Q3974_13.valid))))
                    (cond (Nat.ble i 33)
                        (cond (Nat.ble i 32)
                            (entry Q3975_6.valid)
                            (entry Q3975_7.valid))
                        (cond (Nat.ble i 34)
                            (entry Q3975_9.valid)
                            (cond (Nat.ble i 35)
                                (entry Q3976_8.valid)
                                (entry Q3976_9.valid)))))))
        (cond (Nat.ble i 55)
            (cond (Nat.ble i 45)
                (cond (Nat.ble i 40)
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q3976_11.valid)
                            (entry Q3977_8.valid))
                        (cond (Nat.ble i 39)
                            (entry Q3977_9.valid)
                            (entry Q3978_5.valid)))
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q3978_6.valid)
                            (entry Q3978_7.valid))
                        (cond (Nat.ble i 43)
                            (entry Q3978_9.valid)
                            (cond (Nat.ble i 44)
                                (entry Q3978_11.valid)
                                (entry Q3978_12.valid)))))
                (cond (Nat.ble i 50)
                    (cond (Nat.ble i 47)
                        (cond (Nat.ble i 46)
                            (entry Q3978_13.valid)
                            (entry Q3980_8.valid))
                        (cond (Nat.ble i 48)
                            (entry Q3980_9.valid)
                            (cond (Nat.ble i 49)
                                (entry Q3982_8.valid)
                                (entry Q3982_9.valid))))
                    (cond (Nat.ble i 52)
                        (cond (Nat.ble i 51)
                            (entry Q3984_9.valid)
                            (entry Q3986_11.valid))
                        (cond (Nat.ble i 53)
                            (entry Q3986_12.valid)
                            (cond (Nat.ble i 54)
                                (entry Q3994_10.valid)
                                (entry Q3994_11.valid))))))
            (cond (Nat.ble i 64)
                (cond (Nat.ble i 59)
                    (cond (Nat.ble i 57)
                        (cond (Nat.ble i 56)
                            (entry Q3994_12.valid)
                            (entry Q3994_13.valid))
                        (cond (Nat.ble i 58)
                            (entry Q4026_2.valid)
                            (entry Q4026_3.valid)))
                    (cond (Nat.ble i 61)
                        (cond (Nat.ble i 60)
                            (entry Q4026_4.valid)
                            (entry Q4026_6.valid))
                        (cond (Nat.ble i 62)
                            (entry Q4026_11.valid)
                            (cond (Nat.ble i 63)
                                (entry Q4026_13.valid)
                                (entry Q4026_14.valid)))))
                (cond (Nat.ble i 69)
                    (cond (Nat.ble i 66)
                        (cond (Nat.ble i 65)
                            (entry Q4026_15.valid)
                            (entry Q4030_10.valid))
                        (cond (Nat.ble i 67)
                            (entry Q4150_9.valid)
                            (cond (Nat.ble i 68)
                                (entry Q4154_3.valid)
                                (entry Q4154_4.valid))))
                    (cond (Nat.ble i 71)
                        (cond (Nat.ble i 70)
                            (entry Q4154_14.valid)
                            (entry Q4282_3.valid))
                        (cond (Nat.ble i 72)
                            (entry Q4282_4.valid)
                            (cond (Nat.ble i 73)
                                (entry Q4410_3.valid)
                                (entry Q4410_4.valid))))))))

theorem valid : RowData.Span 3264 3328 := by
    apply RowData.certify (l := 3264) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R051

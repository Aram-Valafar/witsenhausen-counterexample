import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3894_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3896_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3900_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3974_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3974_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3974_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3974_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3975_9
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q3982_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3982_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3982_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3982_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3982_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3982_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3984_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3985_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3986_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3986_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3986_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3986_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3986_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3986_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3986_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3986_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3986_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3987_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3989_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3989_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3990_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3990_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3991_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3994_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3994_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3994_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3994_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3994_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3994_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3994_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q4150_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4282_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4282_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4410_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4410_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R053

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 39)
        (cond (Nat.ble i 19)
            (cond (Nat.ble i 9)
                (cond (Nat.ble i 4)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q3770_4.valid)
                            (entry Q3894_9.valid))
                        (cond (Nat.ble i 2)
                            (entry Q3896_9.valid)
                            (cond (Nat.ble i 3)
                                (entry Q3898_2.valid)
                                (entry Q3898_3.valid))))
                    (cond (Nat.ble i 6)
                        (cond (Nat.ble i 5)
                            (entry Q3898_4.valid)
                            (entry Q3898_12.valid))
                        (cond (Nat.ble i 7)
                            (entry Q3898_13.valid)
                            (cond (Nat.ble i 8)
                                (entry Q3898_14.valid)
                                (entry Q3898_15.valid)))))
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 11)
                        (cond (Nat.ble i 10)
                            (entry Q3900_10.valid)
                            (entry Q3962_6.valid))
                        (cond (Nat.ble i 12)
                            (entry Q3962_12.valid)
                            (cond (Nat.ble i 13)
                                (entry Q3962_13.valid)
                                (entry Q3974_7.valid))))
                    (cond (Nat.ble i 16)
                        (cond (Nat.ble i 15)
                            (entry Q3974_8.valid)
                            (entry Q3974_12.valid))
                        (cond (Nat.ble i 17)
                            (entry Q3974_13.valid)
                            (cond (Nat.ble i 18)
                                (entry Q3975_9.valid)
                                (entry Q3977_9.valid))))))
            (cond (Nat.ble i 29)
                (cond (Nat.ble i 24)
                    (cond (Nat.ble i 21)
                        (cond (Nat.ble i 20)
                            (entry Q3978_5.valid)
                            (entry Q3978_6.valid))
                        (cond (Nat.ble i 22)
                            (entry Q3978_7.valid)
                            (cond (Nat.ble i 23)
                                (entry Q3978_9.valid)
                                (entry Q3978_11.valid))))
                    (cond (Nat.ble i 26)
                        (cond (Nat.ble i 25)
                            (entry Q3978_12.valid)
                            (entry Q3978_13.valid))
                        (cond (Nat.ble i 27)
                            (entry Q3980_8.valid)
                            (cond (Nat.ble i 28)
                                (entry Q3980_9.valid)
                                (entry Q3982_6.valid)))))
                (cond (Nat.ble i 34)
                    (cond (Nat.ble i 31)
                        (cond (Nat.ble i 30)
                            (entry Q3982_7.valid)
                            (entry Q3982_8.valid))
                        (cond (Nat.ble i 32)
                            (entry Q3982_9.valid)
                            (cond (Nat.ble i 33)
                                (entry Q3982_11.valid)
                                (entry Q3982_12.valid))))
                    (cond (Nat.ble i 36)
                        (cond (Nat.ble i 35)
                            (entry Q3984_9.valid)
                            (entry Q3985_9.valid))
                        (cond (Nat.ble i 37)
                            (entry Q3986_5.valid)
                            (cond (Nat.ble i 38)
                                (entry Q3986_6.valid)
                                (entry Q3986_7.valid)))))))
        (cond (Nat.ble i 59)
            (cond (Nat.ble i 49)
                (cond (Nat.ble i 44)
                    (cond (Nat.ble i 41)
                        (cond (Nat.ble i 40)
                            (entry Q3986_8.valid)
                            (entry Q3986_9.valid))
                        (cond (Nat.ble i 42)
                            (entry Q3986_10.valid)
                            (cond (Nat.ble i 43)
                                (entry Q3986_11.valid)
                                (entry Q3986_12.valid))))
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q3986_13.valid)
                            (entry Q3987_10.valid))
                        (cond (Nat.ble i 47)
                            (entry Q3989_9.valid)
                            (cond (Nat.ble i 48)
                                (entry Q3989_10.valid)
                                (entry Q3990_9.valid)))))
                (cond (Nat.ble i 54)
                    (cond (Nat.ble i 51)
                        (cond (Nat.ble i 50)
                            (entry Q3990_11.valid)
                            (entry Q3991_10.valid))
                        (cond (Nat.ble i 52)
                            (entry Q3994_5.valid)
                            (cond (Nat.ble i 53)
                                (entry Q3994_6.valid)
                                (entry Q3994_7.valid))))
                    (cond (Nat.ble i 56)
                        (cond (Nat.ble i 55)
                            (entry Q3994_10.valid)
                            (entry Q3994_11.valid))
                        (cond (Nat.ble i 57)
                            (entry Q3994_12.valid)
                            (cond (Nat.ble i 58)
                                (entry Q3994_13.valid)
                                (entry Q4026_2.valid))))))
            (cond (Nat.ble i 69)
                (cond (Nat.ble i 64)
                    (cond (Nat.ble i 61)
                        (cond (Nat.ble i 60)
                            (entry Q4026_3.valid)
                            (entry Q4026_4.valid))
                        (cond (Nat.ble i 62)
                            (entry Q4026_6.valid)
                            (cond (Nat.ble i 63)
                                (entry Q4026_7.valid)
                                (entry Q4026_8.valid))))
                    (cond (Nat.ble i 66)
                        (cond (Nat.ble i 65)
                            (entry Q4026_9.valid)
                            (entry Q4026_10.valid))
                        (cond (Nat.ble i 67)
                            (entry Q4026_11.valid)
                            (cond (Nat.ble i 68)
                                (entry Q4026_12.valid)
                                (entry Q4026_13.valid)))))
                (cond (Nat.ble i 74)
                    (cond (Nat.ble i 71)
                        (cond (Nat.ble i 70)
                            (entry Q4026_14.valid)
                            (entry Q4026_15.valid))
                        (cond (Nat.ble i 72)
                            (entry Q4150_9.valid)
                            (cond (Nat.ble i 73)
                                (entry Q4154_3.valid)
                                (entry Q4154_4.valid))))
                    (cond (Nat.ble i 76)
                        (cond (Nat.ble i 75)
                            (entry Q4154_14.valid)
                            (entry Q4282_3.valid))
                        (cond (Nat.ble i 77)
                            (entry Q4282_4.valid)
                            (cond (Nat.ble i 78)
                                (entry Q4410_3.valid)
                                (entry Q4410_4.valid))))))))

theorem valid : RowData.Span 3392 3456 := by
    apply RowData.certify (l := 3392) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R053

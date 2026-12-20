import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3902_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3926_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3932_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3934_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3940_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3942_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3944_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3948_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3948_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3950_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3950_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3950_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3950_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3950_11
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q3957_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3957_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3958_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4282_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4282_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R044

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
                            (entry Q3898_5.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q3898_6.valid)
                            (entry Q3898_12.valid))
                        (cond (Nat.ble i 6)
                            (entry Q3898_13.valid)
                            (cond (Nat.ble i 7)
                                (entry Q3898_14.valid)
                                (entry Q3898_15.valid)))))
                (cond (Nat.ble i 12)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q3902_9.valid)
                            (entry Q3926_7.valid))
                        (cond (Nat.ble i 11)
                            (entry Q3930_5.valid)
                            (entry Q3930_6.valid)))
                    (cond (Nat.ble i 14)
                        (cond (Nat.ble i 13)
                            (entry Q3930_7.valid)
                            (entry Q3930_8.valid))
                        (cond (Nat.ble i 15)
                            (entry Q3930_12.valid)
                            (cond (Nat.ble i 16)
                                (entry Q3930_13.valid)
                                (entry Q3932_9.valid))))))
            (cond (Nat.ble i 26)
                (cond (Nat.ble i 21)
                    (cond (Nat.ble i 19)
                        (cond (Nat.ble i 18)
                            (entry Q3934_7.valid)
                            (entry Q3938_12.valid))
                        (cond (Nat.ble i 20)
                            (entry Q3938_13.valid)
                            (entry Q3940_9.valid)))
                    (cond (Nat.ble i 23)
                        (cond (Nat.ble i 22)
                            (entry Q3942_9.valid)
                            (entry Q3944_9.valid))
                        (cond (Nat.ble i 24)
                            (entry Q3946_5.valid)
                            (cond (Nat.ble i 25)
                                (entry Q3946_6.valid)
                                (entry Q3946_7.valid)))))
                (cond (Nat.ble i 31)
                    (cond (Nat.ble i 28)
                        (cond (Nat.ble i 27)
                            (entry Q3946_9.valid)
                            (entry Q3946_10.valid))
                        (cond (Nat.ble i 29)
                            (entry Q3946_11.valid)
                            (cond (Nat.ble i 30)
                                (entry Q3946_12.valid)
                                (entry Q3946_13.valid))))
                    (cond (Nat.ble i 33)
                        (cond (Nat.ble i 32)
                            (entry Q3948_7.valid)
                            (entry Q3948_9.valid))
                        (cond (Nat.ble i 34)
                            (entry Q3950_6.valid)
                            (cond (Nat.ble i 35)
                                (entry Q3950_7.valid)
                                (entry Q3950_9.valid)))))))
        (cond (Nat.ble i 54)
            (cond (Nat.ble i 45)
                (cond (Nat.ble i 40)
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q3950_10.valid)
                            (entry Q3950_11.valid))
                        (cond (Nat.ble i 39)
                            (entry Q3951_8.valid)
                            (entry Q3951_9.valid)))
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q3951_10.valid)
                            (entry Q3953_8.valid))
                        (cond (Nat.ble i 43)
                            (entry Q3953_9.valid)
                            (cond (Nat.ble i 44)
                                (entry Q3953_10.valid)
                                (entry Q3954_5.valid)))))
                (cond (Nat.ble i 49)
                    (cond (Nat.ble i 47)
                        (cond (Nat.ble i 46)
                            (entry Q3954_6.valid)
                            (entry Q3954_7.valid))
                        (cond (Nat.ble i 48)
                            (entry Q3954_9.valid)
                            (entry Q3954_11.valid)))
                    (cond (Nat.ble i 51)
                        (cond (Nat.ble i 50)
                            (entry Q3954_12.valid)
                            (entry Q3954_13.valid))
                        (cond (Nat.ble i 52)
                            (entry Q3955_8.valid)
                            (cond (Nat.ble i 53)
                                (entry Q3955_10.valid)
                                (entry Q3957_8.valid))))))
            (cond (Nat.ble i 63)
                (cond (Nat.ble i 58)
                    (cond (Nat.ble i 56)
                        (cond (Nat.ble i 55)
                            (entry Q3957_10.valid)
                            (entry Q3958_11.valid))
                        (cond (Nat.ble i 57)
                            (entry Q3962_4.valid)
                            (entry Q3962_5.valid)))
                    (cond (Nat.ble i 60)
                        (cond (Nat.ble i 59)
                            (entry Q3962_6.valid)
                            (entry Q3962_11.valid))
                        (cond (Nat.ble i 61)
                            (entry Q3962_12.valid)
                            (cond (Nat.ble i 62)
                                (entry Q3962_13.valid)
                                (entry Q4026_2.valid)))))
                (cond (Nat.ble i 68)
                    (cond (Nat.ble i 65)
                        (cond (Nat.ble i 64)
                            (entry Q4026_3.valid)
                            (entry Q4026_4.valid))
                        (cond (Nat.ble i 66)
                            (entry Q4026_5.valid)
                            (cond (Nat.ble i 67)
                                (entry Q4026_13.valid)
                                (entry Q4026_14.valid))))
                    (cond (Nat.ble i 70)
                        (cond (Nat.ble i 69)
                            (entry Q4026_15.valid)
                            (entry Q4154_3.valid))
                        (cond (Nat.ble i 71)
                            (entry Q4154_4.valid)
                            (cond (Nat.ble i 72)
                                (entry Q4282_3.valid)
                                (entry Q4282_4.valid))))))))

theorem valid : RowData.Span 2816 2880 := by
    apply RowData.certify (l := 2816) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R044

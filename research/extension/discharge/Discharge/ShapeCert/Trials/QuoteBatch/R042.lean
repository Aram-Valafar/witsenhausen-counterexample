import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3918_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3934_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3934_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3934_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3934_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3936_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3940_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3940_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3942_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3942_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3942_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3942_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3944_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3948_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3950_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3950_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q4030_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4282_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4282_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R042

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 30)
        (cond (Nat.ble i 14)
            (cond (Nat.ble i 6)
                (cond (Nat.ble i 2)
                    (cond (Nat.ble i 0)
                        (entry Q3770_4.valid)
                        (cond (Nat.ble i 1)
                            (entry Q3770_14.valid)
                            (entry Q3898_2.valid)))
                    (cond (Nat.ble i 4)
                        (cond (Nat.ble i 3)
                            (entry Q3898_3.valid)
                            (entry Q3898_4.valid))
                        (cond (Nat.ble i 5)
                            (entry Q3898_5.valid)
                            (entry Q3898_6.valid))))
                (cond (Nat.ble i 10)
                    (cond (Nat.ble i 8)
                        (cond (Nat.ble i 7)
                            (entry Q3898_12.valid)
                            (entry Q3898_13.valid))
                        (cond (Nat.ble i 9)
                            (entry Q3898_14.valid)
                            (entry Q3898_15.valid)))
                    (cond (Nat.ble i 12)
                        (cond (Nat.ble i 11)
                            (entry Q3914_5.valid)
                            (entry Q3914_6.valid))
                        (cond (Nat.ble i 13)
                            (entry Q3918_7.valid)
                            (entry Q3922_5.valid)))))
            (cond (Nat.ble i 22)
                (cond (Nat.ble i 18)
                    (cond (Nat.ble i 16)
                        (cond (Nat.ble i 15)
                            (entry Q3922_7.valid)
                            (entry Q3930_12.valid))
                        (cond (Nat.ble i 17)
                            (entry Q3930_13.valid)
                            (entry Q3934_7.valid)))
                    (cond (Nat.ble i 20)
                        (cond (Nat.ble i 19)
                            (entry Q3934_9.valid)
                            (entry Q3934_11.valid))
                        (cond (Nat.ble i 21)
                            (entry Q3934_12.valid)
                            (entry Q3936_9.valid))))
                (cond (Nat.ble i 26)
                    (cond (Nat.ble i 24)
                        (cond (Nat.ble i 23)
                            (entry Q3938_5.valid)
                            (entry Q3938_6.valid))
                        (cond (Nat.ble i 25)
                            (entry Q3938_7.valid)
                            (entry Q3938_9.valid)))
                    (cond (Nat.ble i 28)
                        (cond (Nat.ble i 27)
                            (entry Q3938_11.valid)
                            (entry Q3938_12.valid))
                        (cond (Nat.ble i 29)
                            (entry Q3938_13.valid)
                            (entry Q3940_7.valid))))))
        (cond (Nat.ble i 46)
            (cond (Nat.ble i 38)
                (cond (Nat.ble i 34)
                    (cond (Nat.ble i 32)
                        (cond (Nat.ble i 31)
                            (entry Q3940_9.valid)
                            (entry Q3942_7.valid))
                        (cond (Nat.ble i 33)
                            (entry Q3942_9.valid)
                            (entry Q3942_11.valid)))
                    (cond (Nat.ble i 36)
                        (cond (Nat.ble i 35)
                            (entry Q3942_12.valid)
                            (entry Q3944_9.valid))
                        (cond (Nat.ble i 37)
                            (entry Q3946_5.valid)
                            (entry Q3946_6.valid))))
                (cond (Nat.ble i 42)
                    (cond (Nat.ble i 40)
                        (cond (Nat.ble i 39)
                            (entry Q3946_7.valid)
                            (entry Q3946_9.valid))
                        (cond (Nat.ble i 41)
                            (entry Q3946_10.valid)
                            (entry Q3946_11.valid)))
                    (cond (Nat.ble i 44)
                        (cond (Nat.ble i 43)
                            (entry Q3946_12.valid)
                            (entry Q3946_13.valid))
                        (cond (Nat.ble i 45)
                            (entry Q3948_9.valid)
                            (entry Q3950_9.valid)))))
            (cond (Nat.ble i 54)
                (cond (Nat.ble i 50)
                    (cond (Nat.ble i 48)
                        (cond (Nat.ble i 47)
                            (entry Q3950_10.valid)
                            (entry Q3962_4.valid))
                        (cond (Nat.ble i 49)
                            (entry Q3962_5.valid)
                            (entry Q3962_12.valid)))
                    (cond (Nat.ble i 52)
                        (cond (Nat.ble i 51)
                            (entry Q4026_2.valid)
                            (entry Q4026_3.valid))
                        (cond (Nat.ble i 53)
                            (entry Q4026_4.valid)
                            (entry Q4026_5.valid))))
                (cond (Nat.ble i 58)
                    (cond (Nat.ble i 56)
                        (cond (Nat.ble i 55)
                            (entry Q4026_13.valid)
                            (entry Q4026_14.valid))
                        (cond (Nat.ble i 57)
                            (entry Q4026_15.valid)
                            (entry Q4030_9.valid)))
                    (cond (Nat.ble i 60)
                        (cond (Nat.ble i 59)
                            (entry Q4154_3.valid)
                            (entry Q4154_4.valid))
                        (cond (Nat.ble i 61)
                            (entry Q4282_3.valid)
                            (entry Q4282_4.valid)))))))

theorem valid : RowData.Span 2688 2752 := by
    apply RowData.certify (l := 2688) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R042

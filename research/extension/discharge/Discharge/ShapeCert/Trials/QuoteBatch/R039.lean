import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3870_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3874_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3892_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3894_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3896_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3900_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3902_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3918_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3918_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3924_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3926_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3926_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3926_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3926_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3926_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3928_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3928_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3932_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3934_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3934_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3934_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3934_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3936_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3938_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3946_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4282_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4282_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R039

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 31)
        (cond (Nat.ble i 15)
            (cond (Nat.ble i 7)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q3770_3.valid)
                            (entry Q3770_4.valid))
                        (cond (Nat.ble i 2)
                            (entry Q3770_13.valid)
                            (entry Q3770_14.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q3770_15.valid)
                            (entry Q3870_12.valid))
                        (cond (Nat.ble i 6)
                            (entry Q3874_13.valid)
                            (entry Q3892_10.valid))))
                (cond (Nat.ble i 11)
                    (cond (Nat.ble i 9)
                        (cond (Nat.ble i 8)
                            (entry Q3894_9.valid)
                            (entry Q3896_10.valid))
                        (cond (Nat.ble i 10)
                            (entry Q3898_2.valid)
                            (entry Q3898_3.valid)))
                    (cond (Nat.ble i 13)
                        (cond (Nat.ble i 12)
                            (entry Q3898_4.valid)
                            (entry Q3898_5.valid))
                        (cond (Nat.ble i 14)
                            (entry Q3898_13.valid)
                            (entry Q3898_14.valid)))))
            (cond (Nat.ble i 23)
                (cond (Nat.ble i 19)
                    (cond (Nat.ble i 17)
                        (cond (Nat.ble i 16)
                            (entry Q3898_15.valid)
                            (entry Q3900_10.valid))
                        (cond (Nat.ble i 18)
                            (entry Q3902_9.valid)
                            (entry Q3914_13.valid)))
                    (cond (Nat.ble i 21)
                        (cond (Nat.ble i 20)
                            (entry Q3918_11.valid)
                            (entry Q3918_12.valid))
                        (cond (Nat.ble i 22)
                            (entry Q3922_5.valid)
                            (entry Q3922_6.valid))))
                (cond (Nat.ble i 27)
                    (cond (Nat.ble i 25)
                        (cond (Nat.ble i 24)
                            (entry Q3922_7.valid)
                            (entry Q3922_11.valid))
                        (cond (Nat.ble i 26)
                            (entry Q3922_12.valid)
                            (entry Q3922_13.valid)))
                    (cond (Nat.ble i 29)
                        (cond (Nat.ble i 28)
                            (entry Q3924_9.valid)
                            (entry Q3926_6.valid))
                        (cond (Nat.ble i 30)
                            (entry Q3926_7.valid)
                            (entry Q3926_9.valid))))))
        (cond (Nat.ble i 47)
            (cond (Nat.ble i 39)
                (cond (Nat.ble i 35)
                    (cond (Nat.ble i 33)
                        (cond (Nat.ble i 32)
                            (entry Q3926_11.valid)
                            (entry Q3926_12.valid))
                        (cond (Nat.ble i 34)
                            (entry Q3928_8.valid)
                            (entry Q3928_9.valid)))
                    (cond (Nat.ble i 37)
                        (cond (Nat.ble i 36)
                            (entry Q3930_5.valid)
                            (entry Q3930_6.valid))
                        (cond (Nat.ble i 38)
                            (entry Q3930_7.valid)
                            (entry Q3930_8.valid))))
                (cond (Nat.ble i 43)
                    (cond (Nat.ble i 41)
                        (cond (Nat.ble i 40)
                            (entry Q3930_9.valid)
                            (entry Q3930_11.valid))
                        (cond (Nat.ble i 42)
                            (entry Q3930_12.valid)
                            (entry Q3930_13.valid)))
                    (cond (Nat.ble i 45)
                        (cond (Nat.ble i 44)
                            (entry Q3932_9.valid)
                            (entry Q3934_7.valid))
                        (cond (Nat.ble i 46)
                            (entry Q3934_9.valid)
                            (entry Q3934_11.valid)))))
            (cond (Nat.ble i 55)
                (cond (Nat.ble i 51)
                    (cond (Nat.ble i 49)
                        (cond (Nat.ble i 48)
                            (entry Q3934_12.valid)
                            (entry Q3936_9.valid))
                        (cond (Nat.ble i 50)
                            (entry Q3938_7.valid)
                            (entry Q3938_9.valid)))
                    (cond (Nat.ble i 53)
                        (cond (Nat.ble i 52)
                            (entry Q3938_11.valid)
                            (entry Q3938_12.valid))
                        (cond (Nat.ble i 54)
                            (entry Q3938_13.valid)
                            (entry Q3946_12.valid))))
                (cond (Nat.ble i 59)
                    (cond (Nat.ble i 57)
                        (cond (Nat.ble i 56)
                            (entry Q4026_2.valid)
                            (entry Q4026_3.valid))
                        (cond (Nat.ble i 58)
                            (entry Q4026_4.valid)
                            (entry Q4026_14.valid)))
                    (cond (Nat.ble i 61)
                        (cond (Nat.ble i 60)
                            (entry Q4026_15.valid)
                            (entry Q4154_3.valid))
                        (cond (Nat.ble i 62)
                            (entry Q4154_4.valid)
                            (cond (Nat.ble i 63)
                                (entry Q4282_3.valid)
                                (entry Q4282_4.valid))))))))

theorem valid : RowData.Span 2496 2560 := by
    apply RowData.certify (l := 2496) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R039

import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3854_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3862_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3892_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3894_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3896_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3900_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3910_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3912_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3916_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3918_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3918_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3918_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3918_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3918_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3920_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3924_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3926_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3926_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3926_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3928_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R037

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 28)
        (cond (Nat.ble i 13)
            (cond (Nat.ble i 6)
                (cond (Nat.ble i 2)
                    (cond (Nat.ble i 0)
                        (entry Q3770_3.valid)
                        (cond (Nat.ble i 1)
                            (entry Q3770_4.valid)
                            (entry Q3770_5.valid)))
                    (cond (Nat.ble i 4)
                        (cond (Nat.ble i 3)
                            (entry Q3770_13.valid)
                            (entry Q3770_14.valid))
                        (cond (Nat.ble i 5)
                            (entry Q3770_15.valid)
                            (entry Q3854_12.valid))))
                (cond (Nat.ble i 9)
                    (cond (Nat.ble i 7)
                        (entry Q3858_13.valid)
                        (cond (Nat.ble i 8)
                            (entry Q3862_12.valid)
                            (entry Q3892_9.valid)))
                    (cond (Nat.ble i 11)
                        (cond (Nat.ble i 10)
                            (entry Q3894_9.valid)
                            (entry Q3896_9.valid))
                        (cond (Nat.ble i 12)
                            (entry Q3898_2.valid)
                            (entry Q3898_3.valid)))))
            (cond (Nat.ble i 20)
                (cond (Nat.ble i 16)
                    (cond (Nat.ble i 14)
                        (entry Q3898_4.valid)
                        (cond (Nat.ble i 15)
                            (entry Q3898_5.valid)
                            (entry Q3898_12.valid)))
                    (cond (Nat.ble i 18)
                        (cond (Nat.ble i 17)
                            (entry Q3898_13.valid)
                            (entry Q3898_14.valid))
                        (cond (Nat.ble i 19)
                            (entry Q3898_15.valid)
                            (entry Q3900_10.valid))))
                (cond (Nat.ble i 24)
                    (cond (Nat.ble i 22)
                        (cond (Nat.ble i 21)
                            (entry Q3910_9.valid)
                            (entry Q3912_9.valid))
                        (cond (Nat.ble i 23)
                            (entry Q3914_5.valid)
                            (entry Q3914_6.valid)))
                    (cond (Nat.ble i 26)
                        (cond (Nat.ble i 25)
                            (entry Q3914_7.valid)
                            (entry Q3914_9.valid))
                        (cond (Nat.ble i 27)
                            (entry Q3914_11.valid)
                            (entry Q3914_12.valid))))))
        (cond (Nat.ble i 42)
            (cond (Nat.ble i 35)
                (cond (Nat.ble i 31)
                    (cond (Nat.ble i 29)
                        (entry Q3914_13.valid)
                        (cond (Nat.ble i 30)
                            (entry Q3916_9.valid)
                            (entry Q3918_6.valid)))
                    (cond (Nat.ble i 33)
                        (cond (Nat.ble i 32)
                            (entry Q3918_7.valid)
                            (entry Q3918_9.valid))
                        (cond (Nat.ble i 34)
                            (entry Q3918_11.valid)
                            (entry Q3918_12.valid))))
                (cond (Nat.ble i 38)
                    (cond (Nat.ble i 36)
                        (entry Q3920_9.valid)
                        (cond (Nat.ble i 37)
                            (entry Q3922_5.valid)
                            (entry Q3922_6.valid)))
                    (cond (Nat.ble i 40)
                        (cond (Nat.ble i 39)
                            (entry Q3922_7.valid)
                            (entry Q3922_9.valid))
                        (cond (Nat.ble i 41)
                            (entry Q3922_11.valid)
                            (entry Q3922_12.valid)))))
            (cond (Nat.ble i 49)
                (cond (Nat.ble i 45)
                    (cond (Nat.ble i 43)
                        (entry Q3922_13.valid)
                        (cond (Nat.ble i 44)
                            (entry Q3924_9.valid)
                            (entry Q3926_7.valid)))
                    (cond (Nat.ble i 47)
                        (cond (Nat.ble i 46)
                            (entry Q3926_9.valid)
                            (entry Q3926_11.valid))
                        (cond (Nat.ble i 48)
                            (entry Q3928_9.valid)
                            (entry Q3930_11.valid))))
                (cond (Nat.ble i 53)
                    (cond (Nat.ble i 51)
                        (cond (Nat.ble i 50)
                            (entry Q3930_12.valid)
                            (entry Q3930_13.valid))
                        (cond (Nat.ble i 52)
                            (entry Q4026_2.valid)
                            (entry Q4026_3.valid)))
                    (cond (Nat.ble i 55)
                        (cond (Nat.ble i 54)
                            (entry Q4026_4.valid)
                            (entry Q4026_14.valid))
                        (cond (Nat.ble i 56)
                            (entry Q4154_3.valid)
                            (entry Q4154_4.valid)))))))

theorem valid : RowData.Span 2368 2432 := by
    apply RowData.certify (l := 2368) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R037

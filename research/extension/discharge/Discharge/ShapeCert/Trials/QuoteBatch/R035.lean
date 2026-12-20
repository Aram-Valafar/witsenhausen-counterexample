import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3842_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3844_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3848_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3902_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3902_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3904_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3906_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3906_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3906_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3906_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3906_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3906_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3906_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3908_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3910_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3910_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3910_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3910_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3910_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3912_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3916_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3918_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3918_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3918_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3918_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3920_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3922_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3930_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3962_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R035

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 29)
        (cond (Nat.ble i 14)
            (cond (Nat.ble i 6)
                (cond (Nat.ble i 2)
                    (cond (Nat.ble i 0)
                        (entry Q3770_3.valid)
                        (cond (Nat.ble i 1)
                            (entry Q3770_4.valid)
                            (entry Q3770_5.valid)))
                    (cond (Nat.ble i 4)
                        (cond (Nat.ble i 3)
                            (entry Q3770_14.valid)
                            (entry Q3770_15.valid))
                        (cond (Nat.ble i 5)
                            (entry Q3842_13.valid)
                            (entry Q3844_9.valid))))
                (cond (Nat.ble i 10)
                    (cond (Nat.ble i 8)
                        (cond (Nat.ble i 7)
                            (entry Q3846_9.valid)
                            (entry Q3846_11.valid))
                        (cond (Nat.ble i 9)
                            (entry Q3848_9.valid)
                            (entry Q3850_13.valid)))
                    (cond (Nat.ble i 12)
                        (cond (Nat.ble i 11)
                            (entry Q3898_2.valid)
                            (entry Q3898_3.valid))
                        (cond (Nat.ble i 13)
                            (entry Q3898_4.valid)
                            (entry Q3898_5.valid)))))
            (cond (Nat.ble i 21)
                (cond (Nat.ble i 17)
                    (cond (Nat.ble i 15)
                        (entry Q3898_12.valid)
                        (cond (Nat.ble i 16)
                            (entry Q3898_13.valid)
                            (entry Q3898_14.valid)))
                    (cond (Nat.ble i 19)
                        (cond (Nat.ble i 18)
                            (entry Q3898_15.valid)
                            (entry Q3902_11.valid))
                        (cond (Nat.ble i 20)
                            (entry Q3902_12.valid)
                            (entry Q3904_10.valid))))
                (cond (Nat.ble i 25)
                    (cond (Nat.ble i 23)
                        (cond (Nat.ble i 22)
                            (entry Q3906_5.valid)
                            (entry Q3906_6.valid))
                        (cond (Nat.ble i 24)
                            (entry Q3906_7.valid)
                            (entry Q3906_9.valid)))
                    (cond (Nat.ble i 27)
                        (cond (Nat.ble i 26)
                            (entry Q3906_11.valid)
                            (entry Q3906_12.valid))
                        (cond (Nat.ble i 28)
                            (entry Q3906_13.valid)
                            (entry Q3908_9.valid))))))
        (cond (Nat.ble i 44)
            (cond (Nat.ble i 36)
                (cond (Nat.ble i 32)
                    (cond (Nat.ble i 30)
                        (entry Q3910_6.valid)
                        (cond (Nat.ble i 31)
                            (entry Q3910_7.valid)
                            (entry Q3910_9.valid)))
                    (cond (Nat.ble i 34)
                        (cond (Nat.ble i 33)
                            (entry Q3910_11.valid)
                            (entry Q3910_12.valid))
                        (cond (Nat.ble i 35)
                            (entry Q3912_9.valid)
                            (entry Q3914_5.valid))))
                (cond (Nat.ble i 40)
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q3914_6.valid)
                            (entry Q3914_7.valid))
                        (cond (Nat.ble i 39)
                            (entry Q3914_9.valid)
                            (entry Q3914_11.valid)))
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q3914_12.valid)
                            (entry Q3914_13.valid))
                        (cond (Nat.ble i 43)
                            (entry Q3916_9.valid)
                            (entry Q3918_7.valid)))))
            (cond (Nat.ble i 52)
                (cond (Nat.ble i 48)
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q3918_9.valid)
                            (entry Q3918_11.valid))
                        (cond (Nat.ble i 47)
                            (entry Q3918_12.valid)
                            (entry Q3920_9.valid)))
                    (cond (Nat.ble i 50)
                        (cond (Nat.ble i 49)
                            (entry Q3922_7.valid)
                            (entry Q3922_11.valid))
                        (cond (Nat.ble i 51)
                            (entry Q3922_12.valid)
                            (entry Q3922_13.valid))))
                (cond (Nat.ble i 56)
                    (cond (Nat.ble i 54)
                        (cond (Nat.ble i 53)
                            (entry Q3930_12.valid)
                            (entry Q3962_12.valid))
                        (cond (Nat.ble i 55)
                            (entry Q4026_2.valid)
                            (entry Q4026_3.valid)))
                    (cond (Nat.ble i 58)
                        (cond (Nat.ble i 57)
                            (entry Q4026_4.valid)
                            (entry Q4026_14.valid))
                        (cond (Nat.ble i 59)
                            (entry Q4154_3.valid)
                            (entry Q4154_4.valid)))))))

theorem valid : RowData.Span 2240 2304 := by
    apply RowData.certify (l := 2240) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R035

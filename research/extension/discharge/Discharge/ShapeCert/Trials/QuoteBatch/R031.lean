import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3818_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3822_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3826_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3882_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3886_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3886_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3886_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3888_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3890_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3890_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3890_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3890_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3890_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3890_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3890_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3892_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3892_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3894_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3894_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3894_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3894_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3894_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3896_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3896_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3900_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3900_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3902_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3902_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3902_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3902_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3904_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3906_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3906_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3906_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3906_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3914_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4154_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R031

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 30)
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
                            (entry Q3770_13.valid)
                            (entry Q3770_14.valid))
                        (cond (Nat.ble i 5)
                            (entry Q3770_15.valid)
                            (entry Q3818_12.valid))))
                (cond (Nat.ble i 10)
                    (cond (Nat.ble i 8)
                        (cond (Nat.ble i 7)
                            (entry Q3818_13.valid)
                            (entry Q3822_9.valid))
                        (cond (Nat.ble i 9)
                            (entry Q3826_9.valid)
                            (entry Q3866_7.valid)))
                    (cond (Nat.ble i 12)
                        (cond (Nat.ble i 11)
                            (entry Q3882_13.valid)
                            (entry Q3886_11.valid))
                        (cond (Nat.ble i 13)
                            (entry Q3886_12.valid)
                            (entry Q3886_13.valid)))))
            (cond (Nat.ble i 22)
                (cond (Nat.ble i 18)
                    (cond (Nat.ble i 16)
                        (cond (Nat.ble i 15)
                            (entry Q3888_10.valid)
                            (entry Q3890_5.valid))
                        (cond (Nat.ble i 17)
                            (entry Q3890_6.valid)
                            (entry Q3890_7.valid)))
                    (cond (Nat.ble i 20)
                        (cond (Nat.ble i 19)
                            (entry Q3890_9.valid)
                            (entry Q3890_11.valid))
                        (cond (Nat.ble i 21)
                            (entry Q3890_12.valid)
                            (entry Q3890_13.valid))))
                (cond (Nat.ble i 26)
                    (cond (Nat.ble i 24)
                        (cond (Nat.ble i 23)
                            (entry Q3892_9.valid)
                            (entry Q3892_10.valid))
                        (cond (Nat.ble i 25)
                            (entry Q3894_6.valid)
                            (entry Q3894_7.valid)))
                    (cond (Nat.ble i 28)
                        (cond (Nat.ble i 27)
                            (entry Q3894_9.valid)
                            (entry Q3894_11.valid))
                        (cond (Nat.ble i 29)
                            (entry Q3894_12.valid)
                            (entry Q3896_9.valid))))))
        (cond (Nat.ble i 46)
            (cond (Nat.ble i 38)
                (cond (Nat.ble i 34)
                    (cond (Nat.ble i 32)
                        (cond (Nat.ble i 31)
                            (entry Q3896_10.valid)
                            (entry Q3898_2.valid))
                        (cond (Nat.ble i 33)
                            (entry Q3898_3.valid)
                            (entry Q3898_4.valid)))
                    (cond (Nat.ble i 36)
                        (cond (Nat.ble i 35)
                            (entry Q3898_5.valid)
                            (entry Q3898_6.valid))
                        (cond (Nat.ble i 37)
                            (entry Q3898_7.valid)
                            (entry Q3898_8.valid))))
                (cond (Nat.ble i 42)
                    (cond (Nat.ble i 40)
                        (cond (Nat.ble i 39)
                            (entry Q3898_9.valid)
                            (entry Q3898_11.valid))
                        (cond (Nat.ble i 41)
                            (entry Q3898_12.valid)
                            (entry Q3898_13.valid)))
                    (cond (Nat.ble i 44)
                        (cond (Nat.ble i 43)
                            (entry Q3898_14.valid)
                            (entry Q3898_15.valid))
                        (cond (Nat.ble i 45)
                            (entry Q3900_9.valid)
                            (entry Q3900_10.valid)))))
            (cond (Nat.ble i 54)
                (cond (Nat.ble i 50)
                    (cond (Nat.ble i 48)
                        (cond (Nat.ble i 47)
                            (entry Q3902_7.valid)
                            (entry Q3902_9.valid))
                        (cond (Nat.ble i 49)
                            (entry Q3902_11.valid)
                            (entry Q3902_12.valid)))
                    (cond (Nat.ble i 52)
                        (cond (Nat.ble i 51)
                            (entry Q3904_10.valid)
                            (entry Q3906_9.valid))
                        (cond (Nat.ble i 53)
                            (entry Q3906_11.valid)
                            (entry Q3906_12.valid))))
                (cond (Nat.ble i 58)
                    (cond (Nat.ble i 56)
                        (cond (Nat.ble i 55)
                            (entry Q3906_13.valid)
                            (entry Q3914_12.valid))
                        (cond (Nat.ble i 57)
                            (entry Q4026_2.valid)
                            (entry Q4026_3.valid)))
                    (cond (Nat.ble i 60)
                        (cond (Nat.ble i 59)
                            (entry Q4026_4.valid)
                            (entry Q4026_14.valid))
                        (cond (Nat.ble i 61)
                            (entry Q4154_3.valid)
                            (entry Q4154_4.valid)))))))

theorem valid : RowData.Span 1984 2048 := by
    apply RowData.certify (l := 1984) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R031

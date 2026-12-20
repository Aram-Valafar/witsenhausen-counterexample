import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3782_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3790_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3794_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3798_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3868_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3870_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3870_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3870_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3870_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3872_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3874_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3874_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3874_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3874_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3874_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3874_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3876_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3878_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3878_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3878_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3880_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3882_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3882_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3882_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3882_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3882_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3882_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3882_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3884_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3886_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R026

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 24)
        (cond (Nat.ble i 11)
            (cond (Nat.ble i 5)
                (cond (Nat.ble i 2)
                    (cond (Nat.ble i 0)
                        (entry Q3770_3.valid)
                        (cond (Nat.ble i 1)
                            (entry Q3770_4.valid)
                            (entry Q3770_14.valid)))
                    (cond (Nat.ble i 3)
                        (entry Q3770_15.valid)
                        (cond (Nat.ble i 4)
                            (entry Q3782_7.valid)
                            (entry Q3790_9.valid))))
                (cond (Nat.ble i 8)
                    (cond (Nat.ble i 6)
                        (entry Q3794_9.valid)
                        (cond (Nat.ble i 7)
                            (entry Q3798_9.valid)
                            (entry Q3834_12.valid)))
                    (cond (Nat.ble i 9)
                        (entry Q3834_13.valid)
                        (cond (Nat.ble i 10)
                            (entry Q3866_7.valid)
                            (entry Q3866_9.valid)))))
            (cond (Nat.ble i 17)
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 12)
                        (entry Q3866_12.valid)
                        (cond (Nat.ble i 13)
                            (entry Q3866_13.valid)
                            (entry Q3868_9.valid)))
                    (cond (Nat.ble i 15)
                        (entry Q3870_7.valid)
                        (cond (Nat.ble i 16)
                            (entry Q3870_9.valid)
                            (entry Q3870_11.valid))))
                (cond (Nat.ble i 20)
                    (cond (Nat.ble i 18)
                        (entry Q3870_12.valid)
                        (cond (Nat.ble i 19)
                            (entry Q3872_9.valid)
                            (entry Q3874_5.valid)))
                    (cond (Nat.ble i 22)
                        (cond (Nat.ble i 21)
                            (entry Q3874_6.valid)
                            (entry Q3874_7.valid))
                        (cond (Nat.ble i 23)
                            (entry Q3874_11.valid)
                            (entry Q3874_12.valid))))))
        (cond (Nat.ble i 37)
            (cond (Nat.ble i 30)
                (cond (Nat.ble i 27)
                    (cond (Nat.ble i 25)
                        (entry Q3874_13.valid)
                        (cond (Nat.ble i 26)
                            (entry Q3876_9.valid)
                            (entry Q3878_7.valid)))
                    (cond (Nat.ble i 28)
                        (entry Q3878_9.valid)
                        (cond (Nat.ble i 29)
                            (entry Q3878_11.valid)
                            (entry Q3880_9.valid))))
                (cond (Nat.ble i 33)
                    (cond (Nat.ble i 31)
                        (entry Q3882_5.valid)
                        (cond (Nat.ble i 32)
                            (entry Q3882_6.valid)
                            (entry Q3882_7.valid)))
                    (cond (Nat.ble i 35)
                        (cond (Nat.ble i 34)
                            (entry Q3882_9.valid)
                            (entry Q3882_11.valid))
                        (cond (Nat.ble i 36)
                            (entry Q3882_12.valid)
                            (entry Q3882_13.valid)))))
            (cond (Nat.ble i 43)
                (cond (Nat.ble i 40)
                    (cond (Nat.ble i 38)
                        (entry Q3884_9.valid)
                        (cond (Nat.ble i 39)
                            (entry Q3886_9.valid)
                            (entry Q3898_2.valid)))
                    (cond (Nat.ble i 41)
                        (entry Q3898_3.valid)
                        (cond (Nat.ble i 42)
                            (entry Q3898_4.valid)
                            (entry Q3898_12.valid))))
                (cond (Nat.ble i 46)
                    (cond (Nat.ble i 44)
                        (entry Q3898_13.valid)
                        (cond (Nat.ble i 45)
                            (entry Q3898_14.valid)
                            (entry Q3898_15.valid)))
                    (cond (Nat.ble i 48)
                        (cond (Nat.ble i 47)
                            (entry Q4026_2.valid)
                            (entry Q4026_3.valid))
                        (cond (Nat.ble i 49)
                            (entry Q4026_4.valid)
                            (entry Q4026_14.valid)))))))

theorem valid : RowData.Span 1664 1728 := by
    apply RowData.certify (l := 1664) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R026

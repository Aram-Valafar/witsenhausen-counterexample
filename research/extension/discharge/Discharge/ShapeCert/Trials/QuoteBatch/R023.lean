import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3774_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3778_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3854_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3854_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3856_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3858_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3860_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3862_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3862_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3862_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3862_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3862_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3864_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3868_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3870_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3870_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3870_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3870_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3872_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3874_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3874_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3874_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3874_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3882_11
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

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R023

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 26)
        (cond (Nat.ble i 12)
            (cond (Nat.ble i 5)
                (cond (Nat.ble i 2)
                    (cond (Nat.ble i 0)
                        (entry Q3770_3.valid)
                        (cond (Nat.ble i 1)
                            (entry Q3770_4.valid)
                            (entry Q3770_5.valid)))
                    (cond (Nat.ble i 3)
                        (entry Q3770_14.valid)
                        (cond (Nat.ble i 4)
                            (entry Q3770_15.valid)
                            (entry Q3774_9.valid))))
                (cond (Nat.ble i 8)
                    (cond (Nat.ble i 6)
                        (entry Q3778_9.valid)
                        (cond (Nat.ble i 7)
                            (entry Q3834_6.valid)
                            (entry Q3834_13.valid)))
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q3854_11.valid)
                            (entry Q3854_12.valid))
                        (cond (Nat.ble i 11)
                            (entry Q3856_9.valid)
                            (entry Q3858_5.valid)))))
            (cond (Nat.ble i 19)
                (cond (Nat.ble i 15)
                    (cond (Nat.ble i 13)
                        (entry Q3858_6.valid)
                        (cond (Nat.ble i 14)
                            (entry Q3858_7.valid)
                            (entry Q3858_11.valid)))
                    (cond (Nat.ble i 17)
                        (cond (Nat.ble i 16)
                            (entry Q3858_12.valid)
                            (entry Q3858_13.valid))
                        (cond (Nat.ble i 18)
                            (entry Q3860_9.valid)
                            (entry Q3862_6.valid))))
                (cond (Nat.ble i 22)
                    (cond (Nat.ble i 20)
                        (entry Q3862_7.valid)
                        (cond (Nat.ble i 21)
                            (entry Q3862_9.valid)
                            (entry Q3862_11.valid)))
                    (cond (Nat.ble i 24)
                        (cond (Nat.ble i 23)
                            (entry Q3862_12.valid)
                            (entry Q3864_9.valid))
                        (cond (Nat.ble i 25)
                            (entry Q3866_5.valid)
                            (entry Q3866_6.valid))))))
        (cond (Nat.ble i 39)
            (cond (Nat.ble i 32)
                (cond (Nat.ble i 29)
                    (cond (Nat.ble i 27)
                        (entry Q3866_7.valid)
                        (cond (Nat.ble i 28)
                            (entry Q3866_9.valid)
                            (entry Q3866_11.valid)))
                    (cond (Nat.ble i 30)
                        (entry Q3866_12.valid)
                        (cond (Nat.ble i 31)
                            (entry Q3866_13.valid)
                            (entry Q3868_9.valid))))
                (cond (Nat.ble i 35)
                    (cond (Nat.ble i 33)
                        (entry Q3870_7.valid)
                        (cond (Nat.ble i 34)
                            (entry Q3870_9.valid)
                            (entry Q3870_11.valid)))
                    (cond (Nat.ble i 37)
                        (cond (Nat.ble i 36)
                            (entry Q3870_12.valid)
                            (entry Q3872_9.valid))
                        (cond (Nat.ble i 38)
                            (entry Q3874_7.valid)
                            (entry Q3874_11.valid)))))
            (cond (Nat.ble i 46)
                (cond (Nat.ble i 42)
                    (cond (Nat.ble i 40)
                        (entry Q3874_12.valid)
                        (cond (Nat.ble i 41)
                            (entry Q3874_13.valid)
                            (entry Q3882_11.valid)))
                    (cond (Nat.ble i 44)
                        (cond (Nat.ble i 43)
                            (entry Q3898_2.valid)
                            (entry Q3898_3.valid))
                        (cond (Nat.ble i 45)
                            (entry Q3898_4.valid)
                            (entry Q3898_12.valid))))
                (cond (Nat.ble i 49)
                    (cond (Nat.ble i 47)
                        (entry Q3898_13.valid)
                        (cond (Nat.ble i 48)
                            (entry Q3898_14.valid)
                            (entry Q3898_15.valid)))
                    (cond (Nat.ble i 51)
                        (cond (Nat.ble i 50)
                            (entry Q4026_2.valid)
                            (entry Q4026_3.valid))
                        (cond (Nat.ble i 52)
                            (entry Q4026_4.valid)
                            (entry Q4026_14.valid)))))))

theorem valid : RowData.Span 1472 1536 := by
    apply RowData.certify (l := 1472) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R023

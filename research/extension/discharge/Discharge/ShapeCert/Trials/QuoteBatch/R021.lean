import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3770_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3774_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3778_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3782_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3794_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3802_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3834_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q3846_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3848_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3850_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3852_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3854_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3854_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3854_9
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q3862_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3862_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3862_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3862_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q3866_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3896_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q3898_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q3900_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q3902_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q3904_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4026_14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R021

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
                            (entry Q3770_14.valid)))
                    (cond (Nat.ble i 4)
                        (cond (Nat.ble i 3)
                            (entry Q3770_15.valid)
                            (entry Q3774_9.valid))
                        (cond (Nat.ble i 5)
                            (entry Q3778_9.valid)
                            (entry Q3782_9.valid))))
                (cond (Nat.ble i 9)
                    (cond (Nat.ble i 7)
                        (entry Q3794_9.valid)
                        (cond (Nat.ble i 8)
                            (entry Q3802_5.valid)
                            (entry Q3834_6.valid)))
                    (cond (Nat.ble i 11)
                        (cond (Nat.ble i 10)
                            (entry Q3834_13.valid)
                            (entry Q3846_8.valid))
                        (cond (Nat.ble i 12)
                            (entry Q3846_9.valid)
                            (entry Q3848_9.valid)))))
            (cond (Nat.ble i 20)
                (cond (Nat.ble i 16)
                    (cond (Nat.ble i 14)
                        (entry Q3850_5.valid)
                        (cond (Nat.ble i 15)
                            (entry Q3850_6.valid)
                            (entry Q3850_7.valid)))
                    (cond (Nat.ble i 18)
                        (cond (Nat.ble i 17)
                            (entry Q3850_9.valid)
                            (entry Q3850_11.valid))
                        (cond (Nat.ble i 19)
                            (entry Q3850_12.valid)
                            (entry Q3850_13.valid))))
                (cond (Nat.ble i 24)
                    (cond (Nat.ble i 22)
                        (cond (Nat.ble i 21)
                            (entry Q3852_9.valid)
                            (entry Q3854_6.valid))
                        (cond (Nat.ble i 23)
                            (entry Q3854_7.valid)
                            (entry Q3854_9.valid)))
                    (cond (Nat.ble i 26)
                        (cond (Nat.ble i 25)
                            (entry Q3854_11.valid)
                            (entry Q3854_12.valid))
                        (cond (Nat.ble i 27)
                            (entry Q3856_9.valid)
                            (entry Q3858_5.valid))))))
        (cond (Nat.ble i 43)
            (cond (Nat.ble i 35)
                (cond (Nat.ble i 31)
                    (cond (Nat.ble i 29)
                        (entry Q3858_6.valid)
                        (cond (Nat.ble i 30)
                            (entry Q3858_7.valid)
                            (entry Q3858_11.valid)))
                    (cond (Nat.ble i 33)
                        (cond (Nat.ble i 32)
                            (entry Q3858_12.valid)
                            (entry Q3858_13.valid))
                        (cond (Nat.ble i 34)
                            (entry Q3860_9.valid)
                            (entry Q3862_7.valid))))
                (cond (Nat.ble i 39)
                    (cond (Nat.ble i 37)
                        (cond (Nat.ble i 36)
                            (entry Q3862_9.valid)
                            (entry Q3862_11.valid))
                        (cond (Nat.ble i 38)
                            (entry Q3862_12.valid)
                            (entry Q3866_5.valid)))
                    (cond (Nat.ble i 41)
                        (cond (Nat.ble i 40)
                            (entry Q3866_6.valid)
                            (entry Q3866_7.valid))
                        (cond (Nat.ble i 42)
                            (entry Q3866_9.valid)
                            (entry Q3866_11.valid)))))
            (cond (Nat.ble i 50)
                (cond (Nat.ble i 46)
                    (cond (Nat.ble i 44)
                        (entry Q3866_12.valid)
                        (cond (Nat.ble i 45)
                            (entry Q3866_13.valid)
                            (entry Q3896_10.valid)))
                    (cond (Nat.ble i 48)
                        (cond (Nat.ble i 47)
                            (entry Q3898_2.valid)
                            (entry Q3898_3.valid))
                        (cond (Nat.ble i 49)
                            (entry Q3898_4.valid)
                            (entry Q3898_13.valid))))
                (cond (Nat.ble i 54)
                    (cond (Nat.ble i 52)
                        (cond (Nat.ble i 51)
                            (entry Q3898_14.valid)
                            (entry Q3898_15.valid))
                        (cond (Nat.ble i 53)
                            (entry Q3900_10.valid)
                            (entry Q3902_9.valid)))
                    (cond (Nat.ble i 56)
                        (cond (Nat.ble i 55)
                            (entry Q3904_10.valid)
                            (entry Q4026_3.valid))
                        (cond (Nat.ble i 57)
                            (entry Q4026_4.valid)
                            (entry Q4026_14.valid)))))))

theorem valid : RowData.Span 1344 1408 := by
    apply RowData.certify (l := 1344) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R021

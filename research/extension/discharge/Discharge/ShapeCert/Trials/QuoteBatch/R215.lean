import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q4794_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4794_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5378_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5378_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5379_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5379_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5381_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5382_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5382_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5382_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5383_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5384_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5386_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5386_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5386_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5386_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5386_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5386_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5386_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5388_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5388_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5390_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5390_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5390_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5390_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5390_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5392_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5392_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5396_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5398_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5398_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5398_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5400_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5406_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5406_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5432_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5438_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5442_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5538_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R215

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 38)
        (cond (Nat.ble i 18)
            (cond (Nat.ble i 8)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q4794_3.valid)
                            (entry Q4794_4.valid))
                        (cond (Nat.ble i 2)
                            (entry Q4922_3.valid)
                            (entry Q5050_2.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q5050_3.valid)
                            (entry Q5178_2.valid))
                        (cond (Nat.ble i 6)
                            (entry Q5178_3.valid)
                            (cond (Nat.ble i 7)
                                (entry Q5306_2.valid)
                                (entry Q5306_13.valid)))))
                (cond (Nat.ble i 13)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q5306_14.valid)
                            (entry Q5370_5.valid))
                        (cond (Nat.ble i 11)
                            (entry Q5370_6.valid)
                            (cond (Nat.ble i 12)
                                (entry Q5370_12.valid)
                                (entry Q5370_13.valid))))
                    (cond (Nat.ble i 15)
                        (cond (Nat.ble i 14)
                            (entry Q5378_5.valid)
                            (entry Q5378_6.valid))
                        (cond (Nat.ble i 16)
                            (entry Q5379_7.valid)
                            (cond (Nat.ble i 17)
                                (entry Q5379_10.valid)
                                (entry Q5381_7.valid))))))
            (cond (Nat.ble i 28)
                (cond (Nat.ble i 23)
                    (cond (Nat.ble i 20)
                        (cond (Nat.ble i 19)
                            (entry Q5382_6.valid)
                            (entry Q5382_9.valid))
                        (cond (Nat.ble i 21)
                            (entry Q5382_12.valid)
                            (cond (Nat.ble i 22)
                                (entry Q5383_10.valid)
                                (entry Q5384_9.valid))))
                    (cond (Nat.ble i 25)
                        (cond (Nat.ble i 24)
                            (entry Q5386_5.valid)
                            (entry Q5386_6.valid))
                        (cond (Nat.ble i 26)
                            (entry Q5386_7.valid)
                            (cond (Nat.ble i 27)
                                (entry Q5386_9.valid)
                                (entry Q5386_11.valid)))))
                (cond (Nat.ble i 33)
                    (cond (Nat.ble i 30)
                        (cond (Nat.ble i 29)
                            (entry Q5386_12.valid)
                            (entry Q5386_13.valid))
                        (cond (Nat.ble i 31)
                            (entry Q5388_7.valid)
                            (cond (Nat.ble i 32)
                                (entry Q5388_9.valid)
                                (entry Q5390_7.valid))))
                    (cond (Nat.ble i 35)
                        (cond (Nat.ble i 34)
                            (entry Q5390_9.valid)
                            (entry Q5390_11.valid))
                        (cond (Nat.ble i 36)
                            (entry Q5390_12.valid)
                            (cond (Nat.ble i 37)
                                (entry Q5390_13.valid)
                                (entry Q5392_7.valid)))))))
        (cond (Nat.ble i 58)
            (cond (Nat.ble i 48)
                (cond (Nat.ble i 43)
                    (cond (Nat.ble i 40)
                        (cond (Nat.ble i 39)
                            (entry Q5392_9.valid)
                            (entry Q5394_5.valid))
                        (cond (Nat.ble i 41)
                            (entry Q5394_6.valid)
                            (cond (Nat.ble i 42)
                                (entry Q5394_7.valid)
                                (entry Q5394_9.valid))))
                    (cond (Nat.ble i 45)
                        (cond (Nat.ble i 44)
                            (entry Q5394_11.valid)
                            (entry Q5394_12.valid))
                        (cond (Nat.ble i 46)
                            (entry Q5394_13.valid)
                            (cond (Nat.ble i 47)
                                (entry Q5396_9.valid)
                                (entry Q5398_7.valid)))))
                (cond (Nat.ble i 53)
                    (cond (Nat.ble i 50)
                        (cond (Nat.ble i 49)
                            (entry Q5398_9.valid)
                            (entry Q5398_11.valid))
                        (cond (Nat.ble i 51)
                            (entry Q5400_10.valid)
                            (cond (Nat.ble i 52)
                                (entry Q5402_6.valid)
                                (entry Q5402_7.valid))))
                    (cond (Nat.ble i 55)
                        (cond (Nat.ble i 54)
                            (entry Q5402_11.valid)
                            (entry Q5402_12.valid))
                        (cond (Nat.ble i 56)
                            (entry Q5402_13.valid)
                            (cond (Nat.ble i 57)
                                (entry Q5406_9.valid)
                                (entry Q5406_11.valid))))))
            (cond (Nat.ble i 68)
                (cond (Nat.ble i 63)
                    (cond (Nat.ble i 60)
                        (cond (Nat.ble i 59)
                            (entry Q5432_9.valid)
                            (entry Q5434_2.valid))
                        (cond (Nat.ble i 61)
                            (entry Q5434_3.valid)
                            (cond (Nat.ble i 62)
                                (entry Q5434_4.valid)
                                (entry Q5434_5.valid))))
                    (cond (Nat.ble i 65)
                        (cond (Nat.ble i 64)
                            (entry Q5434_6.valid)
                            (entry Q5434_7.valid))
                        (cond (Nat.ble i 66)
                            (entry Q5434_10.valid)
                            (cond (Nat.ble i 67)
                                (entry Q5434_11.valid)
                                (entry Q5434_12.valid)))))
                (cond (Nat.ble i 73)
                    (cond (Nat.ble i 70)
                        (cond (Nat.ble i 69)
                            (entry Q5434_13.valid)
                            (entry Q5434_14.valid))
                        (cond (Nat.ble i 71)
                            (entry Q5434_15.valid)
                            (cond (Nat.ble i 72)
                                (entry Q5438_8.valid)
                                (entry Q5442_9.valid))))
                    (cond (Nat.ble i 75)
                        (cond (Nat.ble i 74)
                            (entry Q5514_5.valid)
                            (entry Q5530_5.valid))
                        (cond (Nat.ble i 76)
                            (entry Q5538_8.valid)
                            (cond (Nat.ble i 77)
                                (entry Q5562_3.valid)
                                (entry Q5562_14.valid))))))))

theorem valid : RowData.Span 13760 13824 := by
    apply RowData.certify (l := 13760) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R215

import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q4794_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4794_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4918_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5386_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5386_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5386_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5386_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5386_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5388_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5390_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5390_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5390_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5390_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5390_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5392_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5396_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5396_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5396_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5398_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5398_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5398_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5398_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5398_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5400_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5400_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5400_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5404_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5406_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5406_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5406_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5410_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5410_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5410_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5410_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5414_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5418_12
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q5538_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_15

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R216

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 39)
        (cond (Nat.ble i 19)
            (cond (Nat.ble i 9)
                (cond (Nat.ble i 4)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q4794_3.valid)
                            (entry Q4794_4.valid))
                        (cond (Nat.ble i 2)
                            (entry Q4918_9.valid)
                            (cond (Nat.ble i 3)
                                (entry Q4922_3.valid)
                                (entry Q4922_4.valid))))
                    (cond (Nat.ble i 6)
                        (cond (Nat.ble i 5)
                            (entry Q5050_2.valid)
                            (entry Q5050_3.valid))
                        (cond (Nat.ble i 7)
                            (entry Q5178_2.valid)
                            (cond (Nat.ble i 8)
                                (entry Q5178_3.valid)
                                (entry Q5306_2.valid)))))
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 11)
                        (cond (Nat.ble i 10)
                            (entry Q5306_13.valid)
                            (entry Q5306_14.valid))
                        (cond (Nat.ble i 12)
                            (entry Q5370_6.valid)
                            (cond (Nat.ble i 13)
                                (entry Q5370_7.valid)
                                (entry Q5370_13.valid))))
                    (cond (Nat.ble i 16)
                        (cond (Nat.ble i 15)
                            (entry Q5386_5.valid)
                            (entry Q5386_6.valid))
                        (cond (Nat.ble i 17)
                            (entry Q5386_9.valid)
                            (cond (Nat.ble i 18)
                                (entry Q5386_11.valid)
                                (entry Q5386_13.valid))))))
            (cond (Nat.ble i 29)
                (cond (Nat.ble i 24)
                    (cond (Nat.ble i 21)
                        (cond (Nat.ble i 20)
                            (entry Q5388_9.valid)
                            (entry Q5390_7.valid))
                        (cond (Nat.ble i 22)
                            (entry Q5390_9.valid)
                            (cond (Nat.ble i 23)
                                (entry Q5390_11.valid)
                                (entry Q5390_12.valid))))
                    (cond (Nat.ble i 26)
                        (cond (Nat.ble i 25)
                            (entry Q5390_13.valid)
                            (entry Q5392_9.valid))
                        (cond (Nat.ble i 27)
                            (entry Q5394_5.valid)
                            (cond (Nat.ble i 28)
                                (entry Q5394_6.valid)
                                (entry Q5394_7.valid)))))
                (cond (Nat.ble i 34)
                    (cond (Nat.ble i 31)
                        (cond (Nat.ble i 30)
                            (entry Q5394_9.valid)
                            (entry Q5394_10.valid))
                        (cond (Nat.ble i 32)
                            (entry Q5394_11.valid)
                            (cond (Nat.ble i 33)
                                (entry Q5394_12.valid)
                                (entry Q5394_13.valid))))
                    (cond (Nat.ble i 36)
                        (cond (Nat.ble i 35)
                            (entry Q5396_7.valid)
                            (entry Q5396_9.valid))
                        (cond (Nat.ble i 37)
                            (entry Q5396_10.valid)
                            (cond (Nat.ble i 38)
                                (entry Q5398_6.valid)
                                (entry Q5398_7.valid)))))))
        (cond (Nat.ble i 59)
            (cond (Nat.ble i 49)
                (cond (Nat.ble i 44)
                    (cond (Nat.ble i 41)
                        (cond (Nat.ble i 40)
                            (entry Q5398_9.valid)
                            (entry Q5398_11.valid))
                        (cond (Nat.ble i 42)
                            (entry Q5398_12.valid)
                            (cond (Nat.ble i 43)
                                (entry Q5400_7.valid)
                                (entry Q5400_9.valid))))
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q5400_10.valid)
                            (entry Q5402_5.valid))
                        (cond (Nat.ble i 47)
                            (entry Q5402_6.valid)
                            (cond (Nat.ble i 48)
                                (entry Q5402_7.valid)
                                (entry Q5402_8.valid)))))
                (cond (Nat.ble i 54)
                    (cond (Nat.ble i 51)
                        (cond (Nat.ble i 50)
                            (entry Q5402_11.valid)
                            (entry Q5402_12.valid))
                        (cond (Nat.ble i 52)
                            (entry Q5402_13.valid)
                            (cond (Nat.ble i 53)
                                (entry Q5404_9.valid)
                                (entry Q5406_7.valid))))
                    (cond (Nat.ble i 56)
                        (cond (Nat.ble i 55)
                            (entry Q5406_9.valid)
                            (entry Q5406_11.valid))
                        (cond (Nat.ble i 57)
                            (entry Q5410_7.valid)
                            (cond (Nat.ble i 58)
                                (entry Q5410_11.valid)
                                (entry Q5410_12.valid))))))
            (cond (Nat.ble i 69)
                (cond (Nat.ble i 64)
                    (cond (Nat.ble i 61)
                        (cond (Nat.ble i 60)
                            (entry Q5410_13.valid)
                            (entry Q5414_11.valid))
                        (cond (Nat.ble i 62)
                            (entry Q5418_12.valid)
                            (cond (Nat.ble i 63)
                                (entry Q5434_3.valid)
                                (entry Q5434_4.valid))))
                    (cond (Nat.ble i 66)
                        (cond (Nat.ble i 65)
                            (entry Q5434_5.valid)
                            (entry Q5434_6.valid))
                        (cond (Nat.ble i 67)
                            (entry Q5434_7.valid)
                            (cond (Nat.ble i 68)
                                (entry Q5434_10.valid)
                                (entry Q5434_11.valid)))))
                (cond (Nat.ble i 74)
                    (cond (Nat.ble i 71)
                        (cond (Nat.ble i 70)
                            (entry Q5434_12.valid)
                            (entry Q5434_13.valid))
                        (cond (Nat.ble i 72)
                            (entry Q5434_14.valid)
                            (cond (Nat.ble i 73)
                                (entry Q5434_15.valid)
                                (entry Q5538_8.valid))))
                    (cond (Nat.ble i 77)
                        (cond (Nat.ble i 75)
                            (entry Q5546_5.valid)
                            (cond (Nat.ble i 76)
                                (entry Q5546_6.valid)
                                (entry Q5554_8.valid)))
                        (cond (Nat.ble i 78)
                            (entry Q5562_3.valid)
                            (cond (Nat.ble i 79)
                                (entry Q5562_14.valid)
                                (entry Q5562_15.valid))))))))

theorem valid : RowData.Span 13824 13888 := by
    apply RowData.certify (l := 13824) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R216

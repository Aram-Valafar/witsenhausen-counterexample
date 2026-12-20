import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5396_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5398_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5398_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5398_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5400_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5404_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5404_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5404_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5406_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5406_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5406_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5406_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5406_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5408_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5408_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5410_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5410_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5410_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5410_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5410_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5410_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5410_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5412_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5414_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5414_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5414_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5414_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5416_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5418_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5418_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5418_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5418_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5420_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5422_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5426_12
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_15

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R217

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 37)
        (cond (Nat.ble i 18)
            (cond (Nat.ble i 8)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q4922_3.valid)
                            (entry Q4922_4.valid))
                        (cond (Nat.ble i 2)
                            (entry Q5050_2.valid)
                            (entry Q5050_3.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q5178_2.valid)
                            (entry Q5178_3.valid))
                        (cond (Nat.ble i 6)
                            (entry Q5306_2.valid)
                            (cond (Nat.ble i 7)
                                (entry Q5306_13.valid)
                                (entry Q5306_14.valid)))))
                (cond (Nat.ble i 13)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q5370_10.valid)
                            (entry Q5370_13.valid))
                        (cond (Nat.ble i 11)
                            (entry Q5394_5.valid)
                            (cond (Nat.ble i 12)
                                (entry Q5394_6.valid)
                                (entry Q5394_7.valid))))
                    (cond (Nat.ble i 15)
                        (cond (Nat.ble i 14)
                            (entry Q5394_12.valid)
                            (entry Q5394_13.valid))
                        (cond (Nat.ble i 16)
                            (entry Q5396_9.valid)
                            (cond (Nat.ble i 17)
                                (entry Q5398_7.valid)
                                (entry Q5398_9.valid))))))
            (cond (Nat.ble i 27)
                (cond (Nat.ble i 22)
                    (cond (Nat.ble i 20)
                        (cond (Nat.ble i 19)
                            (entry Q5398_11.valid)
                            (entry Q5400_10.valid))
                        (cond (Nat.ble i 21)
                            (entry Q5402_5.valid)
                            (entry Q5402_6.valid)))
                    (cond (Nat.ble i 24)
                        (cond (Nat.ble i 23)
                            (entry Q5402_7.valid)
                            (entry Q5402_11.valid))
                        (cond (Nat.ble i 25)
                            (entry Q5402_12.valid)
                            (cond (Nat.ble i 26)
                                (entry Q5402_13.valid)
                                (entry Q5404_7.valid)))))
                (cond (Nat.ble i 32)
                    (cond (Nat.ble i 29)
                        (cond (Nat.ble i 28)
                            (entry Q5404_9.valid)
                            (entry Q5404_10.valid))
                        (cond (Nat.ble i 30)
                            (entry Q5406_6.valid)
                            (cond (Nat.ble i 31)
                                (entry Q5406_7.valid)
                                (entry Q5406_9.valid))))
                    (cond (Nat.ble i 34)
                        (cond (Nat.ble i 33)
                            (entry Q5406_11.valid)
                            (entry Q5406_12.valid))
                        (cond (Nat.ble i 35)
                            (entry Q5408_9.valid)
                            (cond (Nat.ble i 36)
                                (entry Q5408_10.valid)
                                (entry Q5410_5.valid)))))))
        (cond (Nat.ble i 56)
            (cond (Nat.ble i 46)
                (cond (Nat.ble i 41)
                    (cond (Nat.ble i 39)
                        (cond (Nat.ble i 38)
                            (entry Q5410_6.valid)
                            (entry Q5410_7.valid))
                        (cond (Nat.ble i 40)
                            (entry Q5410_8.valid)
                            (entry Q5410_11.valid)))
                    (cond (Nat.ble i 43)
                        (cond (Nat.ble i 42)
                            (entry Q5410_12.valid)
                            (entry Q5410_13.valid))
                        (cond (Nat.ble i 44)
                            (entry Q5412_9.valid)
                            (cond (Nat.ble i 45)
                                (entry Q5414_6.valid)
                                (entry Q5414_7.valid)))))
                (cond (Nat.ble i 51)
                    (cond (Nat.ble i 48)
                        (cond (Nat.ble i 47)
                            (entry Q5414_10.valid)
                            (entry Q5414_11.valid))
                        (cond (Nat.ble i 49)
                            (entry Q5416_9.valid)
                            (cond (Nat.ble i 50)
                                (entry Q5418_6.valid)
                                (entry Q5418_7.valid))))
                    (cond (Nat.ble i 53)
                        (cond (Nat.ble i 52)
                            (entry Q5418_12.valid)
                            (entry Q5418_13.valid))
                        (cond (Nat.ble i 54)
                            (entry Q5420_9.valid)
                            (cond (Nat.ble i 55)
                                (entry Q5422_9.valid)
                                (entry Q5426_12.valid))))))
            (cond (Nat.ble i 65)
                (cond (Nat.ble i 60)
                    (cond (Nat.ble i 58)
                        (cond (Nat.ble i 57)
                            (entry Q5434_3.valid)
                            (entry Q5434_4.valid))
                        (cond (Nat.ble i 59)
                            (entry Q5434_5.valid)
                            (entry Q5434_6.valid)))
                    (cond (Nat.ble i 62)
                        (cond (Nat.ble i 61)
                            (entry Q5434_7.valid)
                            (entry Q5434_10.valid))
                        (cond (Nat.ble i 63)
                            (entry Q5434_11.valid)
                            (cond (Nat.ble i 64)
                                (entry Q5434_12.valid)
                                (entry Q5434_13.valid)))))
                (cond (Nat.ble i 70)
                    (cond (Nat.ble i 67)
                        (cond (Nat.ble i 66)
                            (entry Q5434_14.valid)
                            (entry Q5434_15.valid))
                        (cond (Nat.ble i 68)
                            (entry Q5546_5.valid)
                            (cond (Nat.ble i 69)
                                (entry Q5546_6.valid)
                                (entry Q5554_8.valid))))
                    (cond (Nat.ble i 72)
                        (cond (Nat.ble i 71)
                            (entry Q5562_3.valid)
                            (entry Q5562_4.valid))
                        (cond (Nat.ble i 73)
                            (entry Q5562_5.valid)
                            (cond (Nat.ble i 74)
                                (entry Q5562_14.valid)
                                (entry Q5562_15.valid))))))))

theorem valid : RowData.Span 13888 13952 := by
    apply RowData.certify (l := 13888) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R217

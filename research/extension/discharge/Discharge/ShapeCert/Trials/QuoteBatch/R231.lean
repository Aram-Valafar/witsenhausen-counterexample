import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5375_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5378_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5379_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5382_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5383_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5386_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5388_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5390_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5406_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5410_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5414_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5416_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5418_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5418_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5420_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5422_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5426_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5426_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5430_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5430_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5432_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5506_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5518_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5518_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5522_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5522_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5522_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5522_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5526_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5526_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5538_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5570_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5666_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_15

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R231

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
                            (entry Q5306_3.valid)
                            (entry Q5306_4.valid))
                        (cond (Nat.ble i 2)
                            (entry Q5375_6.valid)
                            (cond (Nat.ble i 3)
                                (entry Q5378_5.valid)
                                (entry Q5379_7.valid))))
                    (cond (Nat.ble i 6)
                        (cond (Nat.ble i 5)
                            (entry Q5382_6.valid)
                            (entry Q5383_10.valid))
                        (cond (Nat.ble i 7)
                            (entry Q5386_5.valid)
                            (cond (Nat.ble i 8)
                                (entry Q5388_9.valid)
                                (entry Q5390_7.valid)))))
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 11)
                        (cond (Nat.ble i 10)
                            (entry Q5402_6.valid)
                            (entry Q5406_9.valid))
                        (cond (Nat.ble i 12)
                            (entry Q5410_7.valid)
                            (cond (Nat.ble i 13)
                                (entry Q5414_10.valid)
                                (entry Q5416_9.valid))))
                    (cond (Nat.ble i 16)
                        (cond (Nat.ble i 15)
                            (entry Q5418_5.valid)
                            (entry Q5418_6.valid))
                        (cond (Nat.ble i 17)
                            (entry Q5420_9.valid)
                            (cond (Nat.ble i 18)
                                (entry Q5422_7.valid)
                                (entry Q5426_6.valid))))))
            (cond (Nat.ble i 29)
                (cond (Nat.ble i 24)
                    (cond (Nat.ble i 21)
                        (cond (Nat.ble i 20)
                            (entry Q5426_7.valid)
                            (entry Q5430_7.valid))
                        (cond (Nat.ble i 22)
                            (entry Q5430_9.valid)
                            (cond (Nat.ble i 23)
                                (entry Q5432_9.valid)
                                (entry Q5434_2.valid))))
                    (cond (Nat.ble i 26)
                        (cond (Nat.ble i 25)
                            (entry Q5434_3.valid)
                            (entry Q5434_4.valid))
                        (cond (Nat.ble i 27)
                            (entry Q5434_13.valid)
                            (cond (Nat.ble i 28)
                                (entry Q5434_14.valid)
                                (entry Q5498_5.valid)))))
                (cond (Nat.ble i 34)
                    (cond (Nat.ble i 31)
                        (cond (Nat.ble i 30)
                            (entry Q5498_6.valid)
                            (entry Q5498_7.valid))
                        (cond (Nat.ble i 32)
                            (entry Q5498_13.valid)
                            (cond (Nat.ble i 33)
                                (entry Q5498_14.valid)
                                (entry Q5506_10.valid))))
                    (cond (Nat.ble i 36)
                        (cond (Nat.ble i 35)
                            (entry Q5514_5.valid)
                            (entry Q5514_7.valid))
                        (cond (Nat.ble i 37)
                            (entry Q5514_8.valid)
                            (cond (Nat.ble i 38)
                                (entry Q5514_11.valid)
                                (entry Q5514_12.valid)))))))
        (cond (Nat.ble i 59)
            (cond (Nat.ble i 49)
                (cond (Nat.ble i 44)
                    (cond (Nat.ble i 41)
                        (cond (Nat.ble i 40)
                            (entry Q5514_13.valid)
                            (entry Q5518_7.valid))
                        (cond (Nat.ble i 42)
                            (entry Q5518_11.valid)
                            (cond (Nat.ble i 43)
                                (entry Q5522_5.valid)
                                (entry Q5522_7.valid))))
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q5522_11.valid)
                            (entry Q5522_13.valid))
                        (cond (Nat.ble i 47)
                            (entry Q5526_7.valid)
                            (cond (Nat.ble i 48)
                                (entry Q5526_11.valid)
                                (entry Q5530_5.valid)))))
                (cond (Nat.ble i 54)
                    (cond (Nat.ble i 51)
                        (cond (Nat.ble i 50)
                            (entry Q5530_6.valid)
                            (entry Q5530_7.valid))
                        (cond (Nat.ble i 52)
                            (entry Q5530_10.valid)
                            (cond (Nat.ble i 53)
                                (entry Q5530_11.valid)
                                (entry Q5530_12.valid))))
                    (cond (Nat.ble i 56)
                        (cond (Nat.ble i 55)
                            (entry Q5530_13.valid)
                            (entry Q5538_8.valid))
                        (cond (Nat.ble i 57)
                            (entry Q5546_12.valid)
                            (cond (Nat.ble i 58)
                                (entry Q5554_8.valid)
                                (entry Q5562_2.valid))))))
            (cond (Nat.ble i 69)
                (cond (Nat.ble i 64)
                    (cond (Nat.ble i 61)
                        (cond (Nat.ble i 60)
                            (entry Q5562_3.valid)
                            (entry Q5562_4.valid))
                        (cond (Nat.ble i 62)
                            (entry Q5562_5.valid)
                            (cond (Nat.ble i 63)
                                (entry Q5562_6.valid)
                                (entry Q5562_10.valid))))
                    (cond (Nat.ble i 66)
                        (cond (Nat.ble i 65)
                            (entry Q5562_11.valid)
                            (entry Q5562_12.valid))
                        (cond (Nat.ble i 67)
                            (entry Q5562_13.valid)
                            (cond (Nat.ble i 68)
                                (entry Q5562_14.valid)
                                (entry Q5562_15.valid)))))
                (cond (Nat.ble i 74)
                    (cond (Nat.ble i 71)
                        (cond (Nat.ble i 70)
                            (entry Q5570_8.valid)
                            (entry Q5658_12.valid))
                        (cond (Nat.ble i 72)
                            (entry Q5658_13.valid)
                            (cond (Nat.ble i 73)
                                (entry Q5666_10.valid)
                                (entry Q5674_11.valid))))
                    (cond (Nat.ble i 76)
                        (cond (Nat.ble i 75)
                            (entry Q5674_12.valid)
                            (entry Q5674_13.valid))
                        (cond (Nat.ble i 77)
                            (entry Q5690_3.valid)
                            (cond (Nat.ble i 78)
                                (entry Q5690_14.valid)
                                (entry Q5690_15.valid))))))))

theorem valid : RowData.Span 14784 14848 := by
    apply RowData.certify (l := 14784) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R231

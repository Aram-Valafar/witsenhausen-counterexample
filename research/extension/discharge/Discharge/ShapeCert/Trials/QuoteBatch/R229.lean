import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5354_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5355_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5358_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5362_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5366_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5373_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5375_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5378_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5379_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5382_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5383_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5386_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5388_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5394_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5396_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5400_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5404_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5438_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5490_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5502_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5502_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5506_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5506_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5506_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5506_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5506_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5510_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5510_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5570_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5650_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5650_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R229

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 36)
        (cond (Nat.ble i 17)
            (cond (Nat.ble i 8)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q5178_3.valid)
                            (entry Q5306_2.valid))
                        (cond (Nat.ble i 2)
                            (entry Q5306_3.valid)
                            (entry Q5306_4.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q5354_5.valid)
                            (entry Q5355_8.valid))
                        (cond (Nat.ble i 6)
                            (entry Q5358_7.valid)
                            (cond (Nat.ble i 7)
                                (entry Q5362_5.valid)
                                (entry Q5366_7.valid)))))
                (cond (Nat.ble i 12)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q5373_10.valid)
                            (entry Q5375_7.valid))
                        (cond (Nat.ble i 11)
                            (entry Q5378_7.valid)
                            (entry Q5379_10.valid)))
                    (cond (Nat.ble i 14)
                        (cond (Nat.ble i 13)
                            (entry Q5382_12.valid)
                            (entry Q5383_10.valid))
                        (cond (Nat.ble i 15)
                            (entry Q5386_6.valid)
                            (cond (Nat.ble i 16)
                                (entry Q5388_9.valid)
                                (entry Q5394_5.valid))))))
            (cond (Nat.ble i 26)
                (cond (Nat.ble i 21)
                    (cond (Nat.ble i 19)
                        (cond (Nat.ble i 18)
                            (entry Q5396_9.valid)
                            (entry Q5400_10.valid))
                        (cond (Nat.ble i 20)
                            (entry Q5402_5.valid)
                            (entry Q5404_9.valid)))
                    (cond (Nat.ble i 23)
                        (cond (Nat.ble i 22)
                            (entry Q5434_2.valid)
                            (entry Q5434_3.valid))
                        (cond (Nat.ble i 24)
                            (entry Q5434_4.valid)
                            (cond (Nat.ble i 25)
                                (entry Q5434_13.valid)
                                (entry Q5434_14.valid)))))
                (cond (Nat.ble i 31)
                    (cond (Nat.ble i 28)
                        (cond (Nat.ble i 27)
                            (entry Q5438_8.valid)
                            (entry Q5482_5.valid))
                        (cond (Nat.ble i 29)
                            (entry Q5482_6.valid)
                            (cond (Nat.ble i 30)
                                (entry Q5482_13.valid)
                                (entry Q5490_10.valid))))
                    (cond (Nat.ble i 33)
                        (cond (Nat.ble i 32)
                            (entry Q5498_5.valid)
                            (entry Q5498_6.valid))
                        (cond (Nat.ble i 34)
                            (entry Q5498_7.valid)
                            (cond (Nat.ble i 35)
                                (entry Q5498_11.valid)
                                (entry Q5498_12.valid)))))))
        (cond (Nat.ble i 55)
            (cond (Nat.ble i 45)
                (cond (Nat.ble i 40)
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q5498_13.valid)
                            (entry Q5498_14.valid))
                        (cond (Nat.ble i 39)
                            (entry Q5502_7.valid)
                            (entry Q5502_11.valid)))
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q5506_5.valid)
                            (entry Q5506_7.valid))
                        (cond (Nat.ble i 43)
                            (entry Q5506_10.valid)
                            (cond (Nat.ble i 44)
                                (entry Q5506_11.valid)
                                (entry Q5506_12.valid)))))
                (cond (Nat.ble i 50)
                    (cond (Nat.ble i 47)
                        (cond (Nat.ble i 46)
                            (entry Q5510_7.valid)
                            (entry Q5510_11.valid))
                        (cond (Nat.ble i 48)
                            (entry Q5514_5.valid)
                            (cond (Nat.ble i 49)
                                (entry Q5514_7.valid)
                                (entry Q5514_8.valid))))
                    (cond (Nat.ble i 52)
                        (cond (Nat.ble i 51)
                            (entry Q5514_11.valid)
                            (entry Q5514_12.valid))
                        (cond (Nat.ble i 53)
                            (entry Q5514_13.valid)
                            (cond (Nat.ble i 54)
                                (entry Q5530_6.valid)
                                (entry Q5530_12.valid))))))
            (cond (Nat.ble i 64)
                (cond (Nat.ble i 59)
                    (cond (Nat.ble i 57)
                        (cond (Nat.ble i 56)
                            (entry Q5554_8.valid)
                            (entry Q5562_2.valid))
                        (cond (Nat.ble i 58)
                            (entry Q5562_3.valid)
                            (entry Q5562_4.valid)))
                    (cond (Nat.ble i 61)
                        (cond (Nat.ble i 60)
                            (entry Q5562_5.valid)
                            (entry Q5562_6.valid))
                        (cond (Nat.ble i 62)
                            (entry Q5562_7.valid)
                            (cond (Nat.ble i 63)
                                (entry Q5562_12.valid)
                                (entry Q5562_13.valid)))))
                (cond (Nat.ble i 69)
                    (cond (Nat.ble i 66)
                        (cond (Nat.ble i 65)
                            (entry Q5562_14.valid)
                            (entry Q5562_15.valid))
                        (cond (Nat.ble i 67)
                            (entry Q5570_8.valid)
                            (cond (Nat.ble i 68)
                                (entry Q5642_11.valid)
                                (entry Q5642_12.valid))))
                    (cond (Nat.ble i 71)
                        (cond (Nat.ble i 70)
                            (entry Q5650_8.valid)
                            (entry Q5650_10.valid))
                        (cond (Nat.ble i 72)
                            (entry Q5658_11.valid)
                            (cond (Nat.ble i 73)
                                (entry Q5658_12.valid)
                                (entry Q5690_14.valid))))))))

theorem valid : RowData.Span 14656 14720 := by
    apply RowData.certify (l := 14656) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R229

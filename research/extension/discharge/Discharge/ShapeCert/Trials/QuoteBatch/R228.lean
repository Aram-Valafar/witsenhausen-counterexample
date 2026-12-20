import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5307_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5351_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5354_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5355_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5357_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5358_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5362_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5366_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5366_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5368_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5369_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5371_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5373_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5432_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5438_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5474_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5490_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5490_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5490_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5494_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5494_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5502_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5502_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5506_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5510_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5634_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5650_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R228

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
                            (entry Q5307_8.valid)
                            (entry Q5351_9.valid))
                        (cond (Nat.ble i 6)
                            (entry Q5354_5.valid)
                            (cond (Nat.ble i 7)
                                (entry Q5355_8.valid)
                                (entry Q5357_8.valid)))))
                (cond (Nat.ble i 12)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q5358_7.valid)
                            (entry Q5362_5.valid))
                        (cond (Nat.ble i 11)
                            (entry Q5366_7.valid)
                            (entry Q5366_8.valid)))
                    (cond (Nat.ble i 14)
                        (cond (Nat.ble i 13)
                            (entry Q5368_8.valid)
                            (entry Q5369_9.valid))
                        (cond (Nat.ble i 15)
                            (entry Q5370_5.valid)
                            (cond (Nat.ble i 16)
                                (entry Q5371_9.valid)
                                (entry Q5373_10.valid))))))
            (cond (Nat.ble i 26)
                (cond (Nat.ble i 21)
                    (cond (Nat.ble i 19)
                        (cond (Nat.ble i 18)
                            (entry Q5432_9.valid)
                            (entry Q5434_2.valid))
                        (cond (Nat.ble i 20)
                            (entry Q5434_3.valid)
                            (entry Q5434_4.valid)))
                    (cond (Nat.ble i 23)
                        (cond (Nat.ble i 22)
                            (entry Q5434_13.valid)
                            (entry Q5434_14.valid))
                        (cond (Nat.ble i 24)
                            (entry Q5438_8.valid)
                            (cond (Nat.ble i 25)
                                (entry Q5466_6.valid)
                                (entry Q5466_13.valid)))))
                (cond (Nat.ble i 31)
                    (cond (Nat.ble i 28)
                        (cond (Nat.ble i 27)
                            (entry Q5474_10.valid)
                            (entry Q5482_5.valid))
                        (cond (Nat.ble i 29)
                            (entry Q5482_6.valid)
                            (cond (Nat.ble i 30)
                                (entry Q5482_7.valid)
                                (entry Q5482_11.valid))))
                    (cond (Nat.ble i 33)
                        (cond (Nat.ble i 32)
                            (entry Q5482_12.valid)
                            (entry Q5482_13.valid))
                        (cond (Nat.ble i 34)
                            (entry Q5490_5.valid)
                            (cond (Nat.ble i 35)
                                (entry Q5490_7.valid)
                                (entry Q5490_10.valid)))))))
        (cond (Nat.ble i 55)
            (cond (Nat.ble i 45)
                (cond (Nat.ble i 40)
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q5494_7.valid)
                            (entry Q5494_11.valid))
                        (cond (Nat.ble i 39)
                            (entry Q5498_5.valid)
                            (entry Q5498_6.valid)))
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q5498_7.valid)
                            (entry Q5498_11.valid))
                        (cond (Nat.ble i 43)
                            (entry Q5498_12.valid)
                            (cond (Nat.ble i 44)
                                (entry Q5498_13.valid)
                                (entry Q5498_14.valid)))))
                (cond (Nat.ble i 50)
                    (cond (Nat.ble i 47)
                        (cond (Nat.ble i 46)
                            (entry Q5502_7.valid)
                            (entry Q5502_11.valid))
                        (cond (Nat.ble i 48)
                            (entry Q5506_10.valid)
                            (cond (Nat.ble i 49)
                                (entry Q5510_11.valid)
                                (entry Q5514_8.valid))))
                    (cond (Nat.ble i 52)
                        (cond (Nat.ble i 51)
                            (entry Q5514_11.valid)
                            (entry Q5514_12.valid))
                        (cond (Nat.ble i 53)
                            (entry Q5514_13.valid)
                            (cond (Nat.ble i 54)
                                (entry Q5530_7.valid)
                                (entry Q5530_11.valid))))))
            (cond (Nat.ble i 64)
                (cond (Nat.ble i 59)
                    (cond (Nat.ble i 57)
                        (cond (Nat.ble i 56)
                            (entry Q5530_12.valid)
                            (entry Q5554_8.valid))
                        (cond (Nat.ble i 58)
                            (entry Q5562_2.valid)
                            (entry Q5562_3.valid)))
                    (cond (Nat.ble i 61)
                        (cond (Nat.ble i 60)
                            (entry Q5562_4.valid)
                            (entry Q5562_5.valid))
                        (cond (Nat.ble i 62)
                            (entry Q5562_6.valid)
                            (cond (Nat.ble i 63)
                                (entry Q5562_11.valid)
                                (entry Q5562_12.valid)))))
                (cond (Nat.ble i 69)
                    (cond (Nat.ble i 66)
                        (cond (Nat.ble i 65)
                            (entry Q5562_13.valid)
                            (entry Q5562_14.valid))
                        (cond (Nat.ble i 67)
                            (entry Q5562_15.valid)
                            (cond (Nat.ble i 68)
                                (entry Q5634_10.valid)
                                (entry Q5642_7.valid))))
                    (cond (Nat.ble i 71)
                        (cond (Nat.ble i 70)
                            (entry Q5642_8.valid)
                            (entry Q5642_10.valid))
                        (cond (Nat.ble i 72)
                            (entry Q5642_11.valid)
                            (cond (Nat.ble i 73)
                                (entry Q5650_8.valid)
                                (entry Q5690_14.valid))))))))

theorem valid : RowData.Span 14592 14656 := by
    apply RowData.certify (l := 14592) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R228

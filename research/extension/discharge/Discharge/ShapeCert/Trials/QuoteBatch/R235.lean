import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5430_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5432_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5438_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5442_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5446_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5450_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5474_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5490_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5538_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5550_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5550_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5558_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5558_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5570_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5570_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5698_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5706_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5706_13

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R235

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 32)
        (cond (Nat.ble i 15)
            (cond (Nat.ble i 7)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q5306_3.valid)
                            (entry Q5306_4.valid))
                        (cond (Nat.ble i 2)
                            (entry Q5430_9.valid)
                            (entry Q5432_9.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q5434_2.valid)
                            (entry Q5434_3.valid))
                        (cond (Nat.ble i 6)
                            (entry Q5434_4.valid)
                            (entry Q5434_14.valid))))
                (cond (Nat.ble i 11)
                    (cond (Nat.ble i 9)
                        (cond (Nat.ble i 8)
                            (entry Q5438_8.valid)
                            (entry Q5442_9.valid))
                        (cond (Nat.ble i 10)
                            (entry Q5446_9.valid)
                            (entry Q5450_5.valid)))
                    (cond (Nat.ble i 13)
                        (cond (Nat.ble i 12)
                            (entry Q5466_5.valid)
                            (entry Q5474_10.valid))
                        (cond (Nat.ble i 14)
                            (entry Q5482_5.valid)
                            (entry Q5490_10.valid)))))
            (cond (Nat.ble i 23)
                (cond (Nat.ble i 19)
                    (cond (Nat.ble i 17)
                        (cond (Nat.ble i 16)
                            (entry Q5498_5.valid)
                            (entry Q5498_6.valid))
                        (cond (Nat.ble i 18)
                            (entry Q5498_7.valid)
                            (entry Q5498_13.valid)))
                    (cond (Nat.ble i 21)
                        (cond (Nat.ble i 20)
                            (entry Q5498_14.valid)
                            (entry Q5514_13.valid))
                        (cond (Nat.ble i 22)
                            (entry Q5530_5.valid)
                            (entry Q5530_6.valid))))
                (cond (Nat.ble i 27)
                    (cond (Nat.ble i 25)
                        (cond (Nat.ble i 24)
                            (entry Q5530_12.valid)
                            (entry Q5530_13.valid))
                        (cond (Nat.ble i 26)
                            (entry Q5538_8.valid)
                            (entry Q5546_5.valid)))
                    (cond (Nat.ble i 29)
                        (cond (Nat.ble i 28)
                            (entry Q5546_6.valid)
                            (entry Q5546_7.valid))
                        (cond (Nat.ble i 30)
                            (entry Q5546_10.valid)
                            (cond (Nat.ble i 31)
                                (entry Q5546_11.valid)
                                (entry Q5546_12.valid)))))))
        (cond (Nat.ble i 48)
            (cond (Nat.ble i 40)
                (cond (Nat.ble i 36)
                    (cond (Nat.ble i 34)
                        (cond (Nat.ble i 33)
                            (entry Q5546_13.valid)
                            (entry Q5550_7.valid))
                        (cond (Nat.ble i 35)
                            (entry Q5550_11.valid)
                            (entry Q5554_6.valid)))
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q5554_7.valid)
                            (entry Q5554_8.valid))
                        (cond (Nat.ble i 39)
                            (entry Q5554_10.valid)
                            (entry Q5554_11.valid))))
                (cond (Nat.ble i 44)
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q5554_12.valid)
                            (entry Q5558_7.valid))
                        (cond (Nat.ble i 43)
                            (entry Q5558_11.valid)
                            (entry Q5562_2.valid)))
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q5562_3.valid)
                            (entry Q5562_4.valid))
                        (cond (Nat.ble i 47)
                            (entry Q5562_5.valid)
                            (entry Q5562_6.valid)))))
            (cond (Nat.ble i 56)
                (cond (Nat.ble i 52)
                    (cond (Nat.ble i 50)
                        (cond (Nat.ble i 49)
                            (entry Q5562_7.valid)
                            (entry Q5562_10.valid))
                        (cond (Nat.ble i 51)
                            (entry Q5562_11.valid)
                            (entry Q5562_12.valid)))
                    (cond (Nat.ble i 54)
                        (cond (Nat.ble i 53)
                            (entry Q5562_13.valid)
                            (entry Q5562_14.valid))
                        (cond (Nat.ble i 55)
                            (entry Q5562_15.valid)
                            (entry Q5570_8.valid))))
                (cond (Nat.ble i 60)
                    (cond (Nat.ble i 58)
                        (cond (Nat.ble i 57)
                            (entry Q5570_10.valid)
                            (entry Q5690_3.valid))
                        (cond (Nat.ble i 59)
                            (entry Q5690_4.valid)
                            (entry Q5690_13.valid)))
                    (cond (Nat.ble i 62)
                        (cond (Nat.ble i 61)
                            (entry Q5690_14.valid)
                            (entry Q5690_15.valid))
                        (cond (Nat.ble i 63)
                            (entry Q5698_10.valid)
                            (cond (Nat.ble i 64)
                                (entry Q5706_12.valid)
                                (entry Q5706_13.valid))))))))

theorem valid : RowData.Span 15040 15104 := by
    apply RowData.certify (l := 15040) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R235

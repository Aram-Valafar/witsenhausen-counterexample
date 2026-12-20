import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5327_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5329_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5330_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5331_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5333_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5334_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5335_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5337_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5338_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5339_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5341_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5342_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5442_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5450_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5450_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5470_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5470_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5474_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5474_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5474_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5478_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5478_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5486_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5486_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5490_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5494_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5570_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5634_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R226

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
                            (entry Q5178_3.valid)
                            (entry Q5306_2.valid))
                        (cond (Nat.ble i 2)
                            (entry Q5306_3.valid)
                            (entry Q5327_8.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q5329_8.valid)
                            (entry Q5330_8.valid))
                        (cond (Nat.ble i 6)
                            (entry Q5331_8.valid)
                            (entry Q5333_8.valid))))
                (cond (Nat.ble i 11)
                    (cond (Nat.ble i 9)
                        (cond (Nat.ble i 8)
                            (entry Q5334_9.valid)
                            (entry Q5335_8.valid))
                        (cond (Nat.ble i 10)
                            (entry Q5337_9.valid)
                            (entry Q5338_5.valid)))
                    (cond (Nat.ble i 13)
                        (cond (Nat.ble i 12)
                            (entry Q5339_9.valid)
                            (entry Q5341_8.valid))
                        (cond (Nat.ble i 14)
                            (entry Q5342_9.valid)
                            (entry Q5434_2.valid)))))
            (cond (Nat.ble i 23)
                (cond (Nat.ble i 19)
                    (cond (Nat.ble i 17)
                        (cond (Nat.ble i 16)
                            (entry Q5434_3.valid)
                            (entry Q5434_4.valid))
                        (cond (Nat.ble i 18)
                            (entry Q5434_13.valid)
                            (entry Q5434_14.valid)))
                    (cond (Nat.ble i 21)
                        (cond (Nat.ble i 20)
                            (entry Q5434_15.valid)
                            (entry Q5442_13.valid))
                        (cond (Nat.ble i 22)
                            (entry Q5450_6.valid)
                            (entry Q5450_13.valid))))
                (cond (Nat.ble i 27)
                    (cond (Nat.ble i 25)
                        (cond (Nat.ble i 24)
                            (entry Q5466_5.valid)
                            (entry Q5466_6.valid))
                        (cond (Nat.ble i 26)
                            (entry Q5466_7.valid)
                            (entry Q5466_11.valid)))
                    (cond (Nat.ble i 29)
                        (cond (Nat.ble i 28)
                            (entry Q5466_12.valid)
                            (entry Q5466_13.valid))
                        (cond (Nat.ble i 30)
                            (entry Q5470_7.valid)
                            (cond (Nat.ble i 31)
                                (entry Q5470_11.valid)
                                (entry Q5474_5.valid)))))))
        (cond (Nat.ble i 49)
            (cond (Nat.ble i 40)
                (cond (Nat.ble i 36)
                    (cond (Nat.ble i 34)
                        (cond (Nat.ble i 33)
                            (entry Q5474_7.valid)
                            (entry Q5474_10.valid))
                        (cond (Nat.ble i 35)
                            (entry Q5478_7.valid)
                            (entry Q5478_11.valid)))
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q5482_5.valid)
                            (entry Q5482_6.valid))
                        (cond (Nat.ble i 39)
                            (entry Q5482_7.valid)
                            (entry Q5482_11.valid))))
                (cond (Nat.ble i 44)
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q5482_12.valid)
                            (entry Q5482_13.valid))
                        (cond (Nat.ble i 43)
                            (entry Q5486_7.valid)
                            (entry Q5486_11.valid)))
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q5490_10.valid)
                            (entry Q5494_11.valid))
                        (cond (Nat.ble i 47)
                            (entry Q5498_7.valid)
                            (cond (Nat.ble i 48)
                                (entry Q5498_11.valid)
                                (entry Q5498_12.valid))))))
            (cond (Nat.ble i 57)
                (cond (Nat.ble i 53)
                    (cond (Nat.ble i 51)
                        (cond (Nat.ble i 50)
                            (entry Q5498_13.valid)
                            (entry Q5498_14.valid))
                        (cond (Nat.ble i 52)
                            (entry Q5554_10.valid)
                            (entry Q5562_3.valid)))
                    (cond (Nat.ble i 55)
                        (cond (Nat.ble i 54)
                            (entry Q5562_4.valid)
                            (entry Q5562_5.valid))
                        (cond (Nat.ble i 56)
                            (entry Q5562_6.valid)
                            (entry Q5562_12.valid))))
                (cond (Nat.ble i 61)
                    (cond (Nat.ble i 59)
                        (cond (Nat.ble i 58)
                            (entry Q5562_13.valid)
                            (entry Q5562_14.valid))
                        (cond (Nat.ble i 60)
                            (entry Q5562_15.valid)
                            (entry Q5570_10.valid)))
                    (cond (Nat.ble i 63)
                        (cond (Nat.ble i 62)
                            (entry Q5610_11.valid)
                            (entry Q5626_6.valid))
                        (cond (Nat.ble i 64)
                            (entry Q5626_7.valid)
                            (cond (Nat.ble i 65)
                                (entry Q5634_10.valid)
                                (entry Q5690_14.valid))))))))

theorem valid : RowData.Span 14464 14528 := by
    apply RowData.certify (l := 14464) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R226

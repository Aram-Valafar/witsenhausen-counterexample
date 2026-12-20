import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5174_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5182_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5206_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5210_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5238_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5242_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5430_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5430_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5432_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5438_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5438_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5442_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5446_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5446_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5450_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5450_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5450_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5450_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5450_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5450_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5454_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5454_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5458_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5458_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5458_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5458_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5462_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5462_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5474_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5490_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5506_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5594_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5594_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5602_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_6

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R223

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 35)
        (cond (Nat.ble i 17)
            (cond (Nat.ble i 8)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q5050_3.valid)
                            (entry Q5174_8.valid))
                        (cond (Nat.ble i 2)
                            (entry Q5178_2.valid)
                            (entry Q5178_3.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q5178_4.valid)
                            (entry Q5182_8.valid))
                        (cond (Nat.ble i 6)
                            (entry Q5206_10.valid)
                            (cond (Nat.ble i 7)
                                (entry Q5210_5.valid)
                                (entry Q5238_8.valid)))))
                (cond (Nat.ble i 12)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q5242_5.valid)
                            (entry Q5306_2.valid))
                        (cond (Nat.ble i 11)
                            (entry Q5306_3.valid)
                            (entry Q5306_14.valid)))
                    (cond (Nat.ble i 14)
                        (cond (Nat.ble i 13)
                            (entry Q5430_9.valid)
                            (entry Q5430_12.valid))
                        (cond (Nat.ble i 15)
                            (entry Q5432_9.valid)
                            (cond (Nat.ble i 16)
                                (entry Q5434_2.valid)
                                (entry Q5434_3.valid))))))
            (cond (Nat.ble i 26)
                (cond (Nat.ble i 21)
                    (cond (Nat.ble i 19)
                        (cond (Nat.ble i 18)
                            (entry Q5434_4.valid)
                            (entry Q5434_5.valid))
                        (cond (Nat.ble i 20)
                            (entry Q5434_13.valid)
                            (entry Q5434_14.valid)))
                    (cond (Nat.ble i 23)
                        (cond (Nat.ble i 22)
                            (entry Q5434_15.valid)
                            (entry Q5438_7.valid))
                        (cond (Nat.ble i 24)
                            (entry Q5438_8.valid)
                            (cond (Nat.ble i 25)
                                (entry Q5442_9.valid)
                                (entry Q5446_7.valid)))))
                (cond (Nat.ble i 30)
                    (cond (Nat.ble i 28)
                        (cond (Nat.ble i 27)
                            (entry Q5446_9.valid)
                            (entry Q5450_5.valid))
                        (cond (Nat.ble i 29)
                            (entry Q5450_6.valid)
                            (entry Q5450_7.valid)))
                    (cond (Nat.ble i 32)
                        (cond (Nat.ble i 31)
                            (entry Q5450_11.valid)
                            (entry Q5450_12.valid))
                        (cond (Nat.ble i 33)
                            (entry Q5450_13.valid)
                            (cond (Nat.ble i 34)
                                (entry Q5454_7.valid)
                                (entry Q5454_11.valid)))))))
        (cond (Nat.ble i 53)
            (cond (Nat.ble i 44)
                (cond (Nat.ble i 39)
                    (cond (Nat.ble i 37)
                        (cond (Nat.ble i 36)
                            (entry Q5458_5.valid)
                            (entry Q5458_7.valid))
                        (cond (Nat.ble i 38)
                            (entry Q5458_11.valid)
                            (entry Q5458_12.valid)))
                    (cond (Nat.ble i 41)
                        (cond (Nat.ble i 40)
                            (entry Q5462_7.valid)
                            (entry Q5462_11.valid))
                        (cond (Nat.ble i 42)
                            (entry Q5466_5.valid)
                            (cond (Nat.ble i 43)
                                (entry Q5466_6.valid)
                                (entry Q5466_7.valid)))))
                (cond (Nat.ble i 48)
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q5466_11.valid)
                            (entry Q5466_12.valid))
                        (cond (Nat.ble i 47)
                            (entry Q5466_13.valid)
                            (entry Q5474_10.valid)))
                    (cond (Nat.ble i 50)
                        (cond (Nat.ble i 49)
                            (entry Q5482_5.valid)
                            (entry Q5482_12.valid))
                        (cond (Nat.ble i 51)
                            (entry Q5490_10.valid)
                            (cond (Nat.ble i 52)
                                (entry Q5498_3.valid)
                                (entry Q5498_4.valid))))))
            (cond (Nat.ble i 62)
                (cond (Nat.ble i 57)
                    (cond (Nat.ble i 55)
                        (cond (Nat.ble i 54)
                            (entry Q5498_5.valid)
                            (entry Q5498_6.valid))
                        (cond (Nat.ble i 56)
                            (entry Q5498_7.valid)
                            (entry Q5498_12.valid)))
                    (cond (Nat.ble i 59)
                        (cond (Nat.ble i 58)
                            (entry Q5506_10.valid)
                            (entry Q5514_5.valid))
                        (cond (Nat.ble i 60)
                            (entry Q5546_13.valid)
                            (cond (Nat.ble i 61)
                                (entry Q5562_3.valid)
                                (entry Q5562_4.valid)))))
                (cond (Nat.ble i 66)
                    (cond (Nat.ble i 64)
                        (cond (Nat.ble i 63)
                            (entry Q5562_5.valid)
                            (entry Q5562_6.valid))
                        (cond (Nat.ble i 65)
                            (entry Q5562_14.valid)
                            (entry Q5562_15.valid)))
                    (cond (Nat.ble i 68)
                        (cond (Nat.ble i 67)
                            (entry Q5594_5.valid)
                            (entry Q5594_6.valid))
                        (cond (Nat.ble i 69)
                            (entry Q5602_8.valid)
                            (cond (Nat.ble i 70)
                                (entry Q5610_5.valid)
                                (entry Q5610_6.valid))))))))

theorem valid : RowData.Span 14272 14336 := by
    apply RowData.certify (l := 14272) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R223

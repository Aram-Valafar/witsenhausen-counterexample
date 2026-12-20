import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5396_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5398_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5402_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5404_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5406_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5410_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5414_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5438_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5442_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5446_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5450_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5466_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5490_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5506_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5534_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5534_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5538_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5538_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5538_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5538_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5538_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5538_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5542_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5542_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_10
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5682_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_15

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R233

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
                            (entry Q5306_3.valid)
                            (entry Q5306_4.valid))
                        (cond (Nat.ble i 2)
                            (entry Q5396_9.valid)
                            (entry Q5398_9.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q5402_5.valid)
                            (entry Q5404_9.valid))
                        (cond (Nat.ble i 6)
                            (entry Q5406_7.valid)
                            (cond (Nat.ble i 7)
                                (entry Q5410_5.valid)
                                (entry Q5414_7.valid)))))
                (cond (Nat.ble i 12)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q5434_2.valid)
                            (entry Q5434_3.valid))
                        (cond (Nat.ble i 11)
                            (entry Q5434_4.valid)
                            (entry Q5434_13.valid)))
                    (cond (Nat.ble i 14)
                        (cond (Nat.ble i 13)
                            (entry Q5434_14.valid)
                            (entry Q5438_8.valid))
                        (cond (Nat.ble i 15)
                            (entry Q5442_9.valid)
                            (cond (Nat.ble i 16)
                                (entry Q5446_9.valid)
                                (entry Q5450_5.valid))))))
            (cond (Nat.ble i 26)
                (cond (Nat.ble i 21)
                    (cond (Nat.ble i 19)
                        (cond (Nat.ble i 18)
                            (entry Q5466_5.valid)
                            (entry Q5490_10.valid))
                        (cond (Nat.ble i 20)
                            (entry Q5498_3.valid)
                            (entry Q5498_13.valid)))
                    (cond (Nat.ble i 23)
                        (cond (Nat.ble i 22)
                            (entry Q5498_14.valid)
                            (entry Q5506_10.valid))
                        (cond (Nat.ble i 24)
                            (entry Q5514_5.valid)
                            (cond (Nat.ble i 25)
                                (entry Q5514_7.valid)
                                (entry Q5514_11.valid)))))
                (cond (Nat.ble i 31)
                    (cond (Nat.ble i 28)
                        (cond (Nat.ble i 27)
                            (entry Q5514_12.valid)
                            (entry Q5514_13.valid))
                        (cond (Nat.ble i 29)
                            (entry Q5530_5.valid)
                            (cond (Nat.ble i 30)
                                (entry Q5530_6.valid)
                                (entry Q5530_7.valid))))
                    (cond (Nat.ble i 33)
                        (cond (Nat.ble i 32)
                            (entry Q5530_10.valid)
                            (entry Q5530_11.valid))
                        (cond (Nat.ble i 34)
                            (entry Q5530_12.valid)
                            (cond (Nat.ble i 35)
                                (entry Q5530_13.valid)
                                (entry Q5534_7.valid)))))))
        (cond (Nat.ble i 55)
            (cond (Nat.ble i 45)
                (cond (Nat.ble i 40)
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q5534_11.valid)
                            (entry Q5538_6.valid))
                        (cond (Nat.ble i 39)
                            (entry Q5538_7.valid)
                            (entry Q5538_8.valid)))
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q5538_11.valid)
                            (entry Q5538_12.valid))
                        (cond (Nat.ble i 43)
                            (entry Q5538_13.valid)
                            (cond (Nat.ble i 44)
                                (entry Q5542_7.valid)
                                (entry Q5542_11.valid)))))
                (cond (Nat.ble i 50)
                    (cond (Nat.ble i 47)
                        (cond (Nat.ble i 46)
                            (entry Q5546_5.valid)
                            (entry Q5546_6.valid))
                        (cond (Nat.ble i 48)
                            (entry Q5546_7.valid)
                            (cond (Nat.ble i 49)
                                (entry Q5546_10.valid)
                                (entry Q5546_11.valid))))
                    (cond (Nat.ble i 52)
                        (cond (Nat.ble i 51)
                            (entry Q5546_12.valid)
                            (entry Q5546_13.valid))
                        (cond (Nat.ble i 53)
                            (entry Q5554_8.valid)
                            (cond (Nat.ble i 54)
                                (entry Q5554_10.valid)
                                (entry Q5562_2.valid))))))
            (cond (Nat.ble i 64)
                (cond (Nat.ble i 59)
                    (cond (Nat.ble i 57)
                        (cond (Nat.ble i 56)
                            (entry Q5562_3.valid)
                            (entry Q5562_4.valid))
                        (cond (Nat.ble i 58)
                            (entry Q5562_5.valid)
                            (entry Q5562_6.valid)))
                    (cond (Nat.ble i 61)
                        (cond (Nat.ble i 60)
                            (entry Q5562_10.valid)
                            (entry Q5562_11.valid))
                        (cond (Nat.ble i 62)
                            (entry Q5562_12.valid)
                            (cond (Nat.ble i 63)
                                (entry Q5562_13.valid)
                                (entry Q5562_14.valid)))))
                (cond (Nat.ble i 69)
                    (cond (Nat.ble i 66)
                        (cond (Nat.ble i 65)
                            (entry Q5562_15.valid)
                            (entry Q5570_8.valid))
                        (cond (Nat.ble i 67)
                            (entry Q5674_12.valid)
                            (cond (Nat.ble i 68)
                                (entry Q5674_13.valid)
                                (entry Q5682_10.valid))))
                    (cond (Nat.ble i 71)
                        (cond (Nat.ble i 70)
                            (entry Q5690_3.valid)
                            (entry Q5690_12.valid))
                        (cond (Nat.ble i 72)
                            (entry Q5690_13.valid)
                            (cond (Nat.ble i 73)
                                (entry Q5690_14.valid)
                                (entry Q5690_15.valid))))))))

theorem valid : RowData.Span 14912 14976 := by
    apply RowData.certify (l := 14912) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R233

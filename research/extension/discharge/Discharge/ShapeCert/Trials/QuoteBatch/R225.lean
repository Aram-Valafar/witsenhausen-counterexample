import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5174_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5182_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5186_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5311_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5313_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5314_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5315_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5317_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5318_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5319_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5321_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5322_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5323_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5325_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5326_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5442_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5446_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5450_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5450_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5450_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5450_12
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q5474_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5474_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5478_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5478_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5490_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5570_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5578_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R225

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
                            (entry Q5050_3.valid)
                            (entry Q5174_8.valid))
                        (cond (Nat.ble i 2)
                            (entry Q5178_2.valid)
                            (entry Q5178_3.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q5182_8.valid)
                            (entry Q5186_8.valid))
                        (cond (Nat.ble i 6)
                            (entry Q5306_2.valid)
                            (cond (Nat.ble i 7)
                                (entry Q5306_3.valid)
                                (entry Q5311_8.valid)))))
                (cond (Nat.ble i 13)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q5313_8.valid)
                            (entry Q5314_8.valid))
                        (cond (Nat.ble i 11)
                            (entry Q5315_8.valid)
                            (cond (Nat.ble i 12)
                                (entry Q5317_8.valid)
                                (entry Q5318_6.valid))))
                    (cond (Nat.ble i 15)
                        (cond (Nat.ble i 14)
                            (entry Q5319_8.valid)
                            (entry Q5321_8.valid))
                        (cond (Nat.ble i 16)
                            (entry Q5322_5.valid)
                            (cond (Nat.ble i 17)
                                (entry Q5323_8.valid)
                                (entry Q5325_8.valid))))))
            (cond (Nat.ble i 27)
                (cond (Nat.ble i 22)
                    (cond (Nat.ble i 20)
                        (cond (Nat.ble i 19)
                            (entry Q5326_8.valid)
                            (entry Q5434_2.valid))
                        (cond (Nat.ble i 21)
                            (entry Q5434_3.valid)
                            (entry Q5434_4.valid)))
                    (cond (Nat.ble i 24)
                        (cond (Nat.ble i 23)
                            (entry Q5434_13.valid)
                            (entry Q5434_14.valid))
                        (cond (Nat.ble i 25)
                            (entry Q5434_15.valid)
                            (cond (Nat.ble i 26)
                                (entry Q5442_9.valid)
                                (entry Q5446_9.valid)))))
                (cond (Nat.ble i 32)
                    (cond (Nat.ble i 29)
                        (cond (Nat.ble i 28)
                            (entry Q5450_5.valid)
                            (entry Q5450_6.valid))
                        (cond (Nat.ble i 30)
                            (entry Q5450_11.valid)
                            (cond (Nat.ble i 31)
                                (entry Q5450_12.valid)
                                (entry Q5450_13.valid))))
                    (cond (Nat.ble i 34)
                        (cond (Nat.ble i 33)
                            (entry Q5466_5.valid)
                            (entry Q5466_6.valid))
                        (cond (Nat.ble i 35)
                            (entry Q5466_7.valid)
                            (cond (Nat.ble i 36)
                                (entry Q5466_11.valid)
                                (entry Q5466_12.valid)))))))
        (cond (Nat.ble i 56)
            (cond (Nat.ble i 46)
                (cond (Nat.ble i 41)
                    (cond (Nat.ble i 39)
                        (cond (Nat.ble i 38)
                            (entry Q5466_13.valid)
                            (entry Q5470_7.valid))
                        (cond (Nat.ble i 40)
                            (entry Q5470_11.valid)
                            (entry Q5474_5.valid)))
                    (cond (Nat.ble i 43)
                        (cond (Nat.ble i 42)
                            (entry Q5474_7.valid)
                            (entry Q5474_10.valid))
                        (cond (Nat.ble i 44)
                            (entry Q5474_11.valid)
                            (cond (Nat.ble i 45)
                                (entry Q5474_12.valid)
                                (entry Q5478_7.valid)))))
                (cond (Nat.ble i 51)
                    (cond (Nat.ble i 48)
                        (cond (Nat.ble i 47)
                            (entry Q5478_11.valid)
                            (entry Q5482_5.valid))
                        (cond (Nat.ble i 49)
                            (entry Q5482_6.valid)
                            (cond (Nat.ble i 50)
                                (entry Q5482_7.valid)
                                (entry Q5482_11.valid))))
                    (cond (Nat.ble i 53)
                        (cond (Nat.ble i 52)
                            (entry Q5482_12.valid)
                            (entry Q5482_13.valid))
                        (cond (Nat.ble i 54)
                            (entry Q5490_10.valid)
                            (cond (Nat.ble i 55)
                                (entry Q5498_7.valid)
                                (entry Q5498_11.valid))))))
            (cond (Nat.ble i 66)
                (cond (Nat.ble i 61)
                    (cond (Nat.ble i 58)
                        (cond (Nat.ble i 57)
                            (entry Q5498_12.valid)
                            (entry Q5498_13.valid))
                        (cond (Nat.ble i 59)
                            (entry Q5562_3.valid)
                            (cond (Nat.ble i 60)
                                (entry Q5562_4.valid)
                                (entry Q5562_5.valid))))
                    (cond (Nat.ble i 63)
                        (cond (Nat.ble i 62)
                            (entry Q5562_11.valid)
                            (entry Q5562_12.valid))
                        (cond (Nat.ble i 64)
                            (entry Q5562_13.valid)
                            (cond (Nat.ble i 65)
                                (entry Q5562_14.valid)
                                (entry Q5562_15.valid)))))
                (cond (Nat.ble i 71)
                    (cond (Nat.ble i 68)
                        (cond (Nat.ble i 67)
                            (entry Q5570_10.valid)
                            (entry Q5578_13.valid))
                        (cond (Nat.ble i 69)
                            (entry Q5610_7.valid)
                            (cond (Nat.ble i 70)
                                (entry Q5610_8.valid)
                                (entry Q5610_10.valid))))
                    (cond (Nat.ble i 73)
                        (cond (Nat.ble i 72)
                            (entry Q5610_11.valid)
                            (entry Q5626_5.valid))
                        (cond (Nat.ble i 74)
                            (entry Q5626_6.valid)
                            (cond (Nat.ble i 75)
                                (entry Q5626_7.valid)
                                (entry Q5690_14.valid))))))))

theorem valid : RowData.Span 14400 14464 := by
    apply RowData.certify (l := 14400) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R225

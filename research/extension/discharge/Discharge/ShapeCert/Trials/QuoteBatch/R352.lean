import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5946_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6038_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6042_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6046_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6050_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6052_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6054_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6058_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6060_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6062_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6066_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6074_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6074_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6202_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6538_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6538_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6538_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6538_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6538_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6538_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6546_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6550_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6558_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6558_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6558_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6562_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6562_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6562_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6562_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6566_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6566_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6570_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6570_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6570_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6570_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6570_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6578_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6594_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6610_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_5

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R352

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
                            (entry Q5946_3.valid)
                            (entry Q6038_8.valid))
                        (cond (Nat.ble i 2)
                            (entry Q6042_5.valid)
                            (cond (Nat.ble i 3)
                                (entry Q6046_8.valid)
                                (entry Q6050_8.valid))))
                    (cond (Nat.ble i 6)
                        (cond (Nat.ble i 5)
                            (entry Q6052_9.valid)
                            (entry Q6054_8.valid))
                        (cond (Nat.ble i 7)
                            (entry Q6058_5.valid)
                            (cond (Nat.ble i 8)
                                (entry Q6060_9.valid)
                                (entry Q6062_8.valid)))))
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 11)
                        (cond (Nat.ble i 10)
                            (entry Q6066_8.valid)
                            (entry Q6074_2.valid))
                        (cond (Nat.ble i 12)
                            (entry Q6074_3.valid)
                            (cond (Nat.ble i 13)
                                (entry Q6202_2.valid)
                                (entry Q6458_12.valid))))
                    (cond (Nat.ble i 16)
                        (cond (Nat.ble i 15)
                            (entry Q6458_13.valid)
                            (entry Q6458_14.valid))
                        (cond (Nat.ble i 17)
                            (entry Q6458_15.valid)
                            (cond (Nat.ble i 18)
                                (entry Q6522_4.valid)
                                (entry Q6522_5.valid))))))
            (cond (Nat.ble i 29)
                (cond (Nat.ble i 24)
                    (cond (Nat.ble i 21)
                        (cond (Nat.ble i 20)
                            (entry Q6522_6.valid)
                            (entry Q6538_4.valid))
                        (cond (Nat.ble i 22)
                            (entry Q6538_6.valid)
                            (cond (Nat.ble i 23)
                                (entry Q6538_7.valid)
                                (entry Q6538_11.valid))))
                    (cond (Nat.ble i 26)
                        (cond (Nat.ble i 25)
                            (entry Q6538_12.valid)
                            (entry Q6538_13.valid))
                        (cond (Nat.ble i 27)
                            (entry Q6546_7.valid)
                            (cond (Nat.ble i 28)
                                (entry Q6550_11.valid)
                                (entry Q6554_3.valid)))))
                (cond (Nat.ble i 34)
                    (cond (Nat.ble i 31)
                        (cond (Nat.ble i 30)
                            (entry Q6554_4.valid)
                            (entry Q6554_5.valid))
                        (cond (Nat.ble i 32)
                            (entry Q6554_6.valid)
                            (cond (Nat.ble i 33)
                                (entry Q6554_7.valid)
                                (entry Q6554_11.valid))))
                    (cond (Nat.ble i 36)
                        (cond (Nat.ble i 35)
                            (entry Q6554_12.valid)
                            (entry Q6554_13.valid))
                        (cond (Nat.ble i 37)
                            (entry Q6558_7.valid)
                            (cond (Nat.ble i 38)
                                (entry Q6558_11.valid)
                                (entry Q6558_12.valid)))))))
        (cond (Nat.ble i 59)
            (cond (Nat.ble i 49)
                (cond (Nat.ble i 44)
                    (cond (Nat.ble i 41)
                        (cond (Nat.ble i 40)
                            (entry Q6562_5.valid)
                            (entry Q6562_7.valid))
                        (cond (Nat.ble i 42)
                            (entry Q6562_11.valid)
                            (cond (Nat.ble i 43)
                                (entry Q6562_13.valid)
                                (entry Q6566_7.valid))))
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q6566_11.valid)
                            (entry Q6570_5.valid))
                        (cond (Nat.ble i 47)
                            (entry Q6570_7.valid)
                            (cond (Nat.ble i 48)
                                (entry Q6570_11.valid)
                                (entry Q6570_12.valid)))))
                (cond (Nat.ble i 54)
                    (cond (Nat.ble i 51)
                        (cond (Nat.ble i 50)
                            (entry Q6570_13.valid)
                            (entry Q6578_11.valid))
                        (cond (Nat.ble i 52)
                            (entry Q6586_2.valid)
                            (cond (Nat.ble i 53)
                                (entry Q6586_3.valid)
                                (entry Q6586_4.valid))))
                    (cond (Nat.ble i 56)
                        (cond (Nat.ble i 55)
                            (entry Q6586_5.valid)
                            (entry Q6586_6.valid))
                        (cond (Nat.ble i 57)
                            (entry Q6586_7.valid)
                            (cond (Nat.ble i 58)
                                (entry Q6586_11.valid)
                                (entry Q6586_12.valid))))))
            (cond (Nat.ble i 69)
                (cond (Nat.ble i 64)
                    (cond (Nat.ble i 61)
                        (cond (Nat.ble i 60)
                            (entry Q6586_13.valid)
                            (entry Q6586_14.valid))
                        (cond (Nat.ble i 62)
                            (entry Q6586_15.valid)
                            (cond (Nat.ble i 63)
                                (entry Q6594_11.valid)
                                (entry Q6602_13.valid))))
                    (cond (Nat.ble i 66)
                        (cond (Nat.ble i 65)
                            (entry Q6610_11.valid)
                            (entry Q6618_5.valid))
                        (cond (Nat.ble i 67)
                            (entry Q6618_6.valid)
                            (cond (Nat.ble i 68)
                                (entry Q6618_7.valid)
                                (entry Q6618_11.valid)))))
                (cond (Nat.ble i 74)
                    (cond (Nat.ble i 71)
                        (cond (Nat.ble i 70)
                            (entry Q6618_12.valid)
                            (entry Q6618_13.valid))
                        (cond (Nat.ble i 72)
                            (entry Q6634_13.valid)
                            (cond (Nat.ble i 73)
                                (entry Q6650_13.valid)
                                (entry Q6650_14.valid))))
                    (cond (Nat.ble i 76)
                        (cond (Nat.ble i 75)
                            (entry Q6650_15.valid)
                            (entry Q6666_12.valid))
                        (cond (Nat.ble i 77)
                            (entry Q6666_13.valid)
                            (cond (Nat.ble i 78)
                                (entry Q6714_4.valid)
                                (entry Q6714_5.valid))))))))

theorem valid : RowData.Span 22528 22592 := by
    apply RowData.certify (l := 22528) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R352

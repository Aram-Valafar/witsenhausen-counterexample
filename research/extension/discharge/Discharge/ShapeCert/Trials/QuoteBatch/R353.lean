import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5946_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6062_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6066_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6070_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6072_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6074_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6074_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6076_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6078_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6082_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6087_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6089_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6090_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6091_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6122_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6123_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6202_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6530_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6538_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6538_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6538_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6538_7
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_4

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R353

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 38)
        (cond (Nat.ble i 18)
            (cond (Nat.ble i 8)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q5946_3.valid)
                            (entry Q6062_8.valid))
                        (cond (Nat.ble i 2)
                            (entry Q6066_8.valid)
                            (entry Q6070_9.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q6072_8.valid)
                            (entry Q6074_2.valid))
                        (cond (Nat.ble i 6)
                            (entry Q6074_3.valid)
                            (cond (Nat.ble i 7)
                                (entry Q6076_8.valid)
                                (entry Q6078_9.valid)))))
                (cond (Nat.ble i 13)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q6082_8.valid)
                            (entry Q6087_10.valid))
                        (cond (Nat.ble i 11)
                            (entry Q6089_9.valid)
                            (cond (Nat.ble i 12)
                                (entry Q6090_5.valid)
                                (entry Q6091_8.valid))))
                    (cond (Nat.ble i 15)
                        (cond (Nat.ble i 14)
                            (entry Q6122_5.valid)
                            (entry Q6123_8.valid))
                        (cond (Nat.ble i 16)
                            (entry Q6202_2.valid)
                            (cond (Nat.ble i 17)
                                (entry Q6458_4.valid)
                                (entry Q6458_5.valid))))))
            (cond (Nat.ble i 28)
                (cond (Nat.ble i 23)
                    (cond (Nat.ble i 20)
                        (cond (Nat.ble i 19)
                            (entry Q6458_13.valid)
                            (entry Q6458_14.valid))
                        (cond (Nat.ble i 21)
                            (entry Q6522_3.valid)
                            (cond (Nat.ble i 22)
                                (entry Q6522_4.valid)
                                (entry Q6522_5.valid))))
                    (cond (Nat.ble i 25)
                        (cond (Nat.ble i 24)
                            (entry Q6522_6.valid)
                            (entry Q6522_7.valid))
                        (cond (Nat.ble i 26)
                            (entry Q6522_11.valid)
                            (cond (Nat.ble i 27)
                                (entry Q6522_12.valid)
                                (entry Q6522_13.valid)))))
                (cond (Nat.ble i 33)
                    (cond (Nat.ble i 30)
                        (cond (Nat.ble i 29)
                            (entry Q6530_6.valid)
                            (entry Q6538_4.valid))
                        (cond (Nat.ble i 31)
                            (entry Q6538_5.valid)
                            (cond (Nat.ble i 32)
                                (entry Q6538_6.valid)
                                (entry Q6538_7.valid))))
                    (cond (Nat.ble i 35)
                        (cond (Nat.ble i 34)
                            (entry Q6538_13.valid)
                            (entry Q6546_7.valid))
                        (cond (Nat.ble i 36)
                            (entry Q6550_11.valid)
                            (cond (Nat.ble i 37)
                                (entry Q6554_3.valid)
                                (entry Q6554_4.valid)))))))
        (cond (Nat.ble i 58)
            (cond (Nat.ble i 48)
                (cond (Nat.ble i 43)
                    (cond (Nat.ble i 40)
                        (cond (Nat.ble i 39)
                            (entry Q6554_5.valid)
                            (entry Q6554_6.valid))
                        (cond (Nat.ble i 41)
                            (entry Q6554_7.valid)
                            (cond (Nat.ble i 42)
                                (entry Q6554_11.valid)
                                (entry Q6554_12.valid))))
                    (cond (Nat.ble i 45)
                        (cond (Nat.ble i 44)
                            (entry Q6554_13.valid)
                            (entry Q6558_7.valid))
                        (cond (Nat.ble i 46)
                            (entry Q6562_5.valid)
                            (cond (Nat.ble i 47)
                                (entry Q6562_7.valid)
                                (entry Q6562_11.valid)))))
                (cond (Nat.ble i 53)
                    (cond (Nat.ble i 50)
                        (cond (Nat.ble i 49)
                            (entry Q6562_13.valid)
                            (entry Q6566_7.valid))
                        (cond (Nat.ble i 51)
                            (entry Q6566_11.valid)
                            (cond (Nat.ble i 52)
                                (entry Q6570_5.valid)
                                (entry Q6570_7.valid))))
                    (cond (Nat.ble i 55)
                        (cond (Nat.ble i 54)
                            (entry Q6570_11.valid)
                            (entry Q6570_12.valid))
                        (cond (Nat.ble i 56)
                            (entry Q6570_13.valid)
                            (cond (Nat.ble i 57)
                                (entry Q6578_11.valid)
                                (entry Q6586_2.valid))))))
            (cond (Nat.ble i 68)
                (cond (Nat.ble i 63)
                    (cond (Nat.ble i 60)
                        (cond (Nat.ble i 59)
                            (entry Q6586_3.valid)
                            (entry Q6586_4.valid))
                        (cond (Nat.ble i 61)
                            (entry Q6586_5.valid)
                            (cond (Nat.ble i 62)
                                (entry Q6586_6.valid)
                                (entry Q6586_7.valid))))
                    (cond (Nat.ble i 65)
                        (cond (Nat.ble i 64)
                            (entry Q6586_11.valid)
                            (entry Q6586_12.valid))
                        (cond (Nat.ble i 66)
                            (entry Q6586_13.valid)
                            (cond (Nat.ble i 67)
                                (entry Q6586_14.valid)
                                (entry Q6586_15.valid)))))
                (cond (Nat.ble i 73)
                    (cond (Nat.ble i 70)
                        (cond (Nat.ble i 69)
                            (entry Q6602_5.valid)
                            (entry Q6602_11.valid))
                        (cond (Nat.ble i 71)
                            (entry Q6602_13.valid)
                            (cond (Nat.ble i 72)
                                (entry Q6618_13.valid)
                                (entry Q6634_13.valid))))
                    (cond (Nat.ble i 75)
                        (cond (Nat.ble i 74)
                            (entry Q6650_13.valid)
                            (entry Q6650_14.valid))
                        (cond (Nat.ble i 76)
                            (entry Q6650_15.valid)
                            (cond (Nat.ble i 77)
                                (entry Q6666_13.valid)
                                (entry Q6714_4.valid))))))))

theorem valid : RowData.Span 22592 22656 := by
    apply RowData.certify (l := 22592) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R353

import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q6074_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6141_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6142_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6146_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6147_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6149_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6178_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6179_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6202_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6202_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6538_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_13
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_16
import Discharge.ShapeCert.Trials.QuoteBatch.Q6594_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6594_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6594_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6594_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6594_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6610_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R356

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
                            (entry Q6074_3.valid)
                            (entry Q6141_8.valid))
                        (cond (Nat.ble i 2)
                            (entry Q6142_8.valid)
                            (entry Q6146_8.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q6147_8.valid)
                            (entry Q6149_8.valid))
                        (cond (Nat.ble i 6)
                            (entry Q6178_8.valid)
                            (cond (Nat.ble i 7)
                                (entry Q6179_8.valid)
                                (entry Q6202_2.valid)))))
                (cond (Nat.ble i 12)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q6202_3.valid)
                            (entry Q6458_14.valid))
                        (cond (Nat.ble i 11)
                            (entry Q6458_15.valid)
                            (entry Q6522_6.valid)))
                    (cond (Nat.ble i 14)
                        (cond (Nat.ble i 13)
                            (entry Q6522_12.valid)
                            (entry Q6522_13.valid))
                        (cond (Nat.ble i 15)
                            (entry Q6522_14.valid)
                            (cond (Nat.ble i 16)
                                (entry Q6538_4.valid)
                                (entry Q6554_3.valid))))))
            (cond (Nat.ble i 26)
                (cond (Nat.ble i 21)
                    (cond (Nat.ble i 19)
                        (cond (Nat.ble i 18)
                            (entry Q6554_4.valid)
                            (entry Q6554_5.valid))
                        (cond (Nat.ble i 20)
                            (entry Q6554_6.valid)
                            (entry Q6554_7.valid)))
                    (cond (Nat.ble i 23)
                        (cond (Nat.ble i 22)
                            (entry Q6554_11.valid)
                            (entry Q6554_12.valid))
                        (cond (Nat.ble i 24)
                            (entry Q6554_13.valid)
                            (cond (Nat.ble i 25)
                                (entry Q6570_5.valid)
                                (entry Q6570_7.valid)))))
                (cond (Nat.ble i 30)
                    (cond (Nat.ble i 28)
                        (cond (Nat.ble i 27)
                            (entry Q6570_11.valid)
                            (entry Q6570_12.valid))
                        (cond (Nat.ble i 29)
                            (entry Q6570_13.valid)
                            (entry Q6578_11.valid)))
                    (cond (Nat.ble i 32)
                        (cond (Nat.ble i 31)
                            (entry Q6586_2.valid)
                            (entry Q6586_3.valid))
                        (cond (Nat.ble i 33)
                            (entry Q6586_4.valid)
                            (cond (Nat.ble i 34)
                                (entry Q6586_5.valid)
                                (entry Q6586_6.valid)))))))
        (cond (Nat.ble i 53)
            (cond (Nat.ble i 44)
                (cond (Nat.ble i 39)
                    (cond (Nat.ble i 37)
                        (cond (Nat.ble i 36)
                            (entry Q6586_7.valid)
                            (entry Q6586_11.valid))
                        (cond (Nat.ble i 38)
                            (entry Q6586_12.valid)
                            (entry Q6586_13.valid)))
                    (cond (Nat.ble i 41)
                        (cond (Nat.ble i 40)
                            (entry Q6586_14.valid)
                            (entry Q6586_15.valid))
                        (cond (Nat.ble i 42)
                            (entry Q6586_16.valid)
                            (cond (Nat.ble i 43)
                                (entry Q6594_5.valid)
                                (entry Q6594_7.valid)))))
                (cond (Nat.ble i 48)
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q6594_11.valid)
                            (entry Q6594_12.valid))
                        (cond (Nat.ble i 47)
                            (entry Q6594_13.valid)
                            (entry Q6602_5.valid)))
                    (cond (Nat.ble i 50)
                        (cond (Nat.ble i 49)
                            (entry Q6602_6.valid)
                            (entry Q6602_7.valid))
                        (cond (Nat.ble i 51)
                            (entry Q6602_11.valid)
                            (cond (Nat.ble i 52)
                                (entry Q6602_13.valid)
                                (entry Q6610_11.valid))))))
            (cond (Nat.ble i 62)
                (cond (Nat.ble i 57)
                    (cond (Nat.ble i 55)
                        (cond (Nat.ble i 54)
                            (entry Q6618_4.valid)
                            (entry Q6618_5.valid))
                        (cond (Nat.ble i 56)
                            (entry Q6618_6.valid)
                            (entry Q6618_7.valid)))
                    (cond (Nat.ble i 59)
                        (cond (Nat.ble i 58)
                            (entry Q6618_11.valid)
                            (entry Q6618_12.valid))
                        (cond (Nat.ble i 60)
                            (entry Q6618_13.valid)
                            (cond (Nat.ble i 61)
                                (entry Q6650_14.valid)
                                (entry Q6650_15.valid)))))
                (cond (Nat.ble i 67)
                    (cond (Nat.ble i 64)
                        (cond (Nat.ble i 63)
                            (entry Q6666_13.valid)
                            (entry Q6682_13.valid))
                        (cond (Nat.ble i 65)
                            (entry Q6698_13.valid)
                            (cond (Nat.ble i 66)
                                (entry Q6714_3.valid)
                                (entry Q6714_6.valid))))
                    (cond (Nat.ble i 69)
                        (cond (Nat.ble i 68)
                            (entry Q6714_7.valid)
                            (entry Q6714_11.valid))
                        (cond (Nat.ble i 70)
                            (entry Q6714_12.valid)
                            (cond (Nat.ble i 71)
                                (entry Q6714_13.valid)
                                (entry Q6714_14.valid))))))))

theorem valid : RowData.Span 22784 22848 := by
    apply RowData.certify (l := 22784) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R356

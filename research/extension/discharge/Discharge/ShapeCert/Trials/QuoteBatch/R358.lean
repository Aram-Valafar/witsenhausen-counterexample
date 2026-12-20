import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q6074_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6199_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6201_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6202_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6202_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6203_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6205_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6234_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6242_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6330_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6570_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6570_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6570_13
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6594_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6610_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6610_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6610_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6610_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6626_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6690_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6722_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6726_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6733_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6778_12

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R358

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 33)
        (cond (Nat.ble i 16)
            (cond (Nat.ble i 7)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q6074_3.valid)
                            (entry Q6199_8.valid))
                        (cond (Nat.ble i 2)
                            (entry Q6201_8.valid)
                            (entry Q6202_2.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q6202_3.valid)
                            (entry Q6203_8.valid))
                        (cond (Nat.ble i 6)
                            (entry Q6205_8.valid)
                            (entry Q6234_5.valid))))
                (cond (Nat.ble i 11)
                    (cond (Nat.ble i 9)
                        (cond (Nat.ble i 8)
                            (entry Q6242_7.valid)
                            (entry Q6330_2.valid))
                        (cond (Nat.ble i 10)
                            (entry Q6458_14.valid)
                            (entry Q6554_3.valid)))
                    (cond (Nat.ble i 13)
                        (cond (Nat.ble i 12)
                            (entry Q6554_4.valid)
                            (entry Q6570_5.valid))
                        (cond (Nat.ble i 14)
                            (entry Q6570_12.valid)
                            (cond (Nat.ble i 15)
                                (entry Q6570_13.valid)
                                (entry Q6586_2.valid))))))
            (cond (Nat.ble i 24)
                (cond (Nat.ble i 20)
                    (cond (Nat.ble i 18)
                        (cond (Nat.ble i 17)
                            (entry Q6586_3.valid)
                            (entry Q6586_4.valid))
                        (cond (Nat.ble i 19)
                            (entry Q6586_5.valid)
                            (entry Q6586_6.valid)))
                    (cond (Nat.ble i 22)
                        (cond (Nat.ble i 21)
                            (entry Q6586_7.valid)
                            (entry Q6586_11.valid))
                        (cond (Nat.ble i 23)
                            (entry Q6586_12.valid)
                            (entry Q6586_13.valid))))
                (cond (Nat.ble i 28)
                    (cond (Nat.ble i 26)
                        (cond (Nat.ble i 25)
                            (entry Q6586_14.valid)
                            (entry Q6586_15.valid))
                        (cond (Nat.ble i 27)
                            (entry Q6586_16.valid)
                            (entry Q6594_7.valid)))
                    (cond (Nat.ble i 30)
                        (cond (Nat.ble i 29)
                            (entry Q6602_5.valid)
                            (entry Q6602_6.valid))
                        (cond (Nat.ble i 31)
                            (entry Q6602_7.valid)
                            (cond (Nat.ble i 32)
                                (entry Q6602_11.valid)
                                (entry Q6602_13.valid)))))))
        (cond (Nat.ble i 50)
            (cond (Nat.ble i 41)
                (cond (Nat.ble i 37)
                    (cond (Nat.ble i 35)
                        (cond (Nat.ble i 34)
                            (entry Q6610_5.valid)
                            (entry Q6610_7.valid))
                        (cond (Nat.ble i 36)
                            (entry Q6610_11.valid)
                            (entry Q6610_13.valid)))
                    (cond (Nat.ble i 39)
                        (cond (Nat.ble i 38)
                            (entry Q6618_4.valid)
                            (entry Q6618_5.valid))
                        (cond (Nat.ble i 40)
                            (entry Q6618_6.valid)
                            (entry Q6618_7.valid))))
                (cond (Nat.ble i 45)
                    (cond (Nat.ble i 43)
                        (cond (Nat.ble i 42)
                            (entry Q6618_11.valid)
                            (entry Q6618_12.valid))
                        (cond (Nat.ble i 44)
                            (entry Q6618_13.valid)
                            (entry Q6626_7.valid)))
                    (cond (Nat.ble i 47)
                        (cond (Nat.ble i 46)
                            (entry Q6634_5.valid)
                            (entry Q6634_7.valid))
                        (cond (Nat.ble i 48)
                            (entry Q6634_11.valid)
                            (cond (Nat.ble i 49)
                                (entry Q6634_12.valid)
                                (entry Q6634_13.valid))))))
            (cond (Nat.ble i 59)
                (cond (Nat.ble i 54)
                    (cond (Nat.ble i 52)
                        (cond (Nat.ble i 51)
                            (entry Q6650_3.valid)
                            (entry Q6650_4.valid))
                        (cond (Nat.ble i 53)
                            (entry Q6650_5.valid)
                            (entry Q6650_6.valid)))
                    (cond (Nat.ble i 56)
                        (cond (Nat.ble i 55)
                            (entry Q6650_7.valid)
                            (entry Q6682_13.valid))
                        (cond (Nat.ble i 57)
                            (entry Q6690_11.valid)
                            (cond (Nat.ble i 58)
                                (entry Q6698_13.valid)
                                (entry Q6714_3.valid)))))
                (cond (Nat.ble i 63)
                    (cond (Nat.ble i 61)
                        (cond (Nat.ble i 60)
                            (entry Q6714_4.valid)
                            (entry Q6714_13.valid))
                        (cond (Nat.ble i 62)
                            (entry Q6714_14.valid)
                            (entry Q6714_15.valid)))
                    (cond (Nat.ble i 65)
                        (cond (Nat.ble i 64)
                            (entry Q6722_11.valid)
                            (entry Q6726_11.valid))
                        (cond (Nat.ble i 66)
                            (entry Q6730_13.valid)
                            (cond (Nat.ble i 67)
                                (entry Q6733_11.valid)
                                (entry Q6778_12.valid))))))))

theorem valid : RowData.Span 22912 22976 := by
    apply RowData.certify (l := 22912) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R358

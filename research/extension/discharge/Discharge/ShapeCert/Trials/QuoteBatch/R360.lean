import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q6202_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6202_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6248_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6250_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6254_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6258_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6260_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6262_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6266_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6270_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6274_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6282_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6283_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6330_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6330_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6570_5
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6626_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6626_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6626_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6626_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6626_13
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6738_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6742_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6743_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6746_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6746_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6750_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6754_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6760_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6762_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6778_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6778_15

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R360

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
                            (entry Q6202_2.valid)
                            (entry Q6202_3.valid))
                        (cond (Nat.ble i 2)
                            (entry Q6248_10.valid)
                            (entry Q6250_6.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q6254_10.valid)
                            (entry Q6258_8.valid))
                        (cond (Nat.ble i 6)
                            (entry Q6260_9.valid)
                            (cond (Nat.ble i 7)
                                (entry Q6262_8.valid)
                                (entry Q6266_3.valid)))))
                (cond (Nat.ble i 12)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q6270_9.valid)
                            (entry Q6274_8.valid))
                        (cond (Nat.ble i 11)
                            (entry Q6282_7.valid)
                            (entry Q6283_9.valid)))
                    (cond (Nat.ble i 14)
                        (cond (Nat.ble i 13)
                            (entry Q6330_2.valid)
                            (entry Q6330_3.valid))
                        (cond (Nat.ble i 15)
                            (entry Q6570_5.valid)
                            (cond (Nat.ble i 16)
                                (entry Q6586_2.valid)
                                (entry Q6586_3.valid))))))
            (cond (Nat.ble i 26)
                (cond (Nat.ble i 21)
                    (cond (Nat.ble i 19)
                        (cond (Nat.ble i 18)
                            (entry Q6586_4.valid)
                            (entry Q6586_5.valid))
                        (cond (Nat.ble i 20)
                            (entry Q6586_6.valid)
                            (entry Q6586_7.valid)))
                    (cond (Nat.ble i 23)
                        (cond (Nat.ble i 22)
                            (entry Q6586_11.valid)
                            (entry Q6586_12.valid))
                        (cond (Nat.ble i 24)
                            (entry Q6586_13.valid)
                            (cond (Nat.ble i 25)
                                (entry Q6586_14.valid)
                                (entry Q6586_15.valid)))))
                (cond (Nat.ble i 31)
                    (cond (Nat.ble i 28)
                        (cond (Nat.ble i 27)
                            (entry Q6602_5.valid)
                            (entry Q6602_6.valid))
                        (cond (Nat.ble i 29)
                            (entry Q6602_7.valid)
                            (cond (Nat.ble i 30)
                                (entry Q6602_11.valid)
                                (entry Q6602_13.valid))))
                    (cond (Nat.ble i 33)
                        (cond (Nat.ble i 32)
                            (entry Q6610_11.valid)
                            (entry Q6618_4.valid))
                        (cond (Nat.ble i 34)
                            (entry Q6618_5.valid)
                            (cond (Nat.ble i 35)
                                (entry Q6618_6.valid)
                                (entry Q6618_7.valid)))))))
        (cond (Nat.ble i 54)
            (cond (Nat.ble i 45)
                (cond (Nat.ble i 40)
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q6618_11.valid)
                            (entry Q6618_12.valid))
                        (cond (Nat.ble i 39)
                            (entry Q6618_13.valid)
                            (entry Q6626_5.valid)))
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q6626_6.valid)
                            (entry Q6626_7.valid))
                        (cond (Nat.ble i 43)
                            (entry Q6626_11.valid)
                            (cond (Nat.ble i 44)
                                (entry Q6626_13.valid)
                                (entry Q6634_5.valid)))))
                (cond (Nat.ble i 49)
                    (cond (Nat.ble i 47)
                        (cond (Nat.ble i 46)
                            (entry Q6634_7.valid)
                            (entry Q6634_11.valid))
                        (cond (Nat.ble i 48)
                            (entry Q6634_12.valid)
                            (entry Q6634_13.valid)))
                    (cond (Nat.ble i 51)
                        (cond (Nat.ble i 50)
                            (entry Q6650_3.valid)
                            (entry Q6650_4.valid))
                        (cond (Nat.ble i 52)
                            (entry Q6650_5.valid)
                            (cond (Nat.ble i 53)
                                (entry Q6650_6.valid)
                                (entry Q6650_7.valid))))))
            (cond (Nat.ble i 63)
                (cond (Nat.ble i 58)
                    (cond (Nat.ble i 56)
                        (cond (Nat.ble i 55)
                            (entry Q6650_11.valid)
                            (entry Q6650_12.valid))
                        (cond (Nat.ble i 57)
                            (entry Q6650_13.valid)
                            (entry Q6650_14.valid)))
                    (cond (Nat.ble i 60)
                        (cond (Nat.ble i 59)
                            (entry Q6650_15.valid)
                            (entry Q6714_2.valid))
                        (cond (Nat.ble i 61)
                            (entry Q6714_3.valid)
                            (cond (Nat.ble i 62)
                                (entry Q6714_15.valid)
                                (entry Q6738_13.valid)))))
                (cond (Nat.ble i 68)
                    (cond (Nat.ble i 65)
                        (cond (Nat.ble i 64)
                            (entry Q6742_12.valid)
                            (entry Q6743_11.valid))
                        (cond (Nat.ble i 66)
                            (entry Q6746_14.valid)
                            (cond (Nat.ble i 67)
                                (entry Q6746_15.valid)
                                (entry Q6750_10.valid))))
                    (cond (Nat.ble i 70)
                        (cond (Nat.ble i 69)
                            (entry Q6754_10.valid)
                            (entry Q6760_10.valid))
                        (cond (Nat.ble i 71)
                            (entry Q6762_13.valid)
                            (cond (Nat.ble i 72)
                                (entry Q6778_14.valid)
                                (entry Q6778_15.valid))))))))

theorem valid : RowData.Span 23040 23104 := by
    apply RowData.certify (l := 23040) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R360

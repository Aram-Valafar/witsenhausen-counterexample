import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q6202_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6322_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6330_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6330_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6338_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6346_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6346_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6354_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6362_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6519_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6520_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6521_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6522_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6526_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6642_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6642_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6642_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6642_12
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6658_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6772_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6776_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6778_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6778_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6782_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6786_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6794_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6810_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6810_15

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R363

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
                            (entry Q6202_3.valid)
                            (entry Q6322_8.valid))
                        (cond (Nat.ble i 2)
                            (entry Q6330_2.valid)
                            (entry Q6330_3.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q6338_8.valid)
                            (entry Q6346_6.valid))
                        (cond (Nat.ble i 6)
                            (entry Q6346_7.valid)
                            (cond (Nat.ble i 7)
                                (entry Q6354_8.valid)
                                (entry Q6362_5.valid)))))
                (cond (Nat.ble i 12)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q6458_2.valid)
                            (entry Q6458_3.valid))
                        (cond (Nat.ble i 11)
                            (entry Q6458_4.valid)
                            (entry Q6519_9.valid)))
                    (cond (Nat.ble i 14)
                        (cond (Nat.ble i 13)
                            (entry Q6520_9.valid)
                            (entry Q6521_7.valid))
                        (cond (Nat.ble i 15)
                            (entry Q6522_3.valid)
                            (cond (Nat.ble i 16)
                                (entry Q6522_4.valid)
                                (entry Q6526_10.valid))))))
            (cond (Nat.ble i 26)
                (cond (Nat.ble i 21)
                    (cond (Nat.ble i 19)
                        (cond (Nat.ble i 18)
                            (entry Q6586_2.valid)
                            (entry Q6586_3.valid))
                        (cond (Nat.ble i 20)
                            (entry Q6586_4.valid)
                            (entry Q6586_5.valid)))
                    (cond (Nat.ble i 23)
                        (cond (Nat.ble i 22)
                            (entry Q6586_6.valid)
                            (entry Q6586_7.valid))
                        (cond (Nat.ble i 24)
                            (entry Q6586_12.valid)
                            (cond (Nat.ble i 25)
                                (entry Q6586_13.valid)
                                (entry Q6602_5.valid)))))
                (cond (Nat.ble i 30)
                    (cond (Nat.ble i 28)
                        (cond (Nat.ble i 27)
                            (entry Q6618_4.valid)
                            (entry Q6618_5.valid))
                        (cond (Nat.ble i 29)
                            (entry Q6618_6.valid)
                            (entry Q6618_7.valid)))
                    (cond (Nat.ble i 32)
                        (cond (Nat.ble i 31)
                            (entry Q6618_11.valid)
                            (entry Q6618_12.valid))
                        (cond (Nat.ble i 33)
                            (entry Q6618_13.valid)
                            (cond (Nat.ble i 34)
                                (entry Q6634_5.valid)
                                (entry Q6634_7.valid)))))))
        (cond (Nat.ble i 53)
            (cond (Nat.ble i 44)
                (cond (Nat.ble i 39)
                    (cond (Nat.ble i 37)
                        (cond (Nat.ble i 36)
                            (entry Q6634_11.valid)
                            (entry Q6634_12.valid))
                        (cond (Nat.ble i 38)
                            (entry Q6634_13.valid)
                            (entry Q6642_5.valid)))
                    (cond (Nat.ble i 41)
                        (cond (Nat.ble i 40)
                            (entry Q6642_7.valid)
                            (entry Q6642_11.valid))
                        (cond (Nat.ble i 42)
                            (entry Q6642_12.valid)
                            (cond (Nat.ble i 43)
                                (entry Q6650_3.valid)
                                (entry Q6650_4.valid)))))
                (cond (Nat.ble i 48)
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q6650_5.valid)
                            (entry Q6650_6.valid))
                        (cond (Nat.ble i 47)
                            (entry Q6650_7.valid)
                            (entry Q6650_11.valid)))
                    (cond (Nat.ble i 50)
                        (cond (Nat.ble i 49)
                            (entry Q6650_12.valid)
                            (entry Q6650_13.valid))
                        (cond (Nat.ble i 51)
                            (entry Q6650_14.valid)
                            (cond (Nat.ble i 52)
                                (entry Q6650_15.valid)
                                (entry Q6658_7.valid))))))
            (cond (Nat.ble i 62)
                (cond (Nat.ble i 57)
                    (cond (Nat.ble i 55)
                        (cond (Nat.ble i 54)
                            (entry Q6666_5.valid)
                            (entry Q6666_6.valid))
                        (cond (Nat.ble i 56)
                            (entry Q6666_7.valid)
                            (entry Q6666_11.valid)))
                    (cond (Nat.ble i 59)
                        (cond (Nat.ble i 58)
                            (entry Q6666_12.valid)
                            (entry Q6666_13.valid))
                        (cond (Nat.ble i 60)
                            (entry Q6682_4.valid)
                            (cond (Nat.ble i 61)
                                (entry Q6714_2.valid)
                                (entry Q6714_3.valid)))))
                (cond (Nat.ble i 67)
                    (cond (Nat.ble i 64)
                        (cond (Nat.ble i 63)
                            (entry Q6714_15.valid)
                            (entry Q6772_8.valid))
                        (cond (Nat.ble i 65)
                            (entry Q6776_8.valid)
                            (cond (Nat.ble i 66)
                                (entry Q6778_14.valid)
                                (entry Q6778_15.valid))))
                    (cond (Nat.ble i 69)
                        (cond (Nat.ble i 68)
                            (entry Q6782_10.valid)
                            (entry Q6786_8.valid))
                        (cond (Nat.ble i 70)
                            (entry Q6794_13.valid)
                            (cond (Nat.ble i 71)
                                (entry Q6810_14.valid)
                                (entry Q6810_15.valid))))))))

theorem valid : RowData.Span 23232 23296 := by
    apply RowData.certify (l := 23232) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R363

import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q6330_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6330_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6346_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6346_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6354_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6378_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6386_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6538_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6554_4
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6602_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_7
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6658_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6658_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6658_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6778_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6794_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6798_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6802_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6810_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6810_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6810_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6818_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6826_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6842_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6842_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6842_15

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R364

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
                            (entry Q6330_2.valid)
                            (entry Q6330_3.valid))
                        (cond (Nat.ble i 2)
                            (entry Q6346_6.valid)
                            (entry Q6346_7.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q6354_8.valid)
                            (entry Q6378_6.valid))
                        (cond (Nat.ble i 6)
                            (entry Q6386_10.valid)
                            (cond (Nat.ble i 7)
                                (entry Q6458_2.valid)
                                (entry Q6458_3.valid)))))
                (cond (Nat.ble i 13)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q6458_4.valid)
                            (entry Q6538_4.valid))
                        (cond (Nat.ble i 11)
                            (entry Q6554_3.valid)
                            (cond (Nat.ble i 12)
                                (entry Q6554_4.valid)
                                (entry Q6570_5.valid))))
                    (cond (Nat.ble i 15)
                        (cond (Nat.ble i 14)
                            (entry Q6586_2.valid)
                            (entry Q6586_3.valid))
                        (cond (Nat.ble i 16)
                            (entry Q6586_4.valid)
                            (cond (Nat.ble i 17)
                                (entry Q6586_5.valid)
                                (entry Q6586_6.valid))))))
            (cond (Nat.ble i 27)
                (cond (Nat.ble i 22)
                    (cond (Nat.ble i 20)
                        (cond (Nat.ble i 19)
                            (entry Q6586_7.valid)
                            (entry Q6586_11.valid))
                        (cond (Nat.ble i 21)
                            (entry Q6586_12.valid)
                            (entry Q6586_13.valid)))
                    (cond (Nat.ble i 24)
                        (cond (Nat.ble i 23)
                            (entry Q6586_14.valid)
                            (entry Q6602_5.valid))
                        (cond (Nat.ble i 25)
                            (entry Q6618_4.valid)
                            (cond (Nat.ble i 26)
                                (entry Q6618_5.valid)
                                (entry Q6618_6.valid)))))
                (cond (Nat.ble i 32)
                    (cond (Nat.ble i 29)
                        (cond (Nat.ble i 28)
                            (entry Q6618_7.valid)
                            (entry Q6634_5.valid))
                        (cond (Nat.ble i 30)
                            (entry Q6634_7.valid)
                            (cond (Nat.ble i 31)
                                (entry Q6634_11.valid)
                                (entry Q6634_12.valid))))
                    (cond (Nat.ble i 34)
                        (cond (Nat.ble i 33)
                            (entry Q6634_13.valid)
                            (entry Q6650_3.valid))
                        (cond (Nat.ble i 35)
                            (entry Q6650_4.valid)
                            (cond (Nat.ble i 36)
                                (entry Q6650_5.valid)
                                (entry Q6650_6.valid)))))))
        (cond (Nat.ble i 56)
            (cond (Nat.ble i 46)
                (cond (Nat.ble i 41)
                    (cond (Nat.ble i 39)
                        (cond (Nat.ble i 38)
                            (entry Q6650_7.valid)
                            (entry Q6650_11.valid))
                        (cond (Nat.ble i 40)
                            (entry Q6650_12.valid)
                            (entry Q6650_13.valid)))
                    (cond (Nat.ble i 43)
                        (cond (Nat.ble i 42)
                            (entry Q6650_14.valid)
                            (entry Q6650_15.valid))
                        (cond (Nat.ble i 44)
                            (entry Q6658_7.valid)
                            (cond (Nat.ble i 45)
                                (entry Q6658_11.valid)
                                (entry Q6658_13.valid)))))
                (cond (Nat.ble i 51)
                    (cond (Nat.ble i 48)
                        (cond (Nat.ble i 47)
                            (entry Q6666_5.valid)
                            (entry Q6666_6.valid))
                        (cond (Nat.ble i 49)
                            (entry Q6666_7.valid)
                            (cond (Nat.ble i 50)
                                (entry Q6666_11.valid)
                                (entry Q6666_12.valid))))
                    (cond (Nat.ble i 53)
                        (cond (Nat.ble i 52)
                            (entry Q6666_13.valid)
                            (entry Q6682_4.valid))
                        (cond (Nat.ble i 54)
                            (entry Q6682_5.valid)
                            (cond (Nat.ble i 55)
                                (entry Q6682_6.valid)
                                (entry Q6682_7.valid))))))
            (cond (Nat.ble i 66)
                (cond (Nat.ble i 61)
                    (cond (Nat.ble i 58)
                        (cond (Nat.ble i 57)
                            (entry Q6682_8.valid)
                            (entry Q6682_11.valid))
                        (cond (Nat.ble i 59)
                            (entry Q6682_12.valid)
                            (cond (Nat.ble i 60)
                                (entry Q6682_13.valid)
                                (entry Q6714_2.valid))))
                    (cond (Nat.ble i 63)
                        (cond (Nat.ble i 62)
                            (entry Q6714_3.valid)
                            (entry Q6714_4.valid))
                        (cond (Nat.ble i 64)
                            (entry Q6714_15.valid)
                            (cond (Nat.ble i 65)
                                (entry Q6778_15.valid)
                                (entry Q6794_13.valid)))))
                (cond (Nat.ble i 71)
                    (cond (Nat.ble i 68)
                        (cond (Nat.ble i 67)
                            (entry Q6798_9.valid)
                            (entry Q6802_8.valid))
                        (cond (Nat.ble i 69)
                            (entry Q6810_13.valid)
                            (cond (Nat.ble i 70)
                                (entry Q6810_14.valid)
                                (entry Q6810_15.valid))))
                    (cond (Nat.ble i 73)
                        (cond (Nat.ble i 72)
                            (entry Q6818_9.valid)
                            (entry Q6826_13.valid))
                        (cond (Nat.ble i 74)
                            (entry Q6842_13.valid)
                            (cond (Nat.ble i 75)
                                (entry Q6842_14.valid)
                                (entry Q6842_15.valid))))))))

theorem valid : RowData.Span 23296 23360 := by
    apply RowData.certify (l := 23296) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R364

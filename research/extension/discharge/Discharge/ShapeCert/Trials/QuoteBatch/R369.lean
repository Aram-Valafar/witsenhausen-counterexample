import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6462_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6466_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6470_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6486_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6490_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6490_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6491_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6492_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6497_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_13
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6690_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6690_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6690_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6706_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6706_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6778_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6794_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6798_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6802_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6810_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6810_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6818_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6842_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6842_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_15

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R369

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
                            (entry Q6458_2.valid)
                            (entry Q6458_3.valid))
                        (cond (Nat.ble i 2)
                            (entry Q6462_9.valid)
                            (entry Q6466_10.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q6470_10.valid)
                            (entry Q6486_9.valid))
                        (cond (Nat.ble i 6)
                            (entry Q6490_3.valid)
                            (cond (Nat.ble i 7)
                                (entry Q6490_4.valid)
                                (entry Q6491_9.valid)))))
                (cond (Nat.ble i 13)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q6492_9.valid)
                            (entry Q6497_10.valid))
                        (cond (Nat.ble i 11)
                            (entry Q6586_2.valid)
                            (cond (Nat.ble i 12)
                                (entry Q6586_4.valid)
                                (entry Q6586_5.valid))))
                    (cond (Nat.ble i 15)
                        (cond (Nat.ble i 14)
                            (entry Q6586_14.valid)
                            (entry Q6586_15.valid))
                        (cond (Nat.ble i 16)
                            (entry Q6618_4.valid)
                            (cond (Nat.ble i 17)
                                (entry Q6634_5.valid)
                                (entry Q6634_7.valid))))))
            (cond (Nat.ble i 28)
                (cond (Nat.ble i 23)
                    (cond (Nat.ble i 20)
                        (cond (Nat.ble i 19)
                            (entry Q6650_3.valid)
                            (entry Q6650_4.valid))
                        (cond (Nat.ble i 21)
                            (entry Q6650_5.valid)
                            (cond (Nat.ble i 22)
                                (entry Q6650_11.valid)
                                (entry Q6650_12.valid))))
                    (cond (Nat.ble i 25)
                        (cond (Nat.ble i 24)
                            (entry Q6650_13.valid)
                            (entry Q6666_5.valid))
                        (cond (Nat.ble i 26)
                            (entry Q6666_6.valid)
                            (cond (Nat.ble i 27)
                                (entry Q6666_7.valid)
                                (entry Q6666_11.valid)))))
                (cond (Nat.ble i 33)
                    (cond (Nat.ble i 30)
                        (cond (Nat.ble i 29)
                            (entry Q6666_12.valid)
                            (entry Q6666_13.valid))
                        (cond (Nat.ble i 31)
                            (entry Q6682_4.valid)
                            (cond (Nat.ble i 32)
                                (entry Q6682_5.valid)
                                (entry Q6682_6.valid))))
                    (cond (Nat.ble i 35)
                        (cond (Nat.ble i 34)
                            (entry Q6682_7.valid)
                            (entry Q6682_8.valid))
                        (cond (Nat.ble i 36)
                            (entry Q6682_11.valid)
                            (cond (Nat.ble i 37)
                                (entry Q6682_12.valid)
                                (entry Q6682_13.valid)))))))
        (cond (Nat.ble i 57)
            (cond (Nat.ble i 47)
                (cond (Nat.ble i 42)
                    (cond (Nat.ble i 40)
                        (cond (Nat.ble i 39)
                            (entry Q6690_5.valid)
                            (entry Q6690_7.valid))
                        (cond (Nat.ble i 41)
                            (entry Q6690_11.valid)
                            (entry Q6698_5.valid)))
                    (cond (Nat.ble i 44)
                        (cond (Nat.ble i 43)
                            (entry Q6698_7.valid)
                            (entry Q6698_11.valid))
                        (cond (Nat.ble i 45)
                            (entry Q6698_12.valid)
                            (cond (Nat.ble i 46)
                                (entry Q6698_13.valid)
                                (entry Q6706_7.valid)))))
                (cond (Nat.ble i 52)
                    (cond (Nat.ble i 49)
                        (cond (Nat.ble i 48)
                            (entry Q6706_11.valid)
                            (entry Q6714_2.valid))
                        (cond (Nat.ble i 50)
                            (entry Q6714_3.valid)
                            (cond (Nat.ble i 51)
                                (entry Q6714_4.valid)
                                (entry Q6714_5.valid))))
                    (cond (Nat.ble i 54)
                        (cond (Nat.ble i 53)
                            (entry Q6714_6.valid)
                            (entry Q6714_7.valid))
                        (cond (Nat.ble i 55)
                            (entry Q6714_11.valid)
                            (cond (Nat.ble i 56)
                                (entry Q6714_12.valid)
                                (entry Q6714_13.valid))))))
            (cond (Nat.ble i 67)
                (cond (Nat.ble i 62)
                    (cond (Nat.ble i 59)
                        (cond (Nat.ble i 58)
                            (entry Q6714_14.valid)
                            (entry Q6730_4.valid))
                        (cond (Nat.ble i 60)
                            (entry Q6778_15.valid)
                            (cond (Nat.ble i 61)
                                (entry Q6794_13.valid)
                                (entry Q6798_9.valid))))
                    (cond (Nat.ble i 64)
                        (cond (Nat.ble i 63)
                            (entry Q6802_8.valid)
                            (entry Q6810_14.valid))
                        (cond (Nat.ble i 65)
                            (entry Q6810_15.valid)
                            (cond (Nat.ble i 66)
                                (entry Q6818_9.valid)
                                (entry Q6842_14.valid)))))
                (cond (Nat.ble i 72)
                    (cond (Nat.ble i 69)
                        (cond (Nat.ble i 68)
                            (entry Q6842_15.valid)
                            (entry Q6970_5.valid))
                        (cond (Nat.ble i 70)
                            (entry Q6970_6.valid)
                            (cond (Nat.ble i 71)
                                (entry Q6970_7.valid)
                                (entry Q6970_8.valid))))
                    (cond (Nat.ble i 74)
                        (cond (Nat.ble i 73)
                            (entry Q6970_11.valid)
                            (entry Q6970_12.valid))
                        (cond (Nat.ble i 75)
                            (entry Q6970_13.valid)
                            (cond (Nat.ble i 76)
                                (entry Q6970_14.valid)
                                (entry Q6970_15.valid))))))))

theorem valid : RowData.Span 23616 23680 := by
    apply RowData.certify (l := 23616) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R369

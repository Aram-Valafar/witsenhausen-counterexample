import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6503_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6505_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6506_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6509_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6510_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_13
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6722_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6722_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6722_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6722_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6722_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6726_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6726_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6733_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6733_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6734_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6734_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6734_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6734_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6735_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6738_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6738_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6738_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6738_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6738_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6742_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6746_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6778_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6778_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6794_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6798_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6802_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6810_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6810_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6818_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6842_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_15

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R372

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
                            (entry Q6503_9.valid)
                            (entry Q6505_9.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q6506_3.valid)
                            (entry Q6509_9.valid))
                        (cond (Nat.ble i 6)
                            (entry Q6510_9.valid)
                            (cond (Nat.ble i 7)
                                (entry Q6586_2.valid)
                                (entry Q6586_14.valid)))))
                (cond (Nat.ble i 13)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q6586_15.valid)
                            (entry Q6650_11.valid))
                        (cond (Nat.ble i 11)
                            (entry Q6650_12.valid)
                            (cond (Nat.ble i 12)
                                (entry Q6650_13.valid)
                                (entry Q6650_14.valid))))
                    (cond (Nat.ble i 15)
                        (cond (Nat.ble i 14)
                            (entry Q6682_4.valid)
                            (entry Q6682_5.valid))
                        (cond (Nat.ble i 16)
                            (entry Q6682_6.valid)
                            (cond (Nat.ble i 17)
                                (entry Q6682_7.valid)
                                (entry Q6682_8.valid))))))
            (cond (Nat.ble i 28)
                (cond (Nat.ble i 23)
                    (cond (Nat.ble i 20)
                        (cond (Nat.ble i 19)
                            (entry Q6682_11.valid)
                            (entry Q6682_12.valid))
                        (cond (Nat.ble i 21)
                            (entry Q6682_13.valid)
                            (cond (Nat.ble i 22)
                                (entry Q6698_5.valid)
                                (entry Q6698_7.valid))))
                    (cond (Nat.ble i 25)
                        (cond (Nat.ble i 24)
                            (entry Q6698_11.valid)
                            (entry Q6698_12.valid))
                        (cond (Nat.ble i 26)
                            (entry Q6698_13.valid)
                            (cond (Nat.ble i 27)
                                (entry Q6706_11.valid)
                                (entry Q6714_2.valid)))))
                (cond (Nat.ble i 33)
                    (cond (Nat.ble i 30)
                        (cond (Nat.ble i 29)
                            (entry Q6714_3.valid)
                            (entry Q6714_4.valid))
                        (cond (Nat.ble i 31)
                            (entry Q6714_5.valid)
                            (cond (Nat.ble i 32)
                                (entry Q6714_6.valid)
                                (entry Q6714_7.valid))))
                    (cond (Nat.ble i 35)
                        (cond (Nat.ble i 34)
                            (entry Q6714_11.valid)
                            (entry Q6714_12.valid))
                        (cond (Nat.ble i 36)
                            (entry Q6714_13.valid)
                            (cond (Nat.ble i 37)
                                (entry Q6714_14.valid)
                                (entry Q6714_15.valid)))))))
        (cond (Nat.ble i 58)
            (cond (Nat.ble i 48)
                (cond (Nat.ble i 43)
                    (cond (Nat.ble i 40)
                        (cond (Nat.ble i 39)
                            (entry Q6722_5.valid)
                            (entry Q6722_6.valid))
                        (cond (Nat.ble i 41)
                            (entry Q6722_7.valid)
                            (cond (Nat.ble i 42)
                                (entry Q6722_11.valid)
                                (entry Q6722_13.valid))))
                    (cond (Nat.ble i 45)
                        (cond (Nat.ble i 44)
                            (entry Q6726_7.valid)
                            (entry Q6726_11.valid))
                        (cond (Nat.ble i 46)
                            (entry Q6730_4.valid)
                            (cond (Nat.ble i 47)
                                (entry Q6730_5.valid)
                                (entry Q6730_6.valid)))))
                (cond (Nat.ble i 53)
                    (cond (Nat.ble i 50)
                        (cond (Nat.ble i 49)
                            (entry Q6730_7.valid)
                            (entry Q6730_8.valid))
                        (cond (Nat.ble i 51)
                            (entry Q6730_11.valid)
                            (cond (Nat.ble i 52)
                                (entry Q6730_12.valid)
                                (entry Q6730_13.valid))))
                    (cond (Nat.ble i 55)
                        (cond (Nat.ble i 54)
                            (entry Q6733_8.valid)
                            (entry Q6733_11.valid))
                        (cond (Nat.ble i 56)
                            (entry Q6734_5.valid)
                            (cond (Nat.ble i 57)
                                (entry Q6734_7.valid)
                                (entry Q6734_12.valid))))))
            (cond (Nat.ble i 68)
                (cond (Nat.ble i 63)
                    (cond (Nat.ble i 60)
                        (cond (Nat.ble i 59)
                            (entry Q6734_13.valid)
                            (entry Q6735_9.valid))
                        (cond (Nat.ble i 61)
                            (entry Q6738_5.valid)
                            (cond (Nat.ble i 62)
                                (entry Q6738_6.valid)
                                (entry Q6738_11.valid))))
                    (cond (Nat.ble i 65)
                        (cond (Nat.ble i 64)
                            (entry Q6738_12.valid)
                            (entry Q6738_13.valid))
                        (cond (Nat.ble i 66)
                            (entry Q6742_11.valid)
                            (cond (Nat.ble i 67)
                                (entry Q6746_5.valid)
                                (entry Q6778_3.valid)))))
                (cond (Nat.ble i 73)
                    (cond (Nat.ble i 70)
                        (cond (Nat.ble i 69)
                            (entry Q6778_4.valid)
                            (entry Q6794_13.valid))
                        (cond (Nat.ble i 71)
                            (entry Q6798_9.valid)
                            (cond (Nat.ble i 72)
                                (entry Q6802_8.valid)
                                (entry Q6810_14.valid))))
                    (cond (Nat.ble i 75)
                        (cond (Nat.ble i 74)
                            (entry Q6810_15.valid)
                            (entry Q6818_9.valid))
                        (cond (Nat.ble i 76)
                            (entry Q6842_15.valid)
                            (cond (Nat.ble i 77)
                                (entry Q6970_14.valid)
                                (entry Q6970_15.valid))))))))

theorem valid : RowData.Span 23808 23872 := by
    apply RowData.certify (l := 23808) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R372

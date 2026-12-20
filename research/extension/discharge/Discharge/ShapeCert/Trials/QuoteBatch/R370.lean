import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6486_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6488_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6490_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6491_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6492_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6497_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6498_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6499_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6634_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6706_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6706_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6706_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6706_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6706_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6706_13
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6778_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6794_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6798_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6802_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6810_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6810_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6818_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6842_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_15

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R370

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 32)
        (cond (Nat.ble i 15)
            (cond (Nat.ble i 7)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q6458_2.valid)
                            (entry Q6458_3.valid))
                        (cond (Nat.ble i 2)
                            (entry Q6486_9.valid)
                            (entry Q6488_9.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q6490_3.valid)
                            (entry Q6491_9.valid))
                        (cond (Nat.ble i 6)
                            (entry Q6492_9.valid)
                            (entry Q6497_10.valid))))
                (cond (Nat.ble i 11)
                    (cond (Nat.ble i 9)
                        (cond (Nat.ble i 8)
                            (entry Q6498_5.valid)
                            (entry Q6499_7.valid))
                        (cond (Nat.ble i 10)
                            (entry Q6586_2.valid)
                            (entry Q6586_13.valid)))
                    (cond (Nat.ble i 13)
                        (cond (Nat.ble i 12)
                            (entry Q6586_14.valid)
                            (entry Q6634_7.valid))
                        (cond (Nat.ble i 14)
                            (entry Q6650_3.valid)
                            (entry Q6650_4.valid)))))
            (cond (Nat.ble i 23)
                (cond (Nat.ble i 19)
                    (cond (Nat.ble i 17)
                        (cond (Nat.ble i 16)
                            (entry Q6650_5.valid)
                            (entry Q6650_11.valid))
                        (cond (Nat.ble i 18)
                            (entry Q6650_12.valid)
                            (entry Q6650_13.valid)))
                    (cond (Nat.ble i 21)
                        (cond (Nat.ble i 20)
                            (entry Q6650_14.valid)
                            (entry Q6666_5.valid))
                        (cond (Nat.ble i 22)
                            (entry Q6682_4.valid)
                            (entry Q6682_5.valid))))
                (cond (Nat.ble i 27)
                    (cond (Nat.ble i 25)
                        (cond (Nat.ble i 24)
                            (entry Q6682_6.valid)
                            (entry Q6682_7.valid))
                        (cond (Nat.ble i 26)
                            (entry Q6682_8.valid)
                            (entry Q6682_13.valid)))
                    (cond (Nat.ble i 29)
                        (cond (Nat.ble i 28)
                            (entry Q6698_5.valid)
                            (entry Q6698_7.valid))
                        (cond (Nat.ble i 30)
                            (entry Q6698_11.valid)
                            (cond (Nat.ble i 31)
                                (entry Q6698_12.valid)
                                (entry Q6698_13.valid)))))))
        (cond (Nat.ble i 49)
            (cond (Nat.ble i 40)
                (cond (Nat.ble i 36)
                    (cond (Nat.ble i 34)
                        (cond (Nat.ble i 33)
                            (entry Q6706_5.valid)
                            (entry Q6706_6.valid))
                        (cond (Nat.ble i 35)
                            (entry Q6706_7.valid)
                            (entry Q6706_11.valid)))
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q6706_12.valid)
                            (entry Q6706_13.valid))
                        (cond (Nat.ble i 39)
                            (entry Q6714_3.valid)
                            (entry Q6714_4.valid))))
                (cond (Nat.ble i 44)
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q6714_5.valid)
                            (entry Q6714_6.valid))
                        (cond (Nat.ble i 43)
                            (entry Q6714_7.valid)
                            (entry Q6714_11.valid)))
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q6714_12.valid)
                            (entry Q6714_13.valid))
                        (cond (Nat.ble i 47)
                            (entry Q6714_14.valid)
                            (cond (Nat.ble i 48)
                                (entry Q6714_15.valid)
                                (entry Q6730_4.valid))))))
            (cond (Nat.ble i 57)
                (cond (Nat.ble i 53)
                    (cond (Nat.ble i 51)
                        (cond (Nat.ble i 50)
                            (entry Q6730_5.valid)
                            (entry Q6730_6.valid))
                        (cond (Nat.ble i 52)
                            (entry Q6730_7.valid)
                            (entry Q6730_8.valid)))
                    (cond (Nat.ble i 55)
                        (cond (Nat.ble i 54)
                            (entry Q6730_11.valid)
                            (entry Q6730_12.valid))
                        (cond (Nat.ble i 56)
                            (entry Q6778_15.valid)
                            (entry Q6794_13.valid))))
                (cond (Nat.ble i 61)
                    (cond (Nat.ble i 59)
                        (cond (Nat.ble i 58)
                            (entry Q6798_9.valid)
                            (entry Q6802_8.valid))
                        (cond (Nat.ble i 60)
                            (entry Q6810_14.valid)
                            (entry Q6810_15.valid)))
                    (cond (Nat.ble i 63)
                        (cond (Nat.ble i 62)
                            (entry Q6818_9.valid)
                            (entry Q6842_15.valid))
                        (cond (Nat.ble i 64)
                            (entry Q6970_13.valid)
                            (cond (Nat.ble i 65)
                                (entry Q6970_14.valid)
                                (entry Q6970_15.valid))))))))

theorem valid : RowData.Span 23680 23744 := by
    apply RowData.certify (l := 23680) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R370

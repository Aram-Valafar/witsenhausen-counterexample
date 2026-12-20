import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6503_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6506_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6506_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6508_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6509_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6510_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6586_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_11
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6706_5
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6722_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6722_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6730_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6733_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6778_4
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

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R371

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 29)
        (cond (Nat.ble i 14)
            (cond (Nat.ble i 6)
                (cond (Nat.ble i 2)
                    (cond (Nat.ble i 0)
                        (entry Q6458_2.valid)
                        (cond (Nat.ble i 1)
                            (entry Q6458_3.valid)
                            (entry Q6503_9.valid)))
                    (cond (Nat.ble i 4)
                        (cond (Nat.ble i 3)
                            (entry Q6506_3.valid)
                            (entry Q6506_4.valid))
                        (cond (Nat.ble i 5)
                            (entry Q6508_10.valid)
                            (entry Q6509_9.valid))))
                (cond (Nat.ble i 10)
                    (cond (Nat.ble i 8)
                        (cond (Nat.ble i 7)
                            (entry Q6510_7.valid)
                            (entry Q6586_2.valid))
                        (cond (Nat.ble i 9)
                            (entry Q6586_14.valid)
                            (entry Q6650_11.valid)))
                    (cond (Nat.ble i 12)
                        (cond (Nat.ble i 11)
                            (entry Q6650_13.valid)
                            (entry Q6650_14.valid))
                        (cond (Nat.ble i 13)
                            (entry Q6682_4.valid)
                            (entry Q6682_5.valid)))))
            (cond (Nat.ble i 21)
                (cond (Nat.ble i 17)
                    (cond (Nat.ble i 15)
                        (entry Q6682_6.valid)
                        (cond (Nat.ble i 16)
                            (entry Q6682_7.valid)
                            (entry Q6682_8.valid)))
                    (cond (Nat.ble i 19)
                        (cond (Nat.ble i 18)
                            (entry Q6682_11.valid)
                            (entry Q6682_12.valid))
                        (cond (Nat.ble i 20)
                            (entry Q6682_13.valid)
                            (entry Q6698_5.valid))))
                (cond (Nat.ble i 25)
                    (cond (Nat.ble i 23)
                        (cond (Nat.ble i 22)
                            (entry Q6698_7.valid)
                            (entry Q6698_11.valid))
                        (cond (Nat.ble i 24)
                            (entry Q6698_12.valid)
                            (entry Q6698_13.valid)))
                    (cond (Nat.ble i 27)
                        (cond (Nat.ble i 26)
                            (entry Q6706_5.valid)
                            (entry Q6706_7.valid))
                        (cond (Nat.ble i 28)
                            (entry Q6706_11.valid)
                            (entry Q6714_2.valid))))))
        (cond (Nat.ble i 44)
            (cond (Nat.ble i 36)
                (cond (Nat.ble i 32)
                    (cond (Nat.ble i 30)
                        (entry Q6714_3.valid)
                        (cond (Nat.ble i 31)
                            (entry Q6714_4.valid)
                            (entry Q6714_5.valid)))
                    (cond (Nat.ble i 34)
                        (cond (Nat.ble i 33)
                            (entry Q6714_6.valid)
                            (entry Q6714_7.valid))
                        (cond (Nat.ble i 35)
                            (entry Q6714_11.valid)
                            (entry Q6714_12.valid))))
                (cond (Nat.ble i 40)
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q6714_13.valid)
                            (entry Q6714_14.valid))
                        (cond (Nat.ble i 39)
                            (entry Q6722_5.valid)
                            (entry Q6722_7.valid)))
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q6730_4.valid)
                            (entry Q6730_5.valid))
                        (cond (Nat.ble i 43)
                            (entry Q6730_6.valid)
                            (entry Q6730_7.valid)))))
            (cond (Nat.ble i 52)
                (cond (Nat.ble i 48)
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q6730_8.valid)
                            (entry Q6730_11.valid))
                        (cond (Nat.ble i 47)
                            (entry Q6730_12.valid)
                            (entry Q6733_8.valid)))
                    (cond (Nat.ble i 50)
                        (cond (Nat.ble i 49)
                            (entry Q6778_4.valid)
                            (entry Q6778_15.valid))
                        (cond (Nat.ble i 51)
                            (entry Q6794_13.valid)
                            (entry Q6798_9.valid))))
                (cond (Nat.ble i 56)
                    (cond (Nat.ble i 54)
                        (cond (Nat.ble i 53)
                            (entry Q6802_8.valid)
                            (entry Q6810_14.valid))
                        (cond (Nat.ble i 55)
                            (entry Q6810_15.valid)
                            (entry Q6818_9.valid)))
                    (cond (Nat.ble i 58)
                        (cond (Nat.ble i 57)
                            (entry Q6842_15.valid)
                            (entry Q6970_13.valid))
                        (cond (Nat.ble i 59)
                            (entry Q6970_14.valid)
                            (entry Q6970_15.valid)))))))

theorem valid : RowData.Span 23744 23808 := by
    apply RowData.certify (l := 23744) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R371

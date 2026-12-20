import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q6330_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6330_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6362_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6370_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6378_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6402_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6406_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6458_14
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6618_5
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6650_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6658_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6658_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6658_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6666_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6674_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q6682_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6698_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6714_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6778_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6794_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6802_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6810_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6810_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6810_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q6818_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6826_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6842_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q6842_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q6842_15

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R365

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 39)
        (cond (Nat.ble i 19)
            (cond (Nat.ble i 9)
                (cond (Nat.ble i 4)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q6330_2.valid)
                            (entry Q6330_3.valid))
                        (cond (Nat.ble i 2)
                            (entry Q6362_5.valid)
                            (cond (Nat.ble i 3)
                                (entry Q6370_8.valid)
                                (entry Q6378_6.valid))))
                    (cond (Nat.ble i 6)
                        (cond (Nat.ble i 5)
                            (entry Q6402_8.valid)
                            (entry Q6406_8.valid))
                        (cond (Nat.ble i 7)
                            (entry Q6458_2.valid)
                            (cond (Nat.ble i 8)
                                (entry Q6458_3.valid)
                                (entry Q6458_4.valid)))))
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 11)
                        (cond (Nat.ble i 10)
                            (entry Q6458_5.valid)
                            (entry Q6458_6.valid))
                        (cond (Nat.ble i 12)
                            (entry Q6458_7.valid)
                            (cond (Nat.ble i 13)
                                (entry Q6458_12.valid)
                                (entry Q6458_13.valid))))
                    (cond (Nat.ble i 16)
                        (cond (Nat.ble i 15)
                            (entry Q6458_14.valid)
                            (entry Q6554_3.valid))
                        (cond (Nat.ble i 17)
                            (entry Q6554_4.valid)
                            (cond (Nat.ble i 18)
                                (entry Q6570_5.valid)
                                (entry Q6586_2.valid))))))
            (cond (Nat.ble i 29)
                (cond (Nat.ble i 24)
                    (cond (Nat.ble i 21)
                        (cond (Nat.ble i 20)
                            (entry Q6586_3.valid)
                            (entry Q6586_4.valid))
                        (cond (Nat.ble i 22)
                            (entry Q6586_5.valid)
                            (cond (Nat.ble i 23)
                                (entry Q6586_6.valid)
                                (entry Q6586_7.valid))))
                    (cond (Nat.ble i 26)
                        (cond (Nat.ble i 25)
                            (entry Q6586_11.valid)
                            (entry Q6586_12.valid))
                        (cond (Nat.ble i 27)
                            (entry Q6586_13.valid)
                            (cond (Nat.ble i 28)
                                (entry Q6618_4.valid)
                                (entry Q6618_5.valid)))))
                (cond (Nat.ble i 34)
                    (cond (Nat.ble i 31)
                        (cond (Nat.ble i 30)
                            (entry Q6626_7.valid)
                            (entry Q6634_5.valid))
                        (cond (Nat.ble i 32)
                            (entry Q6634_7.valid)
                            (cond (Nat.ble i 33)
                                (entry Q6634_11.valid)
                                (entry Q6634_12.valid))))
                    (cond (Nat.ble i 36)
                        (cond (Nat.ble i 35)
                            (entry Q6634_13.valid)
                            (entry Q6650_3.valid))
                        (cond (Nat.ble i 37)
                            (entry Q6650_4.valid)
                            (cond (Nat.ble i 38)
                                (entry Q6650_5.valid)
                                (entry Q6650_6.valid)))))))
        (cond (Nat.ble i 59)
            (cond (Nat.ble i 49)
                (cond (Nat.ble i 44)
                    (cond (Nat.ble i 41)
                        (cond (Nat.ble i 40)
                            (entry Q6650_7.valid)
                            (entry Q6650_11.valid))
                        (cond (Nat.ble i 42)
                            (entry Q6650_12.valid)
                            (cond (Nat.ble i 43)
                                (entry Q6650_13.valid)
                                (entry Q6650_14.valid))))
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q6658_5.valid)
                            (entry Q6658_7.valid))
                        (cond (Nat.ble i 47)
                            (entry Q6658_11.valid)
                            (cond (Nat.ble i 48)
                                (entry Q6666_5.valid)
                                (entry Q6666_6.valid)))))
                (cond (Nat.ble i 54)
                    (cond (Nat.ble i 51)
                        (cond (Nat.ble i 50)
                            (entry Q6666_7.valid)
                            (entry Q6666_11.valid))
                        (cond (Nat.ble i 52)
                            (entry Q6666_12.valid)
                            (cond (Nat.ble i 53)
                                (entry Q6666_13.valid)
                                (entry Q6674_7.valid))))
                    (cond (Nat.ble i 56)
                        (cond (Nat.ble i 55)
                            (entry Q6682_4.valid)
                            (entry Q6682_5.valid))
                        (cond (Nat.ble i 57)
                            (entry Q6682_6.valid)
                            (cond (Nat.ble i 58)
                                (entry Q6682_7.valid)
                                (entry Q6682_8.valid))))))
            (cond (Nat.ble i 69)
                (cond (Nat.ble i 64)
                    (cond (Nat.ble i 61)
                        (cond (Nat.ble i 60)
                            (entry Q6682_11.valid)
                            (entry Q6682_12.valid))
                        (cond (Nat.ble i 62)
                            (entry Q6682_13.valid)
                            (cond (Nat.ble i 63)
                                (entry Q6698_5.valid)
                                (entry Q6714_2.valid))))
                    (cond (Nat.ble i 66)
                        (cond (Nat.ble i 65)
                            (entry Q6714_3.valid)
                            (entry Q6714_4.valid))
                        (cond (Nat.ble i 67)
                            (entry Q6714_5.valid)
                            (cond (Nat.ble i 68)
                                (entry Q6714_15.valid)
                                (entry Q6778_15.valid)))))
                (cond (Nat.ble i 74)
                    (cond (Nat.ble i 71)
                        (cond (Nat.ble i 70)
                            (entry Q6794_13.valid)
                            (entry Q6802_8.valid))
                        (cond (Nat.ble i 72)
                            (entry Q6810_13.valid)
                            (cond (Nat.ble i 73)
                                (entry Q6810_14.valid)
                                (entry Q6810_15.valid))))
                    (cond (Nat.ble i 76)
                        (cond (Nat.ble i 75)
                            (entry Q6818_9.valid)
                            (entry Q6826_13.valid))
                        (cond (Nat.ble i 77)
                            (entry Q6842_13.valid)
                            (cond (Nat.ble i 78)
                                (entry Q6842_14.valid)
                                (entry Q6842_15.valid))))))))

theorem valid : RowData.Span 23360 23424 := by
    apply RowData.certify (l := 23360) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R365

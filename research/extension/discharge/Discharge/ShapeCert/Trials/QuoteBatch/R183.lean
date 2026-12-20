import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q4538_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4538_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4666_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4666_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4794_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5038_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5058_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5062_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5066_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5066_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5066_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5066_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5066_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5066_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5074_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5074_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5090_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5090_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5090_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5090_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5098_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5098_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5098_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5098_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5098_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5098_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5106_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5106_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5106_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5106_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5106_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5114_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5114_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5114_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5114_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5114_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5114_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5114_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5114_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5118_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5122_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5122_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5126_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5130_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5130_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5134_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5305_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5309_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5373_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5375_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5378_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R183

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
                            (entry Q4538_3.valid)
                            (entry Q4538_4.valid))
                        (cond (Nat.ble i 2)
                            (entry Q4666_3.valid)
                            (entry Q4666_4.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q4794_3.valid)
                            (entry Q4922_2.valid))
                        (cond (Nat.ble i 6)
                            (entry Q4922_3.valid)
                            (cond (Nat.ble i 7)
                                (entry Q4922_13.valid)
                                (entry Q4922_14.valid)))))
                (cond (Nat.ble i 13)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q5038_10.valid)
                            (entry Q5050_7.valid))
                        (cond (Nat.ble i 11)
                            (entry Q5050_8.valid)
                            (cond (Nat.ble i 12)
                                (entry Q5050_12.valid)
                                (entry Q5050_13.valid))))
                    (cond (Nat.ble i 15)
                        (cond (Nat.ble i 14)
                            (entry Q5050_14.valid)
                            (entry Q5050_15.valid))
                        (cond (Nat.ble i 16)
                            (entry Q5058_10.valid)
                            (cond (Nat.ble i 17)
                                (entry Q5062_8.valid)
                                (entry Q5066_6.valid))))))
            (cond (Nat.ble i 28)
                (cond (Nat.ble i 23)
                    (cond (Nat.ble i 20)
                        (cond (Nat.ble i 19)
                            (entry Q5066_7.valid)
                            (entry Q5066_8.valid))
                        (cond (Nat.ble i 21)
                            (entry Q5066_10.valid)
                            (cond (Nat.ble i 22)
                                (entry Q5066_11.valid)
                                (entry Q5066_12.valid))))
                    (cond (Nat.ble i 25)
                        (cond (Nat.ble i 24)
                            (entry Q5074_8.valid)
                            (entry Q5074_9.valid))
                        (cond (Nat.ble i 26)
                            (entry Q5082_5.valid)
                            (cond (Nat.ble i 27)
                                (entry Q5082_6.valid)
                                (entry Q5082_7.valid)))))
                (cond (Nat.ble i 33)
                    (cond (Nat.ble i 30)
                        (cond (Nat.ble i 29)
                            (entry Q5082_8.valid)
                            (entry Q5082_9.valid))
                        (cond (Nat.ble i 31)
                            (entry Q5082_11.valid)
                            (cond (Nat.ble i 32)
                                (entry Q5082_12.valid)
                                (entry Q5082_13.valid))))
                    (cond (Nat.ble i 35)
                        (cond (Nat.ble i 34)
                            (entry Q5090_7.valid)
                            (entry Q5090_9.valid))
                        (cond (Nat.ble i 36)
                            (entry Q5090_11.valid)
                            (cond (Nat.ble i 37)
                                (entry Q5090_12.valid)
                                (entry Q5098_6.valid)))))))
        (cond (Nat.ble i 58)
            (cond (Nat.ble i 48)
                (cond (Nat.ble i 43)
                    (cond (Nat.ble i 40)
                        (cond (Nat.ble i 39)
                            (entry Q5098_7.valid)
                            (entry Q5098_9.valid))
                        (cond (Nat.ble i 41)
                            (entry Q5098_11.valid)
                            (cond (Nat.ble i 42)
                                (entry Q5098_12.valid)
                                (entry Q5098_13.valid))))
                    (cond (Nat.ble i 45)
                        (cond (Nat.ble i 44)
                            (entry Q5106_6.valid)
                            (entry Q5106_7.valid))
                        (cond (Nat.ble i 46)
                            (entry Q5106_9.valid)
                            (cond (Nat.ble i 47)
                                (entry Q5106_11.valid)
                                (entry Q5106_12.valid)))))
                (cond (Nat.ble i 53)
                    (cond (Nat.ble i 50)
                        (cond (Nat.ble i 49)
                            (entry Q5114_5.valid)
                            (entry Q5114_6.valid))
                        (cond (Nat.ble i 51)
                            (entry Q5114_7.valid)
                            (cond (Nat.ble i 52)
                                (entry Q5114_8.valid)
                                (entry Q5114_10.valid))))
                    (cond (Nat.ble i 55)
                        (cond (Nat.ble i 54)
                            (entry Q5114_11.valid)
                            (entry Q5114_12.valid))
                        (cond (Nat.ble i 56)
                            (entry Q5114_13.valid)
                            (cond (Nat.ble i 57)
                                (entry Q5118_9.valid)
                                (entry Q5122_8.valid))))))
            (cond (Nat.ble i 68)
                (cond (Nat.ble i 63)
                    (cond (Nat.ble i 60)
                        (cond (Nat.ble i 59)
                            (entry Q5122_10.valid)
                            (entry Q5126_10.valid))
                        (cond (Nat.ble i 61)
                            (entry Q5130_12.valid)
                            (cond (Nat.ble i 62)
                                (entry Q5130_13.valid)
                                (entry Q5134_10.valid))))
                    (cond (Nat.ble i 65)
                        (cond (Nat.ble i 64)
                            (entry Q5178_4.valid)
                            (entry Q5178_12.valid))
                        (cond (Nat.ble i 66)
                            (entry Q5178_15.valid)
                            (cond (Nat.ble i 67)
                                (entry Q5305_9.valid)
                                (entry Q5306_2.valid)))))
                (cond (Nat.ble i 73)
                    (cond (Nat.ble i 70)
                        (cond (Nat.ble i 69)
                            (entry Q5306_3.valid)
                            (entry Q5306_4.valid))
                        (cond (Nat.ble i 71)
                            (entry Q5306_14.valid)
                            (cond (Nat.ble i 72)
                                (entry Q5306_15.valid)
                                (entry Q5309_8.valid))))
                    (cond (Nat.ble i 75)
                        (cond (Nat.ble i 74)
                            (entry Q5373_10.valid)
                            (entry Q5375_7.valid))
                        (cond (Nat.ble i 76)
                            (entry Q5378_7.valid)
                            (cond (Nat.ble i 77)
                                (entry Q5434_3.valid)
                                (entry Q5434_14.valid))))))))

theorem valid : RowData.Span 11712 11776 := by
    apply RowData.certify (l := 11712) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R183

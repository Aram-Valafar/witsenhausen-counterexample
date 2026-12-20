import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q4538_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4538_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q4666_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4794_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5046_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5046_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5054_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5054_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5058_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5058_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5062_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5066_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5066_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5066_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5066_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5066_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5066_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5066_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5074_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5074_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5074_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5074_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5074_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5082_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5090_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5090_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5090_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5090_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5098_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5098_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5098_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5098_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5098_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5098_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5106_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5114_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5114_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5114_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5114_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5114_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5114_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5118_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5305_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5307_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5309_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5369_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5371_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5373_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R182

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 41)
        (cond (Nat.ble i 20)
            (cond (Nat.ble i 9)
                (cond (Nat.ble i 4)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q4538_3.valid)
                            (entry Q4538_4.valid))
                        (cond (Nat.ble i 2)
                            (entry Q4666_3.valid)
                            (cond (Nat.ble i 3)
                                (entry Q4794_3.valid)
                                (entry Q4922_2.valid))))
                    (cond (Nat.ble i 6)
                        (cond (Nat.ble i 5)
                            (entry Q4922_3.valid)
                            (entry Q4922_13.valid))
                        (cond (Nat.ble i 7)
                            (entry Q4922_14.valid)
                            (cond (Nat.ble i 8)
                                (entry Q5046_8.valid)
                                (entry Q5046_10.valid)))))
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 11)
                        (cond (Nat.ble i 10)
                            (entry Q5050_2.valid)
                            (entry Q5050_3.valid))
                        (cond (Nat.ble i 12)
                            (entry Q5050_4.valid)
                            (cond (Nat.ble i 13)
                                (entry Q5050_5.valid)
                                (entry Q5050_6.valid))))
                    (cond (Nat.ble i 17)
                        (cond (Nat.ble i 15)
                            (entry Q5050_7.valid)
                            (cond (Nat.ble i 16)
                                (entry Q5050_8.valid)
                                (entry Q5050_10.valid)))
                        (cond (Nat.ble i 18)
                            (entry Q5050_11.valid)
                            (cond (Nat.ble i 19)
                                (entry Q5050_12.valid)
                                (entry Q5050_13.valid))))))
            (cond (Nat.ble i 30)
                (cond (Nat.ble i 25)
                    (cond (Nat.ble i 22)
                        (cond (Nat.ble i 21)
                            (entry Q5050_14.valid)
                            (entry Q5054_8.valid))
                        (cond (Nat.ble i 23)
                            (entry Q5054_10.valid)
                            (cond (Nat.ble i 24)
                                (entry Q5058_8.valid)
                                (entry Q5058_10.valid))))
                    (cond (Nat.ble i 27)
                        (cond (Nat.ble i 26)
                            (entry Q5062_8.valid)
                            (entry Q5066_6.valid))
                        (cond (Nat.ble i 28)
                            (entry Q5066_7.valid)
                            (cond (Nat.ble i 29)
                                (entry Q5066_8.valid)
                                (entry Q5066_9.valid)))))
                (cond (Nat.ble i 35)
                    (cond (Nat.ble i 32)
                        (cond (Nat.ble i 31)
                            (entry Q5066_10.valid)
                            (entry Q5066_11.valid))
                        (cond (Nat.ble i 33)
                            (entry Q5066_12.valid)
                            (cond (Nat.ble i 34)
                                (entry Q5074_6.valid)
                                (entry Q5074_7.valid))))
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 36)
                            (entry Q5074_8.valid)
                            (cond (Nat.ble i 37)
                                (entry Q5074_9.valid)
                                (entry Q5074_11.valid)))
                        (cond (Nat.ble i 39)
                            (entry Q5082_5.valid)
                            (cond (Nat.ble i 40)
                                (entry Q5082_6.valid)
                                (entry Q5082_7.valid)))))))
        (cond (Nat.ble i 62)
            (cond (Nat.ble i 51)
                (cond (Nat.ble i 46)
                    (cond (Nat.ble i 43)
                        (cond (Nat.ble i 42)
                            (entry Q5082_8.valid)
                            (entry Q5082_9.valid))
                        (cond (Nat.ble i 44)
                            (entry Q5082_11.valid)
                            (cond (Nat.ble i 45)
                                (entry Q5082_12.valid)
                                (entry Q5082_13.valid))))
                    (cond (Nat.ble i 48)
                        (cond (Nat.ble i 47)
                            (entry Q5090_6.valid)
                            (entry Q5090_7.valid))
                        (cond (Nat.ble i 49)
                            (entry Q5090_9.valid)
                            (cond (Nat.ble i 50)
                                (entry Q5090_11.valid)
                                (entry Q5098_6.valid)))))
                (cond (Nat.ble i 56)
                    (cond (Nat.ble i 53)
                        (cond (Nat.ble i 52)
                            (entry Q5098_7.valid)
                            (entry Q5098_9.valid))
                        (cond (Nat.ble i 54)
                            (entry Q5098_11.valid)
                            (cond (Nat.ble i 55)
                                (entry Q5098_12.valid)
                                (entry Q5098_13.valid))))
                    (cond (Nat.ble i 59)
                        (cond (Nat.ble i 57)
                            (entry Q5106_9.valid)
                            (cond (Nat.ble i 58)
                                (entry Q5114_5.valid)
                                (entry Q5114_6.valid)))
                        (cond (Nat.ble i 60)
                            (entry Q5114_10.valid)
                            (cond (Nat.ble i 61)
                                (entry Q5114_11.valid)
                                (entry Q5114_12.valid))))))
            (cond (Nat.ble i 73)
                (cond (Nat.ble i 67)
                    (cond (Nat.ble i 64)
                        (cond (Nat.ble i 63)
                            (entry Q5114_13.valid)
                            (entry Q5118_9.valid))
                        (cond (Nat.ble i 65)
                            (entry Q5178_4.valid)
                            (cond (Nat.ble i 66)
                                (entry Q5178_5.valid)
                                (entry Q5178_6.valid))))
                    (cond (Nat.ble i 70)
                        (cond (Nat.ble i 68)
                            (entry Q5178_7.valid)
                            (cond (Nat.ble i 69)
                                (entry Q5178_11.valid)
                                (entry Q5178_15.valid)))
                        (cond (Nat.ble i 71)
                            (entry Q5305_9.valid)
                            (cond (Nat.ble i 72)
                                (entry Q5306_2.valid)
                                (entry Q5306_3.valid)))))
                (cond (Nat.ble i 78)
                    (cond (Nat.ble i 75)
                        (cond (Nat.ble i 74)
                            (entry Q5306_4.valid)
                            (entry Q5306_14.valid))
                        (cond (Nat.ble i 76)
                            (entry Q5306_15.valid)
                            (cond (Nat.ble i 77)
                                (entry Q5307_8.valid)
                                (entry Q5309_8.valid))))
                    (cond (Nat.ble i 81)
                        (cond (Nat.ble i 79)
                            (entry Q5369_9.valid)
                            (cond (Nat.ble i 80)
                                (entry Q5370_5.valid)
                                (entry Q5371_9.valid)))
                        (cond (Nat.ble i 82)
                            (entry Q5373_10.valid)
                            (cond (Nat.ble i 83)
                                (entry Q5434_3.valid)
                                (entry Q5434_14.valid))))))))

theorem valid : RowData.Span 11648 11712 := by
    apply RowData.certify (l := 11648) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R182

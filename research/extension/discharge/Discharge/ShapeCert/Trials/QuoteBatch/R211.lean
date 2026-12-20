import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q4922_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5046_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5050_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5054_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5178_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5338_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5338_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5354_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5354_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5354_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5354_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5357_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5358_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5358_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5358_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5358_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5362_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5362_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5362_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5362_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5362_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5362_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5362_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5362_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5364_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5364_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5366_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5366_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5366_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5366_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5368_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5369_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5369_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5370_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5371_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5373_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5375_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5378_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5438_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5442_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5446_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5482_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5490_10

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R211

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 34)
        (cond (Nat.ble i 16)
            (cond (Nat.ble i 7)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q4922_3.valid)
                            (entry Q4922_4.valid))
                        (cond (Nat.ble i 2)
                            (entry Q5046_8.valid)
                            (entry Q5050_2.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q5050_3.valid)
                            (entry Q5050_4.valid))
                        (cond (Nat.ble i 6)
                            (entry Q5054_8.valid)
                            (entry Q5178_3.valid))))
                (cond (Nat.ble i 11)
                    (cond (Nat.ble i 9)
                        (cond (Nat.ble i 8)
                            (entry Q5306_2.valid)
                            (entry Q5306_3.valid))
                        (cond (Nat.ble i 10)
                            (entry Q5306_4.valid)
                            (entry Q5306_12.valid)))
                    (cond (Nat.ble i 13)
                        (cond (Nat.ble i 12)
                            (entry Q5306_13.valid)
                            (entry Q5306_14.valid))
                        (cond (Nat.ble i 14)
                            (entry Q5306_15.valid)
                            (cond (Nat.ble i 15)
                                (entry Q5338_12.valid)
                                (entry Q5338_13.valid))))))
            (cond (Nat.ble i 25)
                (cond (Nat.ble i 20)
                    (cond (Nat.ble i 18)
                        (cond (Nat.ble i 17)
                            (entry Q5354_5.valid)
                            (entry Q5354_6.valid))
                        (cond (Nat.ble i 19)
                            (entry Q5354_11.valid)
                            (entry Q5354_13.valid)))
                    (cond (Nat.ble i 22)
                        (cond (Nat.ble i 21)
                            (entry Q5357_8.valid)
                            (entry Q5358_7.valid))
                        (cond (Nat.ble i 23)
                            (entry Q5358_9.valid)
                            (cond (Nat.ble i 24)
                                (entry Q5358_11.valid)
                                (entry Q5358_12.valid)))))
                (cond (Nat.ble i 29)
                    (cond (Nat.ble i 27)
                        (cond (Nat.ble i 26)
                            (entry Q5362_5.valid)
                            (entry Q5362_6.valid))
                        (cond (Nat.ble i 28)
                            (entry Q5362_7.valid)
                            (entry Q5362_8.valid)))
                    (cond (Nat.ble i 31)
                        (cond (Nat.ble i 30)
                            (entry Q5362_10.valid)
                            (entry Q5362_11.valid))
                        (cond (Nat.ble i 32)
                            (entry Q5362_12.valid)
                            (cond (Nat.ble i 33)
                                (entry Q5362_13.valid)
                                (entry Q5364_8.valid)))))))
        (cond (Nat.ble i 51)
            (cond (Nat.ble i 42)
                (cond (Nat.ble i 38)
                    (cond (Nat.ble i 36)
                        (cond (Nat.ble i 35)
                            (entry Q5364_10.valid)
                            (entry Q5366_7.valid))
                        (cond (Nat.ble i 37)
                            (entry Q5366_8.valid)
                            (entry Q5366_11.valid)))
                    (cond (Nat.ble i 40)
                        (cond (Nat.ble i 39)
                            (entry Q5366_12.valid)
                            (entry Q5368_8.valid))
                        (cond (Nat.ble i 41)
                            (entry Q5369_9.valid)
                            (entry Q5369_10.valid))))
                (cond (Nat.ble i 46)
                    (cond (Nat.ble i 44)
                        (cond (Nat.ble i 43)
                            (entry Q5370_5.valid)
                            (entry Q5370_6.valid))
                        (cond (Nat.ble i 45)
                            (entry Q5370_7.valid)
                            (entry Q5370_9.valid)))
                    (cond (Nat.ble i 48)
                        (cond (Nat.ble i 47)
                            (entry Q5370_10.valid)
                            (entry Q5370_11.valid))
                        (cond (Nat.ble i 49)
                            (entry Q5370_12.valid)
                            (cond (Nat.ble i 50)
                                (entry Q5370_13.valid)
                                (entry Q5371_9.valid))))))
            (cond (Nat.ble i 60)
                (cond (Nat.ble i 55)
                    (cond (Nat.ble i 53)
                        (cond (Nat.ble i 52)
                            (entry Q5373_10.valid)
                            (entry Q5375_7.valid))
                        (cond (Nat.ble i 54)
                            (entry Q5378_12.valid)
                            (entry Q5434_3.valid)))
                    (cond (Nat.ble i 57)
                        (cond (Nat.ble i 56)
                            (entry Q5434_4.valid)
                            (entry Q5434_5.valid))
                        (cond (Nat.ble i 58)
                            (entry Q5434_6.valid)
                            (cond (Nat.ble i 59)
                                (entry Q5434_7.valid)
                                (entry Q5434_11.valid)))))
                (cond (Nat.ble i 64)
                    (cond (Nat.ble i 62)
                        (cond (Nat.ble i 61)
                            (entry Q5434_12.valid)
                            (entry Q5434_13.valid))
                        (cond (Nat.ble i 63)
                            (entry Q5434_14.valid)
                            (entry Q5434_15.valid)))
                    (cond (Nat.ble i 66)
                        (cond (Nat.ble i 65)
                            (entry Q5438_8.valid)
                            (entry Q5442_9.valid))
                        (cond (Nat.ble i 67)
                            (entry Q5446_9.valid)
                            (cond (Nat.ble i 68)
                                (entry Q5482_5.valid)
                                (entry Q5490_10.valid))))))))

theorem valid : RowData.Span 13504 13568 := by
    apply RowData.certify (l := 13504) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R211

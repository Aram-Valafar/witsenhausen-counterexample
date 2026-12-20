import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5594_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5602_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5650_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5650_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5662_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5662_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5666_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5666_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5666_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5666_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5666_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5670_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5670_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5678_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5682_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5698_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5706_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5722_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5738_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5746_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5750_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5752_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5754_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5820_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5822_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5823_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5825_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5826_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5827_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5829_9

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R250

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 36)
        (cond (Nat.ble i 17)
            (cond (Nat.ble i 8)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q5434_2.valid)
                            (entry Q5434_3.valid))
                        (cond (Nat.ble i 2)
                            (entry Q5562_2.valid)
                            (entry Q5562_3.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q5562_4.valid)
                            (entry Q5562_5.valid))
                        (cond (Nat.ble i 6)
                            (entry Q5562_14.valid)
                            (cond (Nat.ble i 7)
                                (entry Q5594_5.valid)
                                (entry Q5602_8.valid)))))
                (cond (Nat.ble i 12)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q5610_5.valid)
                            (entry Q5626_7.valid))
                        (cond (Nat.ble i 11)
                            (entry Q5626_11.valid)
                            (entry Q5626_12.valid)))
                    (cond (Nat.ble i 14)
                        (cond (Nat.ble i 13)
                            (entry Q5642_7.valid)
                            (entry Q5642_12.valid))
                        (cond (Nat.ble i 15)
                            (entry Q5642_13.valid)
                            (cond (Nat.ble i 16)
                                (entry Q5650_8.valid)
                                (entry Q5650_10.valid))))))
            (cond (Nat.ble i 26)
                (cond (Nat.ble i 21)
                    (cond (Nat.ble i 19)
                        (cond (Nat.ble i 18)
                            (entry Q5658_5.valid)
                            (entry Q5658_6.valid))
                        (cond (Nat.ble i 20)
                            (entry Q5658_7.valid)
                            (entry Q5658_8.valid)))
                    (cond (Nat.ble i 23)
                        (cond (Nat.ble i 22)
                            (entry Q5658_10.valid)
                            (entry Q5658_11.valid))
                        (cond (Nat.ble i 24)
                            (entry Q5658_12.valid)
                            (cond (Nat.ble i 25)
                                (entry Q5658_13.valid)
                                (entry Q5662_7.valid)))))
                (cond (Nat.ble i 31)
                    (cond (Nat.ble i 28)
                        (cond (Nat.ble i 27)
                            (entry Q5662_11.valid)
                            (entry Q5666_6.valid))
                        (cond (Nat.ble i 29)
                            (entry Q5666_7.valid)
                            (cond (Nat.ble i 30)
                                (entry Q5666_10.valid)
                                (entry Q5666_11.valid))))
                    (cond (Nat.ble i 33)
                        (cond (Nat.ble i 32)
                            (entry Q5666_12.valid)
                            (entry Q5670_7.valid))
                        (cond (Nat.ble i 34)
                            (entry Q5670_11.valid)
                            (cond (Nat.ble i 35)
                                (entry Q5674_5.valid)
                                (entry Q5674_6.valid)))))))
        (cond (Nat.ble i 55)
            (cond (Nat.ble i 45)
                (cond (Nat.ble i 40)
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q5674_7.valid)
                            (entry Q5674_8.valid))
                        (cond (Nat.ble i 39)
                            (entry Q5674_11.valid)
                            (entry Q5674_12.valid)))
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q5674_13.valid)
                            (entry Q5678_7.valid))
                        (cond (Nat.ble i 43)
                            (entry Q5682_10.valid)
                            (cond (Nat.ble i 44)
                                (entry Q5690_2.valid)
                                (entry Q5690_3.valid)))))
                (cond (Nat.ble i 50)
                    (cond (Nat.ble i 47)
                        (cond (Nat.ble i 46)
                            (entry Q5690_4.valid)
                            (entry Q5690_5.valid))
                        (cond (Nat.ble i 48)
                            (entry Q5690_6.valid)
                            (cond (Nat.ble i 49)
                                (entry Q5690_7.valid)
                                (entry Q5690_10.valid))))
                    (cond (Nat.ble i 52)
                        (cond (Nat.ble i 51)
                            (entry Q5690_11.valid)
                            (entry Q5690_12.valid))
                        (cond (Nat.ble i 53)
                            (entry Q5690_13.valid)
                            (cond (Nat.ble i 54)
                                (entry Q5690_14.valid)
                                (entry Q5690_15.valid))))))
            (cond (Nat.ble i 64)
                (cond (Nat.ble i 59)
                    (cond (Nat.ble i 57)
                        (cond (Nat.ble i 56)
                            (entry Q5698_10.valid)
                            (entry Q5706_13.valid))
                        (cond (Nat.ble i 58)
                            (entry Q5722_13.valid)
                            (entry Q5738_5.valid)))
                    (cond (Nat.ble i 61)
                        (cond (Nat.ble i 60)
                            (entry Q5746_10.valid)
                            (entry Q5750_9.valid))
                        (cond (Nat.ble i 62)
                            (entry Q5752_9.valid)
                            (cond (Nat.ble i 63)
                                (entry Q5754_4.valid)
                                (entry Q5818_3.valid)))))
                (cond (Nat.ble i 69)
                    (cond (Nat.ble i 66)
                        (cond (Nat.ble i 65)
                            (entry Q5818_4.valid)
                            (entry Q5818_14.valid))
                        (cond (Nat.ble i 67)
                            (entry Q5818_15.valid)
                            (cond (Nat.ble i 68)
                                (entry Q5820_10.valid)
                                (entry Q5822_9.valid))))
                    (cond (Nat.ble i 71)
                        (cond (Nat.ble i 70)
                            (entry Q5823_10.valid)
                            (entry Q5825_12.valid))
                        (cond (Nat.ble i 72)
                            (entry Q5826_13.valid)
                            (cond (Nat.ble i 73)
                                (entry Q5827_12.valid)
                                (entry Q5829_9.valid))))))))

theorem valid : RowData.Span 16000 16064 := by
    apply RowData.certify (l := 16000) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R250

import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5490_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5498_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5506_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5650_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_13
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q5698_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5698_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5702_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5702_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5706_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5706_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5706_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5706_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5706_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5706_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5710_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5710_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5714_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5714_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5718_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5722_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5722_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5722_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5722_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5722_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5722_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5722_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5746_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5750_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5752_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5754_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5754_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5756_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5798_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5799_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5802_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5803_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5805_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5806_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5810_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5811_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5813_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5815_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5816_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5820_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5822_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5823_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5858_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5863_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5866_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5874_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5946_14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R254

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
                            (entry Q5434_3.valid)
                            (entry Q5490_10.valid))
                        (cond (Nat.ble i 2)
                            (entry Q5498_3.valid)
                            (cond (Nat.ble i 3)
                                (entry Q5506_10.valid)
                                (entry Q5514_5.valid))))
                    (cond (Nat.ble i 6)
                        (cond (Nat.ble i 5)
                            (entry Q5562_2.valid)
                            (entry Q5562_3.valid))
                        (cond (Nat.ble i 7)
                            (entry Q5562_4.valid)
                            (cond (Nat.ble i 8)
                                (entry Q5562_5.valid)
                                (entry Q5562_6.valid)))))
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 11)
                        (cond (Nat.ble i 10)
                            (entry Q5562_7.valid)
                            (entry Q5562_11.valid))
                        (cond (Nat.ble i 12)
                            (entry Q5562_12.valid)
                            (cond (Nat.ble i 13)
                                (entry Q5562_13.valid)
                                (entry Q5642_5.valid))))
                    (cond (Nat.ble i 17)
                        (cond (Nat.ble i 15)
                            (entry Q5642_6.valid)
                            (cond (Nat.ble i 16)
                                (entry Q5650_8.valid)
                                (entry Q5658_5.valid)))
                        (cond (Nat.ble i 18)
                            (entry Q5674_12.valid)
                            (cond (Nat.ble i 19)
                                (entry Q5674_13.valid)
                                (entry Q5682_10.valid))))))
            (cond (Nat.ble i 30)
                (cond (Nat.ble i 25)
                    (cond (Nat.ble i 22)
                        (cond (Nat.ble i 21)
                            (entry Q5690_2.valid)
                            (entry Q5690_3.valid))
                        (cond (Nat.ble i 23)
                            (entry Q5690_4.valid)
                            (cond (Nat.ble i 24)
                                (entry Q5690_5.valid)
                                (entry Q5690_6.valid))))
                    (cond (Nat.ble i 27)
                        (cond (Nat.ble i 26)
                            (entry Q5690_7.valid)
                            (entry Q5690_10.valid))
                        (cond (Nat.ble i 28)
                            (entry Q5690_11.valid)
                            (cond (Nat.ble i 29)
                                (entry Q5690_12.valid)
                                (entry Q5690_13.valid)))))
                (cond (Nat.ble i 35)
                    (cond (Nat.ble i 32)
                        (cond (Nat.ble i 31)
                            (entry Q5690_14.valid)
                            (entry Q5690_15.valid))
                        (cond (Nat.ble i 33)
                            (entry Q5698_7.valid)
                            (cond (Nat.ble i 34)
                                (entry Q5698_10.valid)
                                (entry Q5702_7.valid))))
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 36)
                            (entry Q5702_11.valid)
                            (cond (Nat.ble i 37)
                                (entry Q5706_5.valid)
                                (entry Q5706_6.valid)))
                        (cond (Nat.ble i 39)
                            (entry Q5706_7.valid)
                            (cond (Nat.ble i 40)
                                (entry Q5706_11.valid)
                                (entry Q5706_12.valid)))))))
        (cond (Nat.ble i 62)
            (cond (Nat.ble i 51)
                (cond (Nat.ble i 46)
                    (cond (Nat.ble i 43)
                        (cond (Nat.ble i 42)
                            (entry Q5706_13.valid)
                            (entry Q5710_7.valid))
                        (cond (Nat.ble i 44)
                            (entry Q5710_11.valid)
                            (cond (Nat.ble i 45)
                                (entry Q5714_7.valid)
                                (entry Q5714_11.valid))))
                    (cond (Nat.ble i 48)
                        (cond (Nat.ble i 47)
                            (entry Q5718_11.valid)
                            (entry Q5722_5.valid))
                        (cond (Nat.ble i 49)
                            (entry Q5722_6.valid)
                            (cond (Nat.ble i 50)
                                (entry Q5722_7.valid)
                                (entry Q5722_9.valid)))))
                (cond (Nat.ble i 56)
                    (cond (Nat.ble i 53)
                        (cond (Nat.ble i 52)
                            (entry Q5722_11.valid)
                            (entry Q5722_12.valid))
                        (cond (Nat.ble i 54)
                            (entry Q5722_13.valid)
                            (cond (Nat.ble i 55)
                                (entry Q5746_10.valid)
                                (entry Q5750_9.valid))))
                    (cond (Nat.ble i 59)
                        (cond (Nat.ble i 57)
                            (entry Q5752_9.valid)
                            (cond (Nat.ble i 58)
                                (entry Q5754_3.valid)
                                (entry Q5754_4.valid)))
                        (cond (Nat.ble i 60)
                            (entry Q5756_9.valid)
                            (cond (Nat.ble i 61)
                                (entry Q5798_7.valid)
                                (entry Q5799_9.valid))))))
            (cond (Nat.ble i 73)
                (cond (Nat.ble i 67)
                    (cond (Nat.ble i 64)
                        (cond (Nat.ble i 63)
                            (entry Q5802_6.valid)
                            (entry Q5803_10.valid))
                        (cond (Nat.ble i 65)
                            (entry Q5805_9.valid)
                            (cond (Nat.ble i 66)
                                (entry Q5806_7.valid)
                                (entry Q5810_5.valid))))
                    (cond (Nat.ble i 70)
                        (cond (Nat.ble i 68)
                            (entry Q5811_9.valid)
                            (cond (Nat.ble i 69)
                                (entry Q5813_7.valid)
                                (entry Q5815_9.valid)))
                        (cond (Nat.ble i 71)
                            (entry Q5816_10.valid)
                            (cond (Nat.ble i 72)
                                (entry Q5818_3.valid)
                                (entry Q5818_4.valid)))))
                (cond (Nat.ble i 78)
                    (cond (Nat.ble i 75)
                        (cond (Nat.ble i 74)
                            (entry Q5818_13.valid)
                            (entry Q5818_14.valid))
                        (cond (Nat.ble i 76)
                            (entry Q5818_15.valid)
                            (cond (Nat.ble i 77)
                                (entry Q5820_10.valid)
                                (entry Q5822_9.valid))))
                    (cond (Nat.ble i 81)
                        (cond (Nat.ble i 79)
                            (entry Q5823_10.valid)
                            (cond (Nat.ble i 80)
                                (entry Q5858_10.valid)
                                (entry Q5863_8.valid)))
                        (cond (Nat.ble i 82)
                            (entry Q5866_12.valid)
                            (cond (Nat.ble i 83)
                                (entry Q5874_10.valid)
                                (entry Q5946_14.valid))))))))

theorem valid : RowData.Span 16256 16320 := by
    apply RowData.certify (l := 16256) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R254

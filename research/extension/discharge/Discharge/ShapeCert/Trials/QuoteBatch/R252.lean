import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5618_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5634_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5666_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5678_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5682_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5682_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5686_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5686_11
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q5694_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5694_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5698_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5706_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5706_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5706_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5722_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5722_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5754_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5754_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5768_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5770_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5772_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5774_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5777_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5778_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5779_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5781_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5782_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5783_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5836_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5838_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5839_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5841_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5842_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5843_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5845_8

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R252

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 37)
        (cond (Nat.ble i 18)
            (cond (Nat.ble i 8)
                (cond (Nat.ble i 3)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q5434_3.valid)
                            (entry Q5562_2.valid))
                        (cond (Nat.ble i 2)
                            (entry Q5562_3.valid)
                            (entry Q5562_4.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q5562_5.valid)
                            (entry Q5562_13.valid))
                        (cond (Nat.ble i 6)
                            (entry Q5562_14.valid)
                            (cond (Nat.ble i 7)
                                (entry Q5610_5.valid)
                                (entry Q5618_7.valid)))))
                (cond (Nat.ble i 13)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q5626_3.valid)
                            (entry Q5626_4.valid))
                        (cond (Nat.ble i 11)
                            (entry Q5626_5.valid)
                            (cond (Nat.ble i 12)
                                (entry Q5626_7.valid)
                                (entry Q5626_13.valid))))
                    (cond (Nat.ble i 15)
                        (cond (Nat.ble i 14)
                            (entry Q5634_10.valid)
                            (entry Q5642_5.valid))
                        (cond (Nat.ble i 16)
                            (entry Q5658_7.valid)
                            (cond (Nat.ble i 17)
                                (entry Q5658_12.valid)
                                (entry Q5658_13.valid))))))
            (cond (Nat.ble i 27)
                (cond (Nat.ble i 22)
                    (cond (Nat.ble i 20)
                        (cond (Nat.ble i 19)
                            (entry Q5666_10.valid)
                            (entry Q5674_5.valid))
                        (cond (Nat.ble i 21)
                            (entry Q5674_6.valid)
                            (entry Q5674_7.valid)))
                    (cond (Nat.ble i 24)
                        (cond (Nat.ble i 23)
                            (entry Q5674_8.valid)
                            (entry Q5674_11.valid))
                        (cond (Nat.ble i 25)
                            (entry Q5674_12.valid)
                            (cond (Nat.ble i 26)
                                (entry Q5674_13.valid)
                                (entry Q5678_11.valid)))))
                (cond (Nat.ble i 32)
                    (cond (Nat.ble i 29)
                        (cond (Nat.ble i 28)
                            (entry Q5682_7.valid)
                            (entry Q5682_10.valid))
                        (cond (Nat.ble i 30)
                            (entry Q5686_7.valid)
                            (cond (Nat.ble i 31)
                                (entry Q5686_11.valid)
                                (entry Q5690_2.valid))))
                    (cond (Nat.ble i 34)
                        (cond (Nat.ble i 33)
                            (entry Q5690_3.valid)
                            (entry Q5690_4.valid))
                        (cond (Nat.ble i 35)
                            (entry Q5690_5.valid)
                            (cond (Nat.ble i 36)
                                (entry Q5690_6.valid)
                                (entry Q5690_7.valid)))))))
        (cond (Nat.ble i 56)
            (cond (Nat.ble i 46)
                (cond (Nat.ble i 41)
                    (cond (Nat.ble i 39)
                        (cond (Nat.ble i 38)
                            (entry Q5690_10.valid)
                            (entry Q5690_11.valid))
                        (cond (Nat.ble i 40)
                            (entry Q5690_12.valid)
                            (entry Q5690_13.valid)))
                    (cond (Nat.ble i 43)
                        (cond (Nat.ble i 42)
                            (entry Q5690_14.valid)
                            (entry Q5690_15.valid))
                        (cond (Nat.ble i 44)
                            (entry Q5694_7.valid)
                            (cond (Nat.ble i 45)
                                (entry Q5694_11.valid)
                                (entry Q5698_10.valid)))))
                (cond (Nat.ble i 51)
                    (cond (Nat.ble i 48)
                        (cond (Nat.ble i 47)
                            (entry Q5706_11.valid)
                            (entry Q5706_12.valid))
                        (cond (Nat.ble i 49)
                            (entry Q5706_13.valid)
                            (cond (Nat.ble i 50)
                                (entry Q5722_6.valid)
                                (entry Q5722_7.valid))))
                    (cond (Nat.ble i 53)
                        (cond (Nat.ble i 52)
                            (entry Q5754_5.valid)
                            (entry Q5754_6.valid))
                        (cond (Nat.ble i 54)
                            (entry Q5768_10.valid)
                            (cond (Nat.ble i 55)
                                (entry Q5770_5.valid)
                                (entry Q5772_9.valid))))))
            (cond (Nat.ble i 65)
                (cond (Nat.ble i 60)
                    (cond (Nat.ble i 58)
                        (cond (Nat.ble i 57)
                            (entry Q5774_9.valid)
                            (entry Q5777_9.valid))
                        (cond (Nat.ble i 59)
                            (entry Q5778_6.valid)
                            (entry Q5779_11.valid)))
                    (cond (Nat.ble i 62)
                        (cond (Nat.ble i 61)
                            (entry Q5781_8.valid)
                            (entry Q5782_9.valid))
                        (cond (Nat.ble i 63)
                            (entry Q5783_8.valid)
                            (cond (Nat.ble i 64)
                                (entry Q5818_3.valid)
                                (entry Q5818_4.valid)))))
                (cond (Nat.ble i 70)
                    (cond (Nat.ble i 67)
                        (cond (Nat.ble i 66)
                            (entry Q5818_13.valid)
                            (entry Q5818_14.valid))
                        (cond (Nat.ble i 68)
                            (entry Q5818_15.valid)
                            (cond (Nat.ble i 69)
                                (entry Q5836_10.valid)
                                (entry Q5838_7.valid))))
                    (cond (Nat.ble i 72)
                        (cond (Nat.ble i 71)
                            (entry Q5839_11.valid)
                            (entry Q5841_7.valid))
                        (cond (Nat.ble i 73)
                            (entry Q5842_12.valid)
                            (cond (Nat.ble i 74)
                                (entry Q5843_7.valid)
                                (entry Q5845_8.valid))))))))

theorem valid : RowData.Span 16128 16192 := by
    apply RowData.certify (l := 16128) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R252

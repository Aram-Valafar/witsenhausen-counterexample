import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5514_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5530_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5538_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5594_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5594_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5594_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5594_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5594_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5602_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5602_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5614_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5614_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5618_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5618_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5618_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5618_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5622_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5622_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5634_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5650_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5770_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5772_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5774_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5774_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5777_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5778_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5779_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R244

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
                            (entry Q5306_3.valid)
                            (entry Q5434_2.valid))
                        (cond (Nat.ble i 2)
                            (entry Q5434_3.valid)
                            (entry Q5434_4.valid)))
                    (cond (Nat.ble i 5)
                        (cond (Nat.ble i 4)
                            (entry Q5434_5.valid)
                            (entry Q5514_5.valid))
                        (cond (Nat.ble i 6)
                            (entry Q5530_5.valid)
                            (cond (Nat.ble i 7)
                                (entry Q5538_8.valid)
                                (entry Q5546_5.valid)))))
                (cond (Nat.ble i 13)
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q5562_2.valid)
                            (entry Q5562_3.valid))
                        (cond (Nat.ble i 11)
                            (entry Q5562_4.valid)
                            (cond (Nat.ble i 12)
                                (entry Q5562_6.valid)
                                (entry Q5562_7.valid))))
                    (cond (Nat.ble i 15)
                        (cond (Nat.ble i 14)
                            (entry Q5562_11.valid)
                            (entry Q5562_12.valid))
                        (cond (Nat.ble i 16)
                            (entry Q5562_13.valid)
                            (cond (Nat.ble i 17)
                                (entry Q5562_14.valid)
                                (entry Q5594_5.valid))))))
            (cond (Nat.ble i 28)
                (cond (Nat.ble i 23)
                    (cond (Nat.ble i 20)
                        (cond (Nat.ble i 19)
                            (entry Q5594_6.valid)
                            (entry Q5594_11.valid))
                        (cond (Nat.ble i 21)
                            (entry Q5594_12.valid)
                            (cond (Nat.ble i 22)
                                (entry Q5594_13.valid)
                                (entry Q5602_8.valid))))
                    (cond (Nat.ble i 25)
                        (cond (Nat.ble i 24)
                            (entry Q5602_10.valid)
                            (entry Q5610_5.valid))
                        (cond (Nat.ble i 26)
                            (entry Q5610_6.valid)
                            (cond (Nat.ble i 27)
                                (entry Q5610_7.valid)
                                (entry Q5610_8.valid)))))
                (cond (Nat.ble i 33)
                    (cond (Nat.ble i 30)
                        (cond (Nat.ble i 29)
                            (entry Q5610_10.valid)
                            (entry Q5610_11.valid))
                        (cond (Nat.ble i 31)
                            (entry Q5610_13.valid)
                            (cond (Nat.ble i 32)
                                (entry Q5614_7.valid)
                                (entry Q5614_11.valid))))
                    (cond (Nat.ble i 35)
                        (cond (Nat.ble i 34)
                            (entry Q5618_6.valid)
                            (entry Q5618_7.valid))
                        (cond (Nat.ble i 36)
                            (entry Q5618_11.valid)
                            (cond (Nat.ble i 37)
                                (entry Q5618_13.valid)
                                (entry Q5622_7.valid)))))))
        (cond (Nat.ble i 58)
            (cond (Nat.ble i 48)
                (cond (Nat.ble i 43)
                    (cond (Nat.ble i 40)
                        (cond (Nat.ble i 39)
                            (entry Q5622_11.valid)
                            (entry Q5626_4.valid))
                        (cond (Nat.ble i 41)
                            (entry Q5626_5.valid)
                            (cond (Nat.ble i 42)
                                (entry Q5626_6.valid)
                                (entry Q5626_7.valid))))
                    (cond (Nat.ble i 45)
                        (cond (Nat.ble i 44)
                            (entry Q5626_10.valid)
                            (entry Q5626_11.valid))
                        (cond (Nat.ble i 46)
                            (entry Q5626_12.valid)
                            (cond (Nat.ble i 47)
                                (entry Q5626_13.valid)
                                (entry Q5634_10.valid)))))
                (cond (Nat.ble i 53)
                    (cond (Nat.ble i 50)
                        (cond (Nat.ble i 49)
                            (entry Q5642_6.valid)
                            (entry Q5642_7.valid))
                        (cond (Nat.ble i 51)
                            (entry Q5642_8.valid)
                            (cond (Nat.ble i 52)
                                (entry Q5642_10.valid)
                                (entry Q5642_11.valid))))
                    (cond (Nat.ble i 55)
                        (cond (Nat.ble i 54)
                            (entry Q5642_12.valid)
                            (entry Q5642_13.valid))
                        (cond (Nat.ble i 56)
                            (entry Q5650_8.valid)
                            (cond (Nat.ble i 57)
                                (entry Q5658_5.valid)
                                (entry Q5658_6.valid))))))
            (cond (Nat.ble i 68)
                (cond (Nat.ble i 63)
                    (cond (Nat.ble i 60)
                        (cond (Nat.ble i 59)
                            (entry Q5658_10.valid)
                            (entry Q5658_11.valid))
                        (cond (Nat.ble i 61)
                            (entry Q5690_2.valid)
                            (cond (Nat.ble i 62)
                                (entry Q5690_3.valid)
                                (entry Q5690_4.valid))))
                    (cond (Nat.ble i 65)
                        (cond (Nat.ble i 64)
                            (entry Q5690_5.valid)
                            (entry Q5690_6.valid))
                        (cond (Nat.ble i 66)
                            (entry Q5690_7.valid)
                            (cond (Nat.ble i 67)
                                (entry Q5690_12.valid)
                                (entry Q5690_13.valid)))))
                (cond (Nat.ble i 73)
                    (cond (Nat.ble i 70)
                        (cond (Nat.ble i 69)
                            (entry Q5690_14.valid)
                            (entry Q5690_15.valid))
                        (cond (Nat.ble i 71)
                            (entry Q5770_13.valid)
                            (cond (Nat.ble i 72)
                                (entry Q5772_9.valid)
                                (entry Q5774_10.valid))))
                    (cond (Nat.ble i 75)
                        (cond (Nat.ble i 74)
                            (entry Q5774_12.valid)
                            (entry Q5777_9.valid))
                        (cond (Nat.ble i 76)
                            (entry Q5778_12.valid)
                            (cond (Nat.ble i 77)
                                (entry Q5779_12.valid)
                                (entry Q5818_14.valid))))))))

theorem valid : RowData.Span 15616 15680 := by
    apply RowData.certify (l := 15616) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R244

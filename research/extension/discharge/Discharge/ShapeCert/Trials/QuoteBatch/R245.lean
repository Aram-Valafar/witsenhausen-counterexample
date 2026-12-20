import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q5306_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5434_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5538_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5546_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5554_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5562_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5594_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5602_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5610_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5618_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5626_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5630_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5630_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5634_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5634_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5634_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5634_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5638_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5638_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5642_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5650_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5650_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5658_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5666_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5674_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5682_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q5690_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q5779_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5781_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5782_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5783_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5784_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q5786_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q5786_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q5790_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q5818_14

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R245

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
                            (entry Q5306_3.valid)
                            (entry Q5434_2.valid))
                        (cond (Nat.ble i 2)
                            (entry Q5434_3.valid)
                            (cond (Nat.ble i 3)
                                (entry Q5434_4.valid)
                                (entry Q5434_5.valid))))
                    (cond (Nat.ble i 6)
                        (cond (Nat.ble i 5)
                            (entry Q5538_8.valid)
                            (entry Q5546_5.valid))
                        (cond (Nat.ble i 7)
                            (entry Q5554_8.valid)
                            (cond (Nat.ble i 8)
                                (entry Q5562_2.valid)
                                (entry Q5562_3.valid)))))
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 11)
                        (cond (Nat.ble i 10)
                            (entry Q5562_4.valid)
                            (entry Q5562_10.valid))
                        (cond (Nat.ble i 12)
                            (entry Q5562_11.valid)
                            (cond (Nat.ble i 13)
                                (entry Q5562_12.valid)
                                (entry Q5562_13.valid))))
                    (cond (Nat.ble i 16)
                        (cond (Nat.ble i 15)
                            (entry Q5562_14.valid)
                            (entry Q5594_13.valid))
                        (cond (Nat.ble i 17)
                            (entry Q5602_10.valid)
                            (cond (Nat.ble i 18)
                                (entry Q5610_5.valid)
                                (entry Q5610_6.valid))))))
            (cond (Nat.ble i 29)
                (cond (Nat.ble i 24)
                    (cond (Nat.ble i 21)
                        (cond (Nat.ble i 20)
                            (entry Q5610_7.valid)
                            (entry Q5610_8.valid))
                        (cond (Nat.ble i 22)
                            (entry Q5610_10.valid)
                            (cond (Nat.ble i 23)
                                (entry Q5610_11.valid)
                                (entry Q5610_13.valid))))
                    (cond (Nat.ble i 26)
                        (cond (Nat.ble i 25)
                            (entry Q5618_11.valid)
                            (entry Q5626_5.valid))
                        (cond (Nat.ble i 27)
                            (entry Q5626_6.valid)
                            (cond (Nat.ble i 28)
                                (entry Q5626_7.valid)
                                (entry Q5626_10.valid)))))
                (cond (Nat.ble i 34)
                    (cond (Nat.ble i 31)
                        (cond (Nat.ble i 30)
                            (entry Q5626_11.valid)
                            (entry Q5626_12.valid))
                        (cond (Nat.ble i 32)
                            (entry Q5626_13.valid)
                            (cond (Nat.ble i 33)
                                (entry Q5626_14.valid)
                                (entry Q5630_7.valid))))
                    (cond (Nat.ble i 36)
                        (cond (Nat.ble i 35)
                            (entry Q5630_11.valid)
                            (entry Q5634_6.valid))
                        (cond (Nat.ble i 37)
                            (entry Q5634_7.valid)
                            (cond (Nat.ble i 38)
                                (entry Q5634_10.valid)
                                (entry Q5634_11.valid)))))))
        (cond (Nat.ble i 59)
            (cond (Nat.ble i 49)
                (cond (Nat.ble i 44)
                    (cond (Nat.ble i 41)
                        (cond (Nat.ble i 40)
                            (entry Q5638_7.valid)
                            (entry Q5638_11.valid))
                        (cond (Nat.ble i 42)
                            (entry Q5642_5.valid)
                            (cond (Nat.ble i 43)
                                (entry Q5642_6.valid)
                                (entry Q5642_7.valid))))
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q5642_8.valid)
                            (entry Q5642_10.valid))
                        (cond (Nat.ble i 47)
                            (entry Q5642_11.valid)
                            (cond (Nat.ble i 48)
                                (entry Q5642_12.valid)
                                (entry Q5642_13.valid)))))
                (cond (Nat.ble i 54)
                    (cond (Nat.ble i 51)
                        (cond (Nat.ble i 50)
                            (entry Q5650_8.valid)
                            (entry Q5650_10.valid))
                        (cond (Nat.ble i 52)
                            (entry Q5658_6.valid)
                            (cond (Nat.ble i 53)
                                (entry Q5658_11.valid)
                                (entry Q5658_12.valid))))
                    (cond (Nat.ble i 56)
                        (cond (Nat.ble i 55)
                            (entry Q5658_13.valid)
                            (entry Q5666_10.valid))
                        (cond (Nat.ble i 57)
                            (entry Q5674_5.valid)
                            (cond (Nat.ble i 58)
                                (entry Q5682_10.valid)
                                (entry Q5690_2.valid))))))
            (cond (Nat.ble i 69)
                (cond (Nat.ble i 64)
                    (cond (Nat.ble i 61)
                        (cond (Nat.ble i 60)
                            (entry Q5690_3.valid)
                            (entry Q5690_4.valid))
                        (cond (Nat.ble i 62)
                            (entry Q5690_5.valid)
                            (cond (Nat.ble i 63)
                                (entry Q5690_6.valid)
                                (entry Q5690_7.valid))))
                    (cond (Nat.ble i 66)
                        (cond (Nat.ble i 65)
                            (entry Q5690_8.valid)
                            (entry Q5690_10.valid))
                        (cond (Nat.ble i 67)
                            (entry Q5690_11.valid)
                            (cond (Nat.ble i 68)
                                (entry Q5690_12.valid)
                                (entry Q5690_13.valid)))))
                (cond (Nat.ble i 74)
                    (cond (Nat.ble i 71)
                        (cond (Nat.ble i 70)
                            (entry Q5690_14.valid)
                            (entry Q5690_15.valid))
                        (cond (Nat.ble i 72)
                            (entry Q5779_12.valid)
                            (cond (Nat.ble i 73)
                                (entry Q5781_12.valid)
                                (entry Q5782_10.valid))))
                    (cond (Nat.ble i 77)
                        (cond (Nat.ble i 75)
                            (entry Q5783_9.valid)
                            (cond (Nat.ble i 76)
                                (entry Q5784_10.valid)
                                (entry Q5786_12.valid)))
                        (cond (Nat.ble i 78)
                            (entry Q5786_13.valid)
                            (cond (Nat.ble i 79)
                                (entry Q5790_9.valid)
                                (entry Q5818_14.valid))))))))

theorem valid : RowData.Span 15680 15744 := by
    apply RowData.certify (l := 15680) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R245

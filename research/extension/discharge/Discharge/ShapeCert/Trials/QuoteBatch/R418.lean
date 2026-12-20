import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6986_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7002_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7002_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7004_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7005_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7008_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7009_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7018_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7018_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7034_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7098_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q7098_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7130_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7134_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q7146_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q7146_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7194_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7194_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7210_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7210_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7210_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q7224_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7225_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_16
import Discharge.ShapeCert.Trials.QuoteBatch.Q7241_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7242_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7242_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q7274_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7274_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7274_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7274_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q7274_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7274_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7290_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7290_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7290_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7290_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q7290_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7293_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q7294_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7297_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q7298_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7298_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7298_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7303_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7304_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q7305_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7306_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7310_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q7311_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7313_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7314_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q7322_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7322_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q7322_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7338_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_17
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_15

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R418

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
                            (entry Q6970_2.valid)
                            (entry Q6970_3.valid))
                        (cond (Nat.ble i 2)
                            (entry Q6986_4.valid)
                            (cond (Nat.ble i 3)
                                (entry Q7002_4.valid)
                                (entry Q7002_5.valid))))
                    (cond (Nat.ble i 6)
                        (cond (Nat.ble i 5)
                            (entry Q7004_6.valid)
                            (entry Q7005_5.valid))
                        (cond (Nat.ble i 7)
                            (entry Q7008_5.valid)
                            (cond (Nat.ble i 8)
                                (entry Q7009_5.valid)
                                (entry Q7018_4.valid)))))
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 11)
                        (cond (Nat.ble i 10)
                            (entry Q7018_5.valid)
                            (entry Q7034_5.valid))
                        (cond (Nat.ble i 12)
                            (entry Q7098_2.valid)
                            (cond (Nat.ble i 13)
                                (entry Q7098_3.valid)
                                (entry Q7130_3.valid))))
                    (cond (Nat.ble i 16)
                        (cond (Nat.ble i 15)
                            (entry Q7134_9.valid)
                            (entry Q7146_2.valid))
                        (cond (Nat.ble i 17)
                            (entry Q7146_3.valid)
                            (cond (Nat.ble i 18)
                                (entry Q7194_3.valid)
                                (entry Q7194_5.valid))))))
            (cond (Nat.ble i 29)
                (cond (Nat.ble i 24)
                    (cond (Nat.ble i 21)
                        (cond (Nat.ble i 20)
                            (entry Q7210_4.valid)
                            (entry Q7210_5.valid))
                        (cond (Nat.ble i 22)
                            (entry Q7210_8.valid)
                            (cond (Nat.ble i 23)
                                (entry Q7224_4.valid)
                                (entry Q7225_4.valid))))
                    (cond (Nat.ble i 26)
                        (cond (Nat.ble i 25)
                            (entry Q7226_3.valid)
                            (entry Q7226_4.valid))
                        (cond (Nat.ble i 27)
                            (entry Q7226_5.valid)
                            (cond (Nat.ble i 28)
                                (entry Q7226_6.valid)
                                (entry Q7226_13.valid)))))
                (cond (Nat.ble i 34)
                    (cond (Nat.ble i 31)
                        (cond (Nat.ble i 30)
                            (entry Q7226_15.valid)
                            (entry Q7226_16.valid))
                        (cond (Nat.ble i 32)
                            (entry Q7241_6.valid)
                            (cond (Nat.ble i 33)
                                (entry Q7242_5.valid)
                                (entry Q7242_14.valid))))
                    (cond (Nat.ble i 36)
                        (cond (Nat.ble i 35)
                            (entry Q7258_3.valid)
                            (entry Q7258_4.valid))
                        (cond (Nat.ble i 37)
                            (entry Q7258_5.valid)
                            (cond (Nat.ble i 38)
                                (entry Q7258_7.valid)
                                (entry Q7258_11.valid)))))))
        (cond (Nat.ble i 59)
            (cond (Nat.ble i 49)
                (cond (Nat.ble i 44)
                    (cond (Nat.ble i 41)
                        (cond (Nat.ble i 40)
                            (entry Q7258_13.valid)
                            (entry Q7258_14.valid))
                        (cond (Nat.ble i 42)
                            (entry Q7274_4.valid)
                            (cond (Nat.ble i 43)
                                (entry Q7274_5.valid)
                                (entry Q7274_6.valid))))
                    (cond (Nat.ble i 46)
                        (cond (Nat.ble i 45)
                            (entry Q7274_7.valid)
                            (entry Q7274_11.valid))
                        (cond (Nat.ble i 47)
                            (entry Q7274_13.valid)
                            (cond (Nat.ble i 48)
                                (entry Q7290_3.valid)
                                (entry Q7290_4.valid)))))
                (cond (Nat.ble i 54)
                    (cond (Nat.ble i 51)
                        (cond (Nat.ble i 50)
                            (entry Q7290_13.valid)
                            (entry Q7290_14.valid))
                        (cond (Nat.ble i 52)
                            (entry Q7290_15.valid)
                            (cond (Nat.ble i 53)
                                (entry Q7293_7.valid)
                                (entry Q7294_6.valid))))
                    (cond (Nat.ble i 56)
                        (cond (Nat.ble i 55)
                            (entry Q7297_8.valid)
                            (entry Q7298_6.valid))
                        (cond (Nat.ble i 57)
                            (entry Q7298_13.valid)
                            (cond (Nat.ble i 58)
                                (entry Q7298_15.valid)
                                (entry Q7303_11.valid))))))
            (cond (Nat.ble i 69)
                (cond (Nat.ble i 64)
                    (cond (Nat.ble i 61)
                        (cond (Nat.ble i 60)
                            (entry Q7304_7.valid)
                            (entry Q7305_6.valid))
                        (cond (Nat.ble i 62)
                            (entry Q7306_13.valid)
                            (cond (Nat.ble i 63)
                                (entry Q7310_9.valid)
                                (entry Q7311_6.valid))))
                    (cond (Nat.ble i 66)
                        (cond (Nat.ble i 65)
                            (entry Q7313_11.valid)
                            (entry Q7314_7.valid))
                        (cond (Nat.ble i 67)
                            (entry Q7322_13.valid)
                            (cond (Nat.ble i 68)
                                (entry Q7322_14.valid)
                                (entry Q7322_15.valid)))))
                (cond (Nat.ble i 74)
                    (cond (Nat.ble i 71)
                        (cond (Nat.ble i 70)
                            (entry Q7338_13.valid)
                            (entry Q7354_3.valid))
                        (cond (Nat.ble i 72)
                            (entry Q7354_13.valid)
                            (cond (Nat.ble i 73)
                                (entry Q7354_15.valid)
                                (entry Q7354_17.valid))))
                    (cond (Nat.ble i 76)
                        (cond (Nat.ble i 75)
                            (entry Q7418_3.valid)
                            (entry Q7418_5.valid))
                        (cond (Nat.ble i 77)
                            (entry Q7418_11.valid)
                            (cond (Nat.ble i 78)
                                (entry Q7418_13.valid)
                                (entry Q7418_15.valid))))))))

theorem valid : RowData.Span 26752 26816 := by
    apply RowData.certify (l := 26752) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R418

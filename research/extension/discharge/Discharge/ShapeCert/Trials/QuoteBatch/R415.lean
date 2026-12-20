import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q6842_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6842_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q6858_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6869_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6870_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6872_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6873_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q6874_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q6890_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6898_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6899_10
import Discharge.ShapeCert.Trials.QuoteBatch.Q6900_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6902_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6904_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6906_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q6910_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6913_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q6914_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q6970_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7098_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q7098_16
import Discharge.ShapeCert.Trials.QuoteBatch.Q7130_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7130_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7134_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q7146_2
import Discharge.ShapeCert.Trials.QuoteBatch.Q7146_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7146_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7146_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7162_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7162_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7162_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7162_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q7162_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7162_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7162_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7178_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7194_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7194_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7194_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q7194_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7194_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7210_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7210_8
import Discharge.ShapeCert.Trials.QuoteBatch.Q7224_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7225_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_16
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_17
import Discharge.ShapeCert.Trials.QuoteBatch.Q7241_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7241_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q7242_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7242_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7242_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7293_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q7294_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7297_8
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
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_15

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R415

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 40)
        (cond (Nat.ble i 19)
            (cond (Nat.ble i 9)
                (cond (Nat.ble i 4)
                    (cond (Nat.ble i 1)
                        (cond (Nat.ble i 0)
                            (entry Q6842_2.valid)
                            (entry Q6842_3.valid))
                        (cond (Nat.ble i 2)
                            (entry Q6858_5.valid)
                            (cond (Nat.ble i 3)
                                (entry Q6869_6.valid)
                                (entry Q6870_6.valid))))
                    (cond (Nat.ble i 6)
                        (cond (Nat.ble i 5)
                            (entry Q6872_6.valid)
                            (entry Q6873_6.valid))
                        (cond (Nat.ble i 7)
                            (entry Q6874_5.valid)
                            (cond (Nat.ble i 8)
                                (entry Q6890_4.valid)
                                (entry Q6898_8.valid)))))
                (cond (Nat.ble i 14)
                    (cond (Nat.ble i 11)
                        (cond (Nat.ble i 10)
                            (entry Q6899_10.valid)
                            (entry Q6900_8.valid))
                        (cond (Nat.ble i 12)
                            (entry Q6902_8.valid)
                            (cond (Nat.ble i 13)
                                (entry Q6904_9.valid)
                                (entry Q6906_4.valid))))
                    (cond (Nat.ble i 16)
                        (cond (Nat.ble i 15)
                            (entry Q6910_8.valid)
                            (entry Q6913_9.valid))
                        (cond (Nat.ble i 17)
                            (entry Q6914_8.valid)
                            (cond (Nat.ble i 18)
                                (entry Q6970_2.valid)
                                (entry Q6970_3.valid))))))
            (cond (Nat.ble i 29)
                (cond (Nat.ble i 24)
                    (cond (Nat.ble i 21)
                        (cond (Nat.ble i 20)
                            (entry Q7098_14.valid)
                            (entry Q7098_16.valid))
                        (cond (Nat.ble i 22)
                            (entry Q7130_3.valid)
                            (cond (Nat.ble i 23)
                                (entry Q7130_4.valid)
                                (entry Q7134_9.valid))))
                    (cond (Nat.ble i 26)
                        (cond (Nat.ble i 25)
                            (entry Q7146_2.valid)
                            (entry Q7146_3.valid))
                        (cond (Nat.ble i 27)
                            (entry Q7146_4.valid)
                            (cond (Nat.ble i 28)
                                (entry Q7146_5.valid)
                                (entry Q7162_3.valid)))))
                (cond (Nat.ble i 34)
                    (cond (Nat.ble i 31)
                        (cond (Nat.ble i 30)
                            (entry Q7162_4.valid)
                            (entry Q7162_5.valid))
                        (cond (Nat.ble i 32)
                            (entry Q7162_7.valid)
                            (cond (Nat.ble i 33)
                                (entry Q7162_11.valid)
                                (entry Q7162_13.valid))))
                    (cond (Nat.ble i 37)
                        (cond (Nat.ble i 35)
                            (entry Q7162_15.valid)
                            (cond (Nat.ble i 36)
                                (entry Q7178_3.valid)
                                (entry Q7194_3.valid)))
                        (cond (Nat.ble i 38)
                            (entry Q7194_5.valid)
                            (cond (Nat.ble i 39)
                                (entry Q7194_7.valid)
                                (entry Q7194_11.valid)))))))
        (cond (Nat.ble i 61)
            (cond (Nat.ble i 50)
                (cond (Nat.ble i 45)
                    (cond (Nat.ble i 42)
                        (cond (Nat.ble i 41)
                            (entry Q7194_13.valid)
                            (entry Q7210_5.valid))
                        (cond (Nat.ble i 43)
                            (entry Q7210_8.valid)
                            (cond (Nat.ble i 44)
                                (entry Q7224_4.valid)
                                (entry Q7225_4.valid))))
                    (cond (Nat.ble i 47)
                        (cond (Nat.ble i 46)
                            (entry Q7226_3.valid)
                            (entry Q7226_4.valid))
                        (cond (Nat.ble i 48)
                            (entry Q7226_5.valid)
                            (cond (Nat.ble i 49)
                                (entry Q7226_6.valid)
                                (entry Q7226_13.valid)))))
                (cond (Nat.ble i 55)
                    (cond (Nat.ble i 52)
                        (cond (Nat.ble i 51)
                            (entry Q7226_14.valid)
                            (entry Q7226_15.valid))
                        (cond (Nat.ble i 53)
                            (entry Q7226_16.valid)
                            (cond (Nat.ble i 54)
                                (entry Q7226_17.valid)
                                (entry Q7241_6.valid))))
                    (cond (Nat.ble i 58)
                        (cond (Nat.ble i 56)
                            (entry Q7241_7.valid)
                            (cond (Nat.ble i 57)
                                (entry Q7242_6.valid)
                                (entry Q7242_13.valid)))
                        (cond (Nat.ble i 59)
                            (entry Q7242_14.valid)
                            (cond (Nat.ble i 60)
                                (entry Q7258_4.valid)
                                (entry Q7258_13.valid))))))
            (cond (Nat.ble i 71)
                (cond (Nat.ble i 66)
                    (cond (Nat.ble i 63)
                        (cond (Nat.ble i 62)
                            (entry Q7258_15.valid)
                            (entry Q7293_7.valid))
                        (cond (Nat.ble i 64)
                            (entry Q7294_6.valid)
                            (cond (Nat.ble i 65)
                                (entry Q7297_8.valid)
                                (entry Q7298_15.valid))))
                    (cond (Nat.ble i 68)
                        (cond (Nat.ble i 67)
                            (entry Q7303_11.valid)
                            (entry Q7304_7.valid))
                        (cond (Nat.ble i 69)
                            (entry Q7305_6.valid)
                            (cond (Nat.ble i 70)
                                (entry Q7306_13.valid)
                                (entry Q7310_9.valid)))))
                (cond (Nat.ble i 76)
                    (cond (Nat.ble i 73)
                        (cond (Nat.ble i 72)
                            (entry Q7311_6.valid)
                            (entry Q7313_11.valid))
                        (cond (Nat.ble i 74)
                            (entry Q7314_7.valid)
                            (cond (Nat.ble i 75)
                                (entry Q7322_13.valid)
                                (entry Q7322_14.valid))))
                    (cond (Nat.ble i 79)
                        (cond (Nat.ble i 77)
                            (entry Q7322_15.valid)
                            (cond (Nat.ble i 78)
                                (entry Q7338_13.valid)
                                (entry Q7354_3.valid)))
                        (cond (Nat.ble i 80)
                            (entry Q7354_4.valid)
                            (cond (Nat.ble i 81)
                                (entry Q7354_13.valid)
                                (entry Q7354_15.valid))))))))

theorem valid : RowData.Span 26560 26624 := by
    apply RowData.certify (l := 26560) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R415

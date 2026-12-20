import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q7194_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7210_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7210_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7224_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7225_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7225_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7226_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7241_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7242_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7274_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7274_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7274_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7274_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q7274_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7274_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7290_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7290_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7290_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7290_12
import Discharge.ShapeCert.Trials.QuoteBatch.Q7290_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7290_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q7293_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7294_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7297_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q7298_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7298_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7303_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7304_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7306_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7306_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q7310_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q7311_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7313_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7314_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7314_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q7322_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7322_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7322_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7322_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q7322_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7338_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7338_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7338_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_17
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7482_3

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R423

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 26)
        (cond (Nat.ble i 12)
            (cond (Nat.ble i 5)
                (cond (Nat.ble i 2)
                    (cond (Nat.ble i 0)
                        (entry Q7194_3.valid)
                        (cond (Nat.ble i 1)
                            (entry Q7210_4.valid)
                            (entry Q7210_5.valid)))
                    (cond (Nat.ble i 3)
                        (entry Q7224_4.valid)
                        (cond (Nat.ble i 4)
                            (entry Q7225_3.valid)
                            (entry Q7225_4.valid))))
                (cond (Nat.ble i 8)
                    (cond (Nat.ble i 6)
                        (entry Q7226_3.valid)
                        (cond (Nat.ble i 7)
                            (entry Q7226_4.valid)
                            (entry Q7241_6.valid)))
                    (cond (Nat.ble i 10)
                        (cond (Nat.ble i 9)
                            (entry Q7242_5.valid)
                            (entry Q7258_3.valid))
                        (cond (Nat.ble i 11)
                            (entry Q7258_4.valid)
                            (entry Q7258_13.valid)))))
            (cond (Nat.ble i 19)
                (cond (Nat.ble i 15)
                    (cond (Nat.ble i 13)
                        (entry Q7274_4.valid)
                        (cond (Nat.ble i 14)
                            (entry Q7274_5.valid)
                            (entry Q7274_6.valid)))
                    (cond (Nat.ble i 17)
                        (cond (Nat.ble i 16)
                            (entry Q7274_7.valid)
                            (entry Q7274_11.valid))
                        (cond (Nat.ble i 18)
                            (entry Q7274_13.valid)
                            (entry Q7290_3.valid))))
                (cond (Nat.ble i 22)
                    (cond (Nat.ble i 20)
                        (entry Q7290_4.valid)
                        (cond (Nat.ble i 21)
                            (entry Q7290_5.valid)
                            (entry Q7290_12.valid)))
                    (cond (Nat.ble i 24)
                        (cond (Nat.ble i 23)
                            (entry Q7290_13.valid)
                            (entry Q7290_14.valid))
                        (cond (Nat.ble i 25)
                            (entry Q7293_6.valid)
                            (entry Q7294_6.valid))))))
        (cond (Nat.ble i 40)
            (cond (Nat.ble i 33)
                (cond (Nat.ble i 29)
                    (cond (Nat.ble i 27)
                        (entry Q7297_7.valid)
                        (cond (Nat.ble i 28)
                            (entry Q7298_3.valid)
                            (entry Q7298_5.valid)))
                    (cond (Nat.ble i 31)
                        (cond (Nat.ble i 30)
                            (entry Q7303_6.valid)
                            (entry Q7304_6.valid))
                        (cond (Nat.ble i 32)
                            (entry Q7306_5.valid)
                            (entry Q7306_7.valid))))
                (cond (Nat.ble i 36)
                    (cond (Nat.ble i 34)
                        (entry Q7310_9.valid)
                        (cond (Nat.ble i 35)
                            (entry Q7311_6.valid)
                            (entry Q7313_11.valid)))
                    (cond (Nat.ble i 38)
                        (cond (Nat.ble i 37)
                            (entry Q7314_6.valid)
                            (entry Q7314_7.valid))
                        (cond (Nat.ble i 39)
                            (entry Q7322_4.valid)
                            (entry Q7322_11.valid)))))
            (cond (Nat.ble i 47)
                (cond (Nat.ble i 43)
                    (cond (Nat.ble i 41)
                        (entry Q7322_13.valid)
                        (cond (Nat.ble i 42)
                            (entry Q7322_14.valid)
                            (entry Q7322_15.valid)))
                    (cond (Nat.ble i 45)
                        (cond (Nat.ble i 44)
                            (entry Q7338_5.valid)
                            (entry Q7338_13.valid))
                        (cond (Nat.ble i 46)
                            (entry Q7338_14.valid)
                            (entry Q7354_3.valid))))
                (cond (Nat.ble i 50)
                    (cond (Nat.ble i 48)
                        (entry Q7354_13.valid)
                        (cond (Nat.ble i 49)
                            (entry Q7354_15.valid)
                            (entry Q7354_17.valid)))
                    (cond (Nat.ble i 52)
                        (cond (Nat.ble i 51)
                            (entry Q7418_3.valid)
                            (entry Q7418_13.valid))
                        (cond (Nat.ble i 53)
                            (entry Q7418_15.valid)
                            (entry Q7482_3.valid)))))))

theorem valid : RowData.Span 27072 27136 := by
    apply RowData.certify (l := 27072) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R423

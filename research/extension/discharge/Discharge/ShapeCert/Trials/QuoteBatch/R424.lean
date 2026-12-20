import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.QuoteBatch.Q7242_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7258_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7274_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7274_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7290_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7290_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7290_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7293_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7294_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7297_7
import Discharge.ShapeCert.Trials.QuoteBatch.Q7298_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7298_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7298_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7303_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7304_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7305_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7306_4
import Discharge.ShapeCert.Trials.QuoteBatch.Q7306_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7310_9
import Discharge.ShapeCert.Trials.QuoteBatch.Q7311_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7313_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7314_6
import Discharge.ShapeCert.Trials.QuoteBatch.Q7322_11
import Discharge.ShapeCert.Trials.QuoteBatch.Q7322_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7322_14
import Discharge.ShapeCert.Trials.QuoteBatch.Q7338_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7338_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7354_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_5
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_13
import Discharge.ShapeCert.Trials.QuoteBatch.Q7418_15
import Discharge.ShapeCert.Trials.QuoteBatch.Q7482_3
import Discharge.ShapeCert.Trials.QuoteBatch.Q7482_5

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R424

open Recurrence Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

private noncomputable def catalog (i : ℕ) : Batch.Entry :=
    (cond (Nat.ble i 18)
        (cond (Nat.ble i 8)
            (cond (Nat.ble i 3)
                (cond (Nat.ble i 1)
                    (cond (Nat.ble i 0)
                        (entry Q7242_5.valid)
                        (entry Q7258_3.valid))
                    (cond (Nat.ble i 2)
                        (entry Q7258_4.valid)
                        (entry Q7258_5.valid)))
                (cond (Nat.ble i 5)
                    (cond (Nat.ble i 4)
                        (entry Q7274_4.valid)
                        (entry Q7274_5.valid))
                    (cond (Nat.ble i 6)
                        (entry Q7290_3.valid)
                        (cond (Nat.ble i 7)
                            (entry Q7290_4.valid)
                            (entry Q7290_5.valid)))))
            (cond (Nat.ble i 13)
                (cond (Nat.ble i 10)
                    (cond (Nat.ble i 9)
                        (entry Q7293_6.valid)
                        (entry Q7294_6.valid))
                    (cond (Nat.ble i 11)
                        (entry Q7297_7.valid)
                        (cond (Nat.ble i 12)
                            (entry Q7298_3.valid)
                            (entry Q7298_5.valid))))
                (cond (Nat.ble i 15)
                    (cond (Nat.ble i 14)
                        (entry Q7298_6.valid)
                        (entry Q7303_6.valid))
                    (cond (Nat.ble i 16)
                        (entry Q7304_6.valid)
                        (cond (Nat.ble i 17)
                            (entry Q7305_6.valid)
                            (entry Q7306_4.valid))))))
        (cond (Nat.ble i 27)
            (cond (Nat.ble i 22)
                (cond (Nat.ble i 20)
                    (cond (Nat.ble i 19)
                        (entry Q7306_5.valid)
                        (entry Q7310_9.valid))
                    (cond (Nat.ble i 21)
                        (entry Q7311_6.valid)
                        (entry Q7313_11.valid)))
                (cond (Nat.ble i 24)
                    (cond (Nat.ble i 23)
                        (entry Q7314_6.valid)
                        (entry Q7322_11.valid))
                    (cond (Nat.ble i 25)
                        (entry Q7322_13.valid)
                        (cond (Nat.ble i 26)
                            (entry Q7322_14.valid)
                            (entry Q7338_5.valid)))))
            (cond (Nat.ble i 32)
                (cond (Nat.ble i 29)
                    (cond (Nat.ble i 28)
                        (entry Q7338_13.valid)
                        (entry Q7354_3.valid))
                    (cond (Nat.ble i 30)
                        (entry Q7354_13.valid)
                        (cond (Nat.ble i 31)
                            (entry Q7354_15.valid)
                            (entry Q7418_3.valid))))
                (cond (Nat.ble i 34)
                    (cond (Nat.ble i 33)
                        (entry Q7418_5.valid)
                        (entry Q7418_13.valid))
                    (cond (Nat.ble i 35)
                        (entry Q7418_15.valid)
                        (cond (Nat.ble i 36)
                            (entry Q7482_3.valid)
                            (entry Q7482_5.valid)))))))

theorem valid : RowData.Span 27136 27200 := by
    apply RowData.certify (l := 27136) catalog
    apply together <;>
    apply together <;>
    apply together <;>
    apply together <;>
    decide +kernel

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.R424

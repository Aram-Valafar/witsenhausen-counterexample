import Discharge.ValueSecondMatrix.M4Part0
import Discharge.ValueSecondMatrix.M4Part1
import Discharge.ValueSecondMatrix.M4Part2
import Discharge.ValueSecondMatrix.M4Part3
import Discharge.ValueSecondMatrix.M4Part4
import Discharge.ValueSecondMatrix.M4Part5
import Discharge.ValueSecondMatrix.M4Part6
import Discharge.ValueSecondMatrix.M4Part7

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open MomentsCore M4Part0 M4Part1 M4Part2 M4Part3 M4Part4 M4Part5 M4Part6 M4Part7

theorem check : checkPieceMoments 4 = true := by
    rw [Panels.start]
    rw [advance, p4_0]
    rw [advance, p4_1]
    rw [advance, p4_2]
    rw [advance, p4_3]
    rw [advance, p4_4]
    rw [advance, p4_5]
    rw [advance, p4_6]
    rw [advance, p4_7]
    rw [advance, p4_8]
    rw [advance, p4_9]
    rw [advance, p4_10]
    rw [advance, p4_11]
    rw [advance, p4_12]
    rw [advance, p4_13]
    rw [advance, p4_14]
    rw [advance, p4_15]
    rw [advance, p4_16]
    rw [advance, p4_17]
    rw [advance, p4_18]
    rw [advance, p4_19]
    rw [advance, p4_20]
    rw [advance, p4_21]
    rw [advance, p4_22]
    rw [advance, p4_23]
    rw [advance, p4_24]
    rw [advance, p4_25]
    rw [advance, p4_26]
    rw [advance, p4_27]
    rw [advance, p4_28]
    rw [advance, p4_29]
    rw [advance, p4_30]
    rw [advance, p4_31]
    decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M4

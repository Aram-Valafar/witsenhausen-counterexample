import Discharge.ValueSecondMatrix.M5Part0
import Discharge.ValueSecondMatrix.M5Part1
import Discharge.ValueSecondMatrix.M5Part2
import Discharge.ValueSecondMatrix.M5Part3
import Discharge.ValueSecondMatrix.M5Part4
import Discharge.ValueSecondMatrix.M5Part5
import Discharge.ValueSecondMatrix.M5Part6
import Discharge.ValueSecondMatrix.M5Part7

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open MomentsCore M5Part0 M5Part1 M5Part2 M5Part3 M5Part4 M5Part5 M5Part6 M5Part7

theorem check : checkPieceMoments 5 = true := by
    rw [Panels.start]
    rw [advance, p5_0]
    rw [advance, p5_1]
    rw [advance, p5_2]
    rw [advance, p5_3]
    rw [advance, p5_4]
    rw [advance, p5_5]
    rw [advance, p5_6]
    rw [advance, p5_7]
    rw [advance, p5_8]
    rw [advance, p5_9]
    rw [advance, p5_10]
    rw [advance, p5_11]
    rw [advance, p5_12]
    rw [advance, p5_13]
    rw [advance, p5_14]
    rw [advance, p5_15]
    rw [advance, p5_16]
    rw [advance, p5_17]
    rw [advance, p5_18]
    rw [advance, p5_19]
    rw [advance, p5_20]
    rw [advance, p5_21]
    rw [advance, p5_22]
    rw [advance, p5_23]
    rw [advance, p5_24]
    rw [advance, p5_25]
    rw [advance, p5_26]
    rw [advance, p5_27]
    rw [advance, p5_28]
    rw [advance, p5_29]
    rw [advance, p5_30]
    rw [advance, p5_31]
    decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M5

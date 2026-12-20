import Discharge.ValueSecondMatrix.M3Part0
import Discharge.ValueSecondMatrix.M3Part1
import Discharge.ValueSecondMatrix.M3Part2
import Discharge.ValueSecondMatrix.M3Part3

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M3

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open MomentsCore M3Part0 M3Part1 M3Part2 M3Part3

theorem check : checkPieceMoments 3 = true := by
    rw [Panels.start]
    rw [advance, p3_0]
    rw [advance, p3_1]
    rw [advance, p3_2]
    rw [advance, p3_3]
    rw [advance, p3_4]
    rw [advance, p3_5]
    rw [advance, p3_6]
    rw [advance, p3_7]
    rw [advance, p3_8]
    rw [advance, p3_9]
    rw [advance, p3_10]
    rw [advance, p3_11]
    rw [advance, p3_12]
    rw [advance, p3_13]
    rw [advance, p3_14]
    rw [advance, p3_15]
    decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M3

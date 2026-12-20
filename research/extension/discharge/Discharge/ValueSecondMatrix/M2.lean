import Discharge.ValueSecondMatrix.M2Part0
import Discharge.ValueSecondMatrix.M2Part1

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M2

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open MomentsCore M2Part0 M2Part1

theorem check : checkPieceMoments 2 = true := by
    rw [Panels.start]
    rw [advance, p2_0]
    rw [advance, p2_1]
    rw [advance, p2_2]
    rw [advance, p2_3]
    rw [advance, p2_4]
    rw [advance, p2_5]
    rw [advance, p2_6]
    rw [advance, p2_7]
    decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M2

import Discharge.ValueSecondMatrix.M1Part0

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M1

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Panels

set_option maxHeartbeats 8000000
set_option maxRecDepth 4096

open MomentsCore M1Part0

theorem check : checkPieceMoments 1 = true := by
    rw [Panels.start]
    rw [advance, p1_0]
    rw [advance, p1_1]
    rw [advance, p1_2]
    rw [advance, p1_3]
    decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M1

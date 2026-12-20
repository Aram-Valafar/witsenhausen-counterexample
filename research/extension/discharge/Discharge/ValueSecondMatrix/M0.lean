import Discharge.ValueSecondMatrix.MomentsCore

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M0

open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.MomentsCore

set_option maxHeartbeats 12000000 in
theorem check : checkPieceMoments 0 = true := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.M0

import Discharge.ValueFirstMatrix.MomentsCore

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.M2

open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.MomentsCore

set_option maxHeartbeats 4000000 in
theorem check : checkPieceMoments 2 = true := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.M2

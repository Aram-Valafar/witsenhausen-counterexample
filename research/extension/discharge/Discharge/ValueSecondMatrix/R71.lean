import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R71

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 71 = true := by decide +kernel
theorem series : chunk 71 = receipt 71 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R71

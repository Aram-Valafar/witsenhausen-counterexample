import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R58

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 58 = true := by decide +kernel
theorem series : chunk 58 = receipt 58 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R58

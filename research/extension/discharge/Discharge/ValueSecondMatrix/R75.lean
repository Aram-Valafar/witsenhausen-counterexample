import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R75

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 75 = true := by decide +kernel
theorem series : chunk 75 = receipt 75 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R75

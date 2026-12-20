import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R7

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 7 = true := by decide +kernel
theorem series : chunk 7 = receipt 7 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R7

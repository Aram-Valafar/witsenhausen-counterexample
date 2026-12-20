import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R84

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 84 = true := by decide +kernel
theorem series : chunk 84 = receipt 84 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R84

import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R69

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 69 = true := by decide +kernel
theorem series : chunk 69 = receipt 69 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R69

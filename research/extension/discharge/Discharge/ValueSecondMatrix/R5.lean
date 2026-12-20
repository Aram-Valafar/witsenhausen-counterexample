import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R5

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 5 = true := by decide +kernel
theorem series : chunk 5 = receipt 5 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R5

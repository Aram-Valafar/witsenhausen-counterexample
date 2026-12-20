import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R72

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 72 = true := by decide +kernel
theorem series : chunk 72 = receipt 72 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R72

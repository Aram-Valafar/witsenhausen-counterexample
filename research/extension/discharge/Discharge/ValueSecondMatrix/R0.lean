import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R0

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 0 = true := by decide +kernel
theorem series : chunk 0 = receipt 0 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R0

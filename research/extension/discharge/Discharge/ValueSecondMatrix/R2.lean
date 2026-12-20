import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R2

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 2 = true := by decide +kernel
theorem series : chunk 2 = receipt 2 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R2

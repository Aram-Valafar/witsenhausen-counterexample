import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R40

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 40 = true := by decide +kernel
theorem series : chunk 40 = receipt 40 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R40

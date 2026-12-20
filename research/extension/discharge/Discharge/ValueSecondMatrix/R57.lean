import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R57

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 57 = true := by decide +kernel
theorem series : chunk 57 = receipt 57 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R57

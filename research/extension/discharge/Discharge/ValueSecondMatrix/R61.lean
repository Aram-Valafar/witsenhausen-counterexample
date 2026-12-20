import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R61

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 61 = true := by decide +kernel
theorem series : chunk 61 = receipt 61 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R61

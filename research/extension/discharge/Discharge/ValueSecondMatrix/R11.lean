import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R11

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 11 = true := by decide +kernel
theorem series : chunk 11 = receipt 11 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R11

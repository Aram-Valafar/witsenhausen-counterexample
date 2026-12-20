import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R29

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 29 = true := by decide +kernel
theorem series : chunk 29 = receipt 29 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R29

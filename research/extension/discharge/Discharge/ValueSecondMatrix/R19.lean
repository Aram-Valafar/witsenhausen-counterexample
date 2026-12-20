import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R19

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 19 = true := by decide +kernel
theorem series : chunk 19 = receipt 19 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R19

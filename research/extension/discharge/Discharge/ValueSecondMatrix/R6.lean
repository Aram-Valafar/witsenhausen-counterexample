import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R6

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 6 = true := by decide +kernel
theorem series : chunk 6 = receipt 6 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R6

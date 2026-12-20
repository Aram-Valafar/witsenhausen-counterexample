import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R13

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 13 = true := by decide +kernel
theorem series : chunk 13 = receipt 13 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R13

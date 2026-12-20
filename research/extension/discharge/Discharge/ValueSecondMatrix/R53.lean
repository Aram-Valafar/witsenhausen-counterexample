import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R53

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 53 = true := by decide +kernel
theorem series : chunk 53 = receipt 53 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R53

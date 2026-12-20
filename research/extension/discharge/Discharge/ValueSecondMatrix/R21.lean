import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R21

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 21 = true := by decide +kernel
theorem series : chunk 21 = receipt 21 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R21

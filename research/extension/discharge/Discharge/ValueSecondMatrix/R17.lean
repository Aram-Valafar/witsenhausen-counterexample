import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R17

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 17 = true := by decide +kernel
theorem series : chunk 17 = receipt 17 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R17

import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R74

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 74 = true := by decide +kernel
theorem series : chunk 74 = receipt 74 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R74

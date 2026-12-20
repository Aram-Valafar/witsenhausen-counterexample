import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R65

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 65 = true := by decide +kernel
theorem series : chunk 65 = receipt 65 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R65

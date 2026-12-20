import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R85

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 85 = true := by decide +kernel
theorem series : chunk 85 = receipt 85 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R85

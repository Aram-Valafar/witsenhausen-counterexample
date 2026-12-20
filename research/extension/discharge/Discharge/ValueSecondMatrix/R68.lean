import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R68

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 68 = true := by decide +kernel
theorem series : chunk 68 = receipt 68 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R68

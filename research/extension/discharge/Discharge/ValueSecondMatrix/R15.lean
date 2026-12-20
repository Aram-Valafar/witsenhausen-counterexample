import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R15

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 15 = true := by decide +kernel
theorem series : chunk 15 = receipt 15 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R15

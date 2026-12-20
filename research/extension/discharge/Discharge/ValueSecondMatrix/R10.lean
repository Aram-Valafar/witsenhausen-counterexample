import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R10

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 10 = true := by decide +kernel
theorem series : chunk 10 = receipt 10 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R10

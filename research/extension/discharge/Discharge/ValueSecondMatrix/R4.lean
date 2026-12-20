import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R4

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 4 = true := by decide +kernel
theorem series : chunk 4 = receipt 4 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R4

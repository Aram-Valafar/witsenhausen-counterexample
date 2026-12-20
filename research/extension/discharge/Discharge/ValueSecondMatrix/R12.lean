import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R12

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 12 = true := by decide +kernel
theorem series : chunk 12 = receipt 12 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R12

import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R25

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 25 = true := by decide +kernel
theorem series : chunk 25 = receipt 25 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R25

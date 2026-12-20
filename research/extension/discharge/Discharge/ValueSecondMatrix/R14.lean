import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R14

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 14 = true := by decide +kernel
theorem series : chunk 14 = receipt 14 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R14

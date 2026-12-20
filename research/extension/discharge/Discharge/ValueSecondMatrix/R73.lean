import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R73

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 73 = true := by decide +kernel
theorem series : chunk 73 = receipt 73 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R73

import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R9

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 9 = true := by decide +kernel
theorem series : chunk 9 = receipt 9 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R9

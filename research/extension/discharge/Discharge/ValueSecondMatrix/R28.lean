import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R28

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 28 = true := by decide +kernel
theorem series : chunk 28 = receipt 28 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R28

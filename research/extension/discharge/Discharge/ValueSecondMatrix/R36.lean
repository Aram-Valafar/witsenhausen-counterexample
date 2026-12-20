import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R36

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 36 = true := by decide +kernel
theorem series : chunk 36 = receipt 36 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R36

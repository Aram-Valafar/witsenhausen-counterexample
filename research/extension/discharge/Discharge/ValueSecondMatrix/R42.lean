import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R42

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 42 = true := by decide +kernel
theorem series : chunk 42 = receipt 42 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R42

import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R34

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 34 = true := by decide +kernel
theorem series : chunk 34 = receipt 34 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R34

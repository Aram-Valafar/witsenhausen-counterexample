import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R23

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 23 = true := by decide +kernel
theorem series : chunk 23 = receipt 23 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R23

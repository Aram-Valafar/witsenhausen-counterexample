import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R30

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 30 = true := by decide +kernel
theorem series : chunk 30 = receipt 30 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R30

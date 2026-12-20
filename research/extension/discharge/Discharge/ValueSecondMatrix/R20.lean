import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R20

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 20 = true := by decide +kernel
theorem series : chunk 20 = receipt 20 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R20

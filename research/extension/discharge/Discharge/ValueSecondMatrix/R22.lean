import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R22

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 22 = true := by decide +kernel
theorem series : chunk 22 = receipt 22 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R22

import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R55

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 55 = true := by decide +kernel
theorem series : chunk 55 = receipt 55 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R55

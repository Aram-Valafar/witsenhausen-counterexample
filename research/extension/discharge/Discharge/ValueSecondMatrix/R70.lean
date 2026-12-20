import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R70

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 70 = true := by decide +kernel
theorem series : chunk 70 = receipt 70 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R70

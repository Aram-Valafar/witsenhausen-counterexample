import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R80

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 80 = true := by decide +kernel
theorem series : chunk 80 = receipt 80 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R80

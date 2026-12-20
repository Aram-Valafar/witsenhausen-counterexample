import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R50

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 50 = true := by decide +kernel
theorem series : chunk 50 = receipt 50 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R50

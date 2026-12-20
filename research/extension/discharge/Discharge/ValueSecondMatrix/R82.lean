import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R82

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 82 = true := by decide +kernel
theorem series : chunk 82 = receipt 82 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R82

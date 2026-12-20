import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R79

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 79 = true := by decide +kernel
theorem series : chunk 79 = receipt 79 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R79

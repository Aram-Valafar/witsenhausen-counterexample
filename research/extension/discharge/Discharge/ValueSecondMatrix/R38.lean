import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R38

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 38 = true := by decide +kernel
theorem series : chunk 38 = receipt 38 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R38

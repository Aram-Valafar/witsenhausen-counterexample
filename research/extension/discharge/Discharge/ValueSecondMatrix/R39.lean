import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R39

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 39 = true := by decide +kernel
theorem series : chunk 39 = receipt 39 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R39

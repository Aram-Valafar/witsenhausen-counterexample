import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R44

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 44 = true := by decide +kernel
theorem series : chunk 44 = receipt 44 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R44

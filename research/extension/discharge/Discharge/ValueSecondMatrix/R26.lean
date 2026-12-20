import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R26

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 26 = true := by decide +kernel
theorem series : chunk 26 = receipt 26 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R26

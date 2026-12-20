import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R18

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 18 = true := by decide +kernel
theorem series : chunk 18 = receipt 18 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R18

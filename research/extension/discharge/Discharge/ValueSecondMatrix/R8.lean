import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R8

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 8 = true := by decide +kernel
theorem series : chunk 8 = receipt 8 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R8

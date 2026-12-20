import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R81

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 81 = true := by decide +kernel
theorem series : chunk 81 = receipt 81 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R81

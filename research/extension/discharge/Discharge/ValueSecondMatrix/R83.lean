import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R83

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 83 = true := by decide +kernel
theorem series : chunk 83 = receipt 83 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R83

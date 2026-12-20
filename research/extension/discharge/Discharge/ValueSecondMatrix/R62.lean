import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R62

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 62 = true := by decide +kernel
theorem series : chunk 62 = receipt 62 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R62

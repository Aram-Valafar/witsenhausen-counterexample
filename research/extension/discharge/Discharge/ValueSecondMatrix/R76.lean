import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R76

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 76 = true := by decide +kernel
theorem series : chunk 76 = receipt 76 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R76

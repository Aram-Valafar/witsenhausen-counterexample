import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R63

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 63 = true := by decide +kernel
theorem series : chunk 63 = receipt 63 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R63

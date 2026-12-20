import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R41

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 41 = true := by decide +kernel
theorem series : chunk 41 = receipt 41 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R41

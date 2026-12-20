import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R47

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 47 = true := by decide +kernel
theorem series : chunk 47 = receipt 47 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R47

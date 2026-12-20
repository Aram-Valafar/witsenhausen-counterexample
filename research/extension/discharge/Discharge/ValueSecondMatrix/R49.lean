import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R49

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 49 = true := by decide +kernel
theorem series : chunk 49 = receipt 49 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R49

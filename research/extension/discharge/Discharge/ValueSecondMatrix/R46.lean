import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R46

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 46 = true := by decide +kernel
theorem series : chunk 46 = receipt 46 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R46

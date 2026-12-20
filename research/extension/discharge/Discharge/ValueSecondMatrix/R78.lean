import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R78

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 78 = true := by decide +kernel
theorem series : chunk 78 = receipt 78 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R78

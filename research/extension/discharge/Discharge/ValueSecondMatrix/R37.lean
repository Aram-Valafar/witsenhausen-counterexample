import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R37

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 37 = true := by decide +kernel
theorem series : chunk 37 = receipt 37 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R37

import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R33

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 33 = true := by decide +kernel
theorem series : chunk 33 = receipt 33 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R33

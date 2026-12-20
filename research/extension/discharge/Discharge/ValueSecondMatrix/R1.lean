import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R1

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 1 = true := by decide +kernel
theorem series : chunk 1 = receipt 1 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R1

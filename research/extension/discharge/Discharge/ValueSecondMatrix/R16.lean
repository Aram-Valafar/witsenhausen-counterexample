import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R16

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 16 = true := by decide +kernel
theorem series : chunk 16 = receipt 16 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R16

import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R32

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 32 = true := by decide +kernel
theorem series : chunk 32 = receipt 32 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R32

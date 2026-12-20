import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R64

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 64 = true := by decide +kernel
theorem series : chunk 64 = receipt 64 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R64

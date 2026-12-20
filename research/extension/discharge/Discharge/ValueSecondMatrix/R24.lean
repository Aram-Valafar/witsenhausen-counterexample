import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R24

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 24 = true := by decide +kernel
theorem series : chunk 24 = receipt 24 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R24

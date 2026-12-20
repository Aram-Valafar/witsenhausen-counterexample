import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R60

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 60 = true := by decide +kernel
theorem series : chunk 60 = receipt 60 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R60

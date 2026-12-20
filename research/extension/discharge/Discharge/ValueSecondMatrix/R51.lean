import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R51

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 51 = true := by decide +kernel
theorem series : chunk 51 = receipt 51 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R51

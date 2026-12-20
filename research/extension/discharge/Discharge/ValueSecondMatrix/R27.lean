import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R27

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 27 = true := by decide +kernel
theorem series : chunk 27 = receipt 27 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R27

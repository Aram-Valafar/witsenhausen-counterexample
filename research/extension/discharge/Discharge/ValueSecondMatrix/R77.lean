import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R77

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 77 = true := by decide +kernel
theorem series : chunk 77 = receipt 77 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R77

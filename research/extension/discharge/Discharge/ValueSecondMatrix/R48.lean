import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R48

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 48 = true := by decide +kernel
theorem series : chunk 48 = receipt 48 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R48

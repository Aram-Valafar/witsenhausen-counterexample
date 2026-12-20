import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R67

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 67 = true := by decide +kernel
theorem series : chunk 67 = receipt 67 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R67

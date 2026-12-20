import Discharge.ValueSecondAcc

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R54

open ValueSecondGrid
set_option maxHeartbeats 200000000
set_option maxRecDepth 32000

theorem grid : checkBlock 54 = true := by decide +kernel
theorem series : chunk 54 = receipt 54 := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR.R54

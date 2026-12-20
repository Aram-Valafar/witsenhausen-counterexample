import Discharge.CenterStepsCert.Q292

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands292 : RangeOK (bandsAt Q292 292) 0 841 :=
    checkRange% 0 841 5

theorem gap292 : Verified 292 := ⟨Q292, prices292, bands292⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

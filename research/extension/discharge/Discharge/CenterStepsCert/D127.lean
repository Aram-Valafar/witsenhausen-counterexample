import Discharge.CenterStepsCert.Q127

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands127 : RangeOK (bandsAt Q127 127) 0 841 :=
    checkRange% 0 841 5

theorem gap127 : Verified 127 := ⟨Q127, prices127, bands127⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

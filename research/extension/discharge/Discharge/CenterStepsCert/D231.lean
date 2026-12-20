import Discharge.CenterStepsCert.Q231

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands231 : RangeOK (bandsAt Q231 231) 0 841 :=
    checkRange% 0 841 5

theorem gap231 : Verified 231 := ⟨Q231, prices231, bands231⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

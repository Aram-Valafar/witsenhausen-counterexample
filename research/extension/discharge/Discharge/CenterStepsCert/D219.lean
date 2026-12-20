import Discharge.CenterStepsCert.Q219

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands219 : RangeOK (bandsAt Q219 219) 0 841 :=
    checkRange% 0 841 5

theorem gap219 : Verified 219 := ⟨Q219, prices219, bands219⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

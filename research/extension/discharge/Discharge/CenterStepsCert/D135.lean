import Discharge.CenterStepsCert.Q135

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands135 : RangeOK (bandsAt Q135 135) 0 841 :=
    checkRange% 0 841 5

theorem gap135 : Verified 135 := ⟨Q135, prices135, bands135⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

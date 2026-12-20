import Discharge.CenterStepsCert.Q130

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands130 : RangeOK (bandsAt Q130 130) 0 841 :=
    checkRange% 0 841 5

theorem gap130 : Verified 130 := ⟨Q130, prices130, bands130⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

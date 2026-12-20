import Discharge.CenterStepsCert.Q210

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands210 : RangeOK (bandsAt Q210 210) 0 841 :=
    checkRange% 0 841 5

theorem gap210 : Verified 210 := ⟨Q210, prices210, bands210⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

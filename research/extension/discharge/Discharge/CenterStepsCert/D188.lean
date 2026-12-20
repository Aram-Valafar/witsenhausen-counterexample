import Discharge.CenterStepsCert.Q188

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands188 : RangeOK (bandsAt Q188 188) 0 841 :=
    checkRange% 0 841 5

theorem gap188 : Verified 188 := ⟨Q188, prices188, bands188⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

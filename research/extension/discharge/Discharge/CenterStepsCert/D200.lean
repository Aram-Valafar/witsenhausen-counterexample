import Discharge.CenterStepsCert.Q200

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands200 : RangeOK (bandsAt Q200 200) 0 841 :=
    checkRange% 0 841 5

theorem gap200 : Verified 200 := ⟨Q200, prices200, bands200⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

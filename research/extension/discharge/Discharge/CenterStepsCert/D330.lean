import Discharge.CenterStepsCert.Q330

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands330 : RangeOK (bandsAt Q330 330) 0 841 :=
    checkRange% 0 841 5

theorem gap330 : Verified 330 := ⟨Q330, prices330, bands330⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

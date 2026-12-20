import Discharge.CenterStepsCert.Q264

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands264 : RangeOK (bandsAt Q264 264) 0 841 :=
    checkRange% 0 841 5

theorem gap264 : Verified 264 := ⟨Q264, prices264, bands264⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

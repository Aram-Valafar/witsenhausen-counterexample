import Discharge.CenterStepsCert.Q303

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands303 : RangeOK (bandsAt Q303 303) 0 841 :=
    checkRange% 0 841 5

theorem gap303 : Verified 303 := ⟨Q303, prices303, bands303⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

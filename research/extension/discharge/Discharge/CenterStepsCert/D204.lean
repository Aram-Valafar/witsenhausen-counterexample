import Discharge.CenterStepsCert.Q204

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands204 : RangeOK (bandsAt Q204 204) 0 841 :=
    checkRange% 0 841 5

theorem gap204 : Verified 204 := ⟨Q204, prices204, bands204⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

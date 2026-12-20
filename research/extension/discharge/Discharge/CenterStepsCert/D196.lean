import Discharge.CenterStepsCert.Q196

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands196 : RangeOK (bandsAt Q196 196) 0 841 :=
    checkRange% 0 841 5

theorem gap196 : Verified 196 := ⟨Q196, prices196, bands196⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

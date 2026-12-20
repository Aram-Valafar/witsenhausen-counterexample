import Discharge.CenterStepsCert.Q349

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands349 : RangeOK (bandsAt Q349 349) 0 841 :=
    checkRange% 0 841 5

theorem gap349 : Verified 349 := ⟨Q349, prices349, bands349⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

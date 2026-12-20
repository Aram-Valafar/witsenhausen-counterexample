import Discharge.CenterStepsCert.Q248

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands248 : RangeOK (bandsAt Q248 248) 0 841 :=
    checkRange% 0 841 5

theorem gap248 : Verified 248 := ⟨Q248, prices248, bands248⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

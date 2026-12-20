import Discharge.CenterStepsCert.Q302

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands302 : RangeOK (bandsAt Q302 302) 0 841 :=
    checkRange% 0 841 5

theorem gap302 : Verified 302 := ⟨Q302, prices302, bands302⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

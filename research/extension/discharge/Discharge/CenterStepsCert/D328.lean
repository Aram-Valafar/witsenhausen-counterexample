import Discharge.CenterStepsCert.Q328

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands328 : RangeOK (bandsAt Q328 328) 0 841 :=
    checkRange% 0 841 5

theorem gap328 : Verified 328 := ⟨Q328, prices328, bands328⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

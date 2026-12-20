import Discharge.CenterStepsCert.Q232

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands232 : RangeOK (bandsAt Q232 232) 0 841 :=
    checkRange% 0 841 5

theorem gap232 : Verified 232 := ⟨Q232, prices232, bands232⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

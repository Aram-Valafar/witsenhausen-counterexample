import Discharge.CenterStepsCert.Q226

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands226 : RangeOK (bandsAt Q226 226) 0 841 :=
    checkRange% 0 841 5

theorem gap226 : Verified 226 := ⟨Q226, prices226, bands226⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

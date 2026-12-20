import Discharge.CenterStepsCert.Q216

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands216 : RangeOK (bandsAt Q216 216) 0 841 :=
    checkRange% 0 841 5

theorem gap216 : Verified 216 := ⟨Q216, prices216, bands216⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

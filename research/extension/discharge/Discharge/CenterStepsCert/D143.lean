import Discharge.CenterStepsCert.Q143

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands143 : RangeOK (bandsAt Q143 143) 0 841 :=
    checkRange% 0 841 5

theorem gap143 : Verified 143 := ⟨Q143, prices143, bands143⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

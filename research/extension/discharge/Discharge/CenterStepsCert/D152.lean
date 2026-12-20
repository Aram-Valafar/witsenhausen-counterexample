import Discharge.CenterStepsCert.Q152

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands152 : RangeOK (bandsAt Q152 152) 0 841 :=
    checkRange% 0 841 5

theorem gap152 : Verified 152 := ⟨Q152, prices152, bands152⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

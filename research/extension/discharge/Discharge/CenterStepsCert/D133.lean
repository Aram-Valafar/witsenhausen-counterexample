import Discharge.CenterStepsCert.Q133

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands133 : RangeOK (bandsAt Q133 133) 0 841 :=
    checkRange% 0 841 5

theorem gap133 : Verified 133 := ⟨Q133, prices133, bands133⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

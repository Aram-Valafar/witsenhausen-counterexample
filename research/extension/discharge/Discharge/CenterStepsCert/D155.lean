import Discharge.CenterStepsCert.Q155

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands155 : RangeOK (bandsAt Q155 155) 0 841 :=
    checkRange% 0 841 5

theorem gap155 : Verified 155 := ⟨Q155, prices155, bands155⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

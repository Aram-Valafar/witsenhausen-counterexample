import Discharge.CenterStepsCert.Q126

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands126 : RangeOK (bandsAt Q126 126) 0 841 :=
    checkRange% 0 841 5

theorem gap126 : Verified 126 := ⟨Q126, prices126, bands126⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

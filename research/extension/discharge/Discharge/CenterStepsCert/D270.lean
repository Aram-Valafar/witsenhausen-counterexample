import Discharge.CenterStepsCert.Q270

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands270 : RangeOK (bandsAt Q270 270) 0 841 :=
    checkRange% 0 841 5

theorem gap270 : Verified 270 := ⟨Q270, prices270, bands270⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

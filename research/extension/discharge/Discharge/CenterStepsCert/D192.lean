import Discharge.CenterStepsCert.Q192

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands192 : RangeOK (bandsAt Q192 192) 0 841 :=
    checkRange% 0 841 5

theorem gap192 : Verified 192 := ⟨Q192, prices192, bands192⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

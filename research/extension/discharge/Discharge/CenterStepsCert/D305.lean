import Discharge.CenterStepsCert.Q305

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands305 : RangeOK (bandsAt Q305 305) 0 841 :=
    checkRange% 0 841 5

theorem gap305 : Verified 305 := ⟨Q305, prices305, bands305⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

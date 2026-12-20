import Discharge.CenterStepsCert.Q164

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands164 : RangeOK (bandsAt Q164 164) 0 841 :=
    checkRange% 0 841 5

theorem gap164 : Verified 164 := ⟨Q164, prices164, bands164⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

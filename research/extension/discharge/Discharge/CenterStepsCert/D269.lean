import Discharge.CenterStepsCert.Q269

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands269 : RangeOK (bandsAt Q269 269) 0 841 :=
    checkRange% 0 841 5

theorem gap269 : Verified 269 := ⟨Q269, prices269, bands269⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

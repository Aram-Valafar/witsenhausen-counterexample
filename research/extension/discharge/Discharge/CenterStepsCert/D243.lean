import Discharge.CenterStepsCert.Q243

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands243 : RangeOK (bandsAt Q243 243) 0 841 :=
    checkRange% 0 841 5

theorem gap243 : Verified 243 := ⟨Q243, prices243, bands243⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

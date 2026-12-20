import Discharge.CenterStepsCert.Q183

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands183 : RangeOK (bandsAt Q183 183) 0 841 :=
    checkRange% 0 841 5

theorem gap183 : Verified 183 := ⟨Q183, prices183, bands183⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

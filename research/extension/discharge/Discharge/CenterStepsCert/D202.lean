import Discharge.CenterStepsCert.Q202

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands202 : RangeOK (bandsAt Q202 202) 0 841 :=
    checkRange% 0 841 5

theorem gap202 : Verified 202 := ⟨Q202, prices202, bands202⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

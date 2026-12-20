import Discharge.CenterStepsCert.Q147

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands147 : RangeOK (bandsAt Q147 147) 0 841 :=
    checkRange% 0 841 5

theorem gap147 : Verified 147 := ⟨Q147, prices147, bands147⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

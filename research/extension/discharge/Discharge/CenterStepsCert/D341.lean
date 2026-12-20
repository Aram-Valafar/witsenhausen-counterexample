import Discharge.CenterStepsCert.Q341

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands341 : RangeOK (bandsAt Q341 341) 0 841 :=
    checkRange% 0 841 5

theorem gap341 : Verified 341 := ⟨Q341, prices341, bands341⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

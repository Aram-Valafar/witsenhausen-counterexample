import Discharge.CenterStepsCert.Q225

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands225 : RangeOK (bandsAt Q225 225) 0 841 :=
    checkRange% 0 841 5

theorem gap225 : Verified 225 := ⟨Q225, prices225, bands225⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

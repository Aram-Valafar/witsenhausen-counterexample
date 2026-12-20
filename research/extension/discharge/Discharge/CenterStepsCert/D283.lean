import Discharge.CenterStepsCert.Q283

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands283 : RangeOK (bandsAt Q283 283) 0 841 :=
    checkRange% 0 841 5

theorem gap283 : Verified 283 := ⟨Q283, prices283, bands283⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

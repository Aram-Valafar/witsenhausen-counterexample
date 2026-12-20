import Discharge.CenterStepsCert.Q310

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands310 : RangeOK (bandsAt Q310 310) 0 841 :=
    checkRange% 0 841 5

theorem gap310 : Verified 310 := ⟨Q310, prices310, bands310⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q280

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands280 : RangeOK (bandsAt Q280 280) 0 841 :=
    checkRange% 0 841 5

theorem gap280 : Verified 280 := ⟨Q280, prices280, bands280⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q334

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands334 : RangeOK (bandsAt Q334 334) 0 841 :=
    checkRange% 0 841 5

theorem gap334 : Verified 334 := ⟨Q334, prices334, bands334⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

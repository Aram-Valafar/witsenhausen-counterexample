import Discharge.CenterStepsCert.Q286

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands286 : RangeOK (bandsAt Q286 286) 0 841 :=
    checkRange% 0 841 5

theorem gap286 : Verified 286 := ⟨Q286, prices286, bands286⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

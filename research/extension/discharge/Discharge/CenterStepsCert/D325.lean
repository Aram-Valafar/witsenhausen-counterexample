import Discharge.CenterStepsCert.Q325

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands325 : RangeOK (bandsAt Q325 325) 0 841 :=
    checkRange% 0 841 5

theorem gap325 : Verified 325 := ⟨Q325, prices325, bands325⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

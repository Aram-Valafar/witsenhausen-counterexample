import Discharge.CenterStepsCert.Q294

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands294 : RangeOK (bandsAt Q294 294) 0 841 :=
    checkRange% 0 841 5

theorem gap294 : Verified 294 := ⟨Q294, prices294, bands294⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

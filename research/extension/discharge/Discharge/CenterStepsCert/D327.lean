import Discharge.CenterStepsCert.Q327

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands327 : RangeOK (bandsAt Q327 327) 0 841 :=
    checkRange% 0 841 5

theorem gap327 : Verified 327 := ⟨Q327, prices327, bands327⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

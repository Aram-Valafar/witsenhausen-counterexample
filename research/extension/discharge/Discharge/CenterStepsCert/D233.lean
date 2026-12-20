import Discharge.CenterStepsCert.Q233

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands233 : RangeOK (bandsAt Q233 233) 0 841 :=
    checkRange% 0 841 5

theorem gap233 : Verified 233 := ⟨Q233, prices233, bands233⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

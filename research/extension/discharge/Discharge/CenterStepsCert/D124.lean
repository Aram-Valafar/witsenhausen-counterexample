import Discharge.CenterStepsCert.Q124

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands124 : RangeOK (bandsAt Q124 124) 0 841 :=
    checkRange% 0 841 5

theorem gap124 : Verified 124 := ⟨Q124, prices124, bands124⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

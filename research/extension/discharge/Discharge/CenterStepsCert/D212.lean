import Discharge.CenterStepsCert.Q212

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands212 : RangeOK (bandsAt Q212 212) 0 841 :=
    checkRange% 0 841 5

theorem gap212 : Verified 212 := ⟨Q212, prices212, bands212⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

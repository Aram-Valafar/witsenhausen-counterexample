import Discharge.CenterStepsCert.Q347

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands347 : RangeOK (bandsAt Q347 347) 0 841 :=
    checkRange% 0 841 5

theorem gap347 : Verified 347 := ⟨Q347, prices347, bands347⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q351

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands351 : RangeOK (bandsAt Q351 351) 0 841 :=
    checkRange% 0 841 5

theorem gap351 : Verified 351 := ⟨Q351, prices351, bands351⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

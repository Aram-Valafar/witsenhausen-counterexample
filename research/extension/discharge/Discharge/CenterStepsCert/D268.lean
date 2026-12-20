import Discharge.CenterStepsCert.Q268

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands268 : RangeOK (bandsAt Q268 268) 0 841 :=
    checkRange% 0 841 5

theorem gap268 : Verified 268 := ⟨Q268, prices268, bands268⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

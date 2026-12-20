import Discharge.CenterStepsCert.Q291

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands291 : RangeOK (bandsAt Q291 291) 0 841 :=
    checkRange% 0 841 5

theorem gap291 : Verified 291 := ⟨Q291, prices291, bands291⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

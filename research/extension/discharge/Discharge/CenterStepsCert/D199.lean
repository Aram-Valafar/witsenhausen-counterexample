import Discharge.CenterStepsCert.Q199

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands199 : RangeOK (bandsAt Q199 199) 0 841 :=
    checkRange% 0 841 5

theorem gap199 : Verified 199 := ⟨Q199, prices199, bands199⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q311

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands311 : RangeOK (bandsAt Q311 311) 0 841 :=
    checkRange% 0 841 5

theorem gap311 : Verified 311 := ⟨Q311, prices311, bands311⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

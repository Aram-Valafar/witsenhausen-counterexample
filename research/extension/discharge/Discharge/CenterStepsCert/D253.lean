import Discharge.CenterStepsCert.Q253

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands253 : RangeOK (bandsAt Q253 253) 0 841 :=
    checkRange% 0 841 5

theorem gap253 : Verified 253 := ⟨Q253, prices253, bands253⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

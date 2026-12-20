import Discharge.CenterStepsCert.Q245

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands245 : RangeOK (bandsAt Q245 245) 0 841 :=
    checkRange% 0 841 5

theorem gap245 : Verified 245 := ⟨Q245, prices245, bands245⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

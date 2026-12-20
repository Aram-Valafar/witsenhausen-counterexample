import Discharge.CenterStepsCert.Q230

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands230 : RangeOK (bandsAt Q230 230) 0 841 :=
    checkRange% 0 841 5

theorem gap230 : Verified 230 := ⟨Q230, prices230, bands230⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

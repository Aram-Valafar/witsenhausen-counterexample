import Discharge.CenterStepsCert.Q284

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands284 : RangeOK (bandsAt Q284 284) 0 841 :=
    checkRange% 0 841 5

theorem gap284 : Verified 284 := ⟨Q284, prices284, bands284⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

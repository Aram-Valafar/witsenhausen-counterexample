import Discharge.CenterStepsCert.Q241

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands241 : RangeOK (bandsAt Q241 241) 0 841 :=
    checkRange% 0 841 5

theorem gap241 : Verified 241 := ⟨Q241, prices241, bands241⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

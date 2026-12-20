import Discharge.CenterStepsCert.Q274

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands274 : RangeOK (bandsAt Q274 274) 0 841 :=
    checkRange% 0 841 5

theorem gap274 : Verified 274 := ⟨Q274, prices274, bands274⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

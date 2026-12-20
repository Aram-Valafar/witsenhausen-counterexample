import Discharge.CenterStepsCert.Q342

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands342 : RangeOK (bandsAt Q342 342) 0 841 :=
    checkRange% 0 841 5

theorem gap342 : Verified 342 := ⟨Q342, prices342, bands342⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

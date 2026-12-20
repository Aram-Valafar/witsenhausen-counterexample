import Discharge.CenterStepsCert.Q312

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands312 : RangeOK (bandsAt Q312 312) 0 841 :=
    checkRange% 0 841 5

theorem gap312 : Verified 312 := ⟨Q312, prices312, bands312⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

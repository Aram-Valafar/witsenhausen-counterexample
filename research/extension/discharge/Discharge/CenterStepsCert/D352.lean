import Discharge.CenterStepsCert.Q352

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands352 : RangeOK (bandsAt Q352 352) 0 841 :=
    checkRange% 0 841 5

theorem gap352 : Verified 352 := ⟨Q352, prices352, bands352⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

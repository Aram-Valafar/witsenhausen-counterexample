import Discharge.CenterStepsCert.Q295

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands295 : RangeOK (bandsAt Q295 295) 0 841 :=
    checkRange% 0 841 5

theorem gap295 : Verified 295 := ⟨Q295, prices295, bands295⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

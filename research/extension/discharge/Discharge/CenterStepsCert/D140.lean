import Discharge.CenterStepsCert.Q140

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands140 : RangeOK (bandsAt Q140 140) 0 841 :=
    checkRange% 0 841 5

theorem gap140 : Verified 140 := ⟨Q140, prices140, bands140⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

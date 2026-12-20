import Discharge.CenterStepsCert.Q122

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands122 : RangeOK (bandsAt Q122 122) 0 841 :=
    checkRange% 0 841 5

theorem gap122 : Verified 122 := ⟨Q122, prices122, bands122⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

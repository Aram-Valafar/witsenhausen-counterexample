import Discharge.CenterStepsCert.Q184

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands184 : RangeOK (bandsAt Q184 184) 0 841 :=
    checkRange% 0 841 5

theorem gap184 : Verified 184 := ⟨Q184, prices184, bands184⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

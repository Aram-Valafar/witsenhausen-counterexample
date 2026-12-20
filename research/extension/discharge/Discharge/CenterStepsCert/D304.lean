import Discharge.CenterStepsCert.Q304

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands304 : RangeOK (bandsAt Q304 304) 0 841 :=
    checkRange% 0 841 5

theorem gap304 : Verified 304 := ⟨Q304, prices304, bands304⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

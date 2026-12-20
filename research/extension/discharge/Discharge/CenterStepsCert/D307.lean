import Discharge.CenterStepsCert.Q307

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands307 : RangeOK (bandsAt Q307 307) 0 841 :=
    checkRange% 0 841 5

theorem gap307 : Verified 307 := ⟨Q307, prices307, bands307⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

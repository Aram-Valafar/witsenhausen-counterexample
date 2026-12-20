import Discharge.CenterStepsCert.Q159

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands159 : RangeOK (bandsAt Q159 159) 0 841 :=
    checkRange% 0 841 5

theorem gap159 : Verified 159 := ⟨Q159, prices159, bands159⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

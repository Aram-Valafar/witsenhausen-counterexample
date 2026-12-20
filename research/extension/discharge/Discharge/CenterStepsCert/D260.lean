import Discharge.CenterStepsCert.Q260

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands260 : RangeOK (bandsAt Q260 260) 0 841 :=
    checkRange% 0 841 5

theorem gap260 : Verified 260 := ⟨Q260, prices260, bands260⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q156

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands156 : RangeOK (bandsAt Q156 156) 0 841 :=
    checkRange% 0 841 5

theorem gap156 : Verified 156 := ⟨Q156, prices156, bands156⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

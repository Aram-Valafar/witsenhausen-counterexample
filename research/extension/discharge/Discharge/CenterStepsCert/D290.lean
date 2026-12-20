import Discharge.CenterStepsCert.Q290

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands290 : RangeOK (bandsAt Q290 290) 0 841 :=
    checkRange% 0 841 5

theorem gap290 : Verified 290 := ⟨Q290, prices290, bands290⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

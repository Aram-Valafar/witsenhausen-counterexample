import Discharge.CenterStepsCert.Q158

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands158 : RangeOK (bandsAt Q158 158) 0 841 :=
    checkRange% 0 841 5

theorem gap158 : Verified 158 := ⟨Q158, prices158, bands158⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

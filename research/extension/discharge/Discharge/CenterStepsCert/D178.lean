import Discharge.CenterStepsCert.Q178

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands178 : RangeOK (bandsAt Q178 178) 0 841 :=
    checkRange% 0 841 5

theorem gap178 : Verified 178 := ⟨Q178, prices178, bands178⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

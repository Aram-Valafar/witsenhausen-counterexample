import Discharge.CenterStepsCert.Q288

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands288 : RangeOK (bandsAt Q288 288) 0 841 :=
    checkRange% 0 841 5

theorem gap288 : Verified 288 := ⟨Q288, prices288, bands288⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

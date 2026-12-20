import Discharge.CenterStepsCert.Q266

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands266 : RangeOK (bandsAt Q266 266) 0 841 :=
    checkRange% 0 841 5

theorem gap266 : Verified 266 := ⟨Q266, prices266, bands266⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

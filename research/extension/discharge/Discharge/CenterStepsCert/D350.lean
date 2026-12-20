import Discharge.CenterStepsCert.Q350

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands350 : RangeOK (bandsAt Q350 350) 0 841 :=
    checkRange% 0 841 5

theorem gap350 : Verified 350 := ⟨Q350, prices350, bands350⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

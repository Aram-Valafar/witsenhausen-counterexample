import Discharge.CenterStepsCert.Q315

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands315 : RangeOK (bandsAt Q315 315) 0 841 :=
    checkRange% 0 841 5

theorem gap315 : Verified 315 := ⟨Q315, prices315, bands315⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

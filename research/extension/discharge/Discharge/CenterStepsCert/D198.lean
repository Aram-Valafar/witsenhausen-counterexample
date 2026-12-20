import Discharge.CenterStepsCert.Q198

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands198 : RangeOK (bandsAt Q198 198) 0 841 :=
    checkRange% 0 841 5

theorem gap198 : Verified 198 := ⟨Q198, prices198, bands198⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

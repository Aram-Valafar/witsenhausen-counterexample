import Discharge.CenterStepsCert.Q319

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands319 : RangeOK (bandsAt Q319 319) 0 841 :=
    checkRange% 0 841 5

theorem gap319 : Verified 319 := ⟨Q319, prices319, bands319⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

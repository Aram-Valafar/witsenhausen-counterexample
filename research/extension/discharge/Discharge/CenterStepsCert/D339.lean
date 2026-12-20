import Discharge.CenterStepsCert.Q339

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands339 : RangeOK (bandsAt Q339 339) 0 841 :=
    checkRange% 0 841 5

theorem gap339 : Verified 339 := ⟨Q339, prices339, bands339⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

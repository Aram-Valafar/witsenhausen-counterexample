import Discharge.CenterStepsCert.Q285

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands285 : RangeOK (bandsAt Q285 285) 0 841 :=
    checkRange% 0 841 5

theorem gap285 : Verified 285 := ⟨Q285, prices285, bands285⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

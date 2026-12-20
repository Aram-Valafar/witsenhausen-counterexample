import Discharge.CenterStepsCert.Q218

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands218 : RangeOK (bandsAt Q218 218) 0 841 :=
    checkRange% 0 841 5

theorem gap218 : Verified 218 := ⟨Q218, prices218, bands218⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

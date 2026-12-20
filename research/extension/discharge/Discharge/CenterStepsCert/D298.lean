import Discharge.CenterStepsCert.Q298

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands298 : RangeOK (bandsAt Q298 298) 0 841 :=
    checkRange% 0 841 5

theorem gap298 : Verified 298 := ⟨Q298, prices298, bands298⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

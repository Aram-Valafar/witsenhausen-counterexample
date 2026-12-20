import Discharge.CenterStepsCert.Q333

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands333 : RangeOK (bandsAt Q333 333) 0 841 :=
    checkRange% 0 841 5

theorem gap333 : Verified 333 := ⟨Q333, prices333, bands333⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

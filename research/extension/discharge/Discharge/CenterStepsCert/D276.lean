import Discharge.CenterStepsCert.Q276

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands276 : RangeOK (bandsAt Q276 276) 0 841 :=
    checkRange% 0 841 5

theorem gap276 : Verified 276 := ⟨Q276, prices276, bands276⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

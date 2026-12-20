import Discharge.CenterStepsCert.Q314

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands314 : RangeOK (bandsAt Q314 314) 0 841 :=
    checkRange% 0 841 5

theorem gap314 : Verified 314 := ⟨Q314, prices314, bands314⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

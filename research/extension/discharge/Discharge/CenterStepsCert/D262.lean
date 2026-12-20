import Discharge.CenterStepsCert.Q262

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands262 : RangeOK (bandsAt Q262 262) 0 841 :=
    checkRange% 0 841 5

theorem gap262 : Verified 262 := ⟨Q262, prices262, bands262⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

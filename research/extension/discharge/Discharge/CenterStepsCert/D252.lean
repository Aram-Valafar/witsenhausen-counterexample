import Discharge.CenterStepsCert.Q252

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands252 : RangeOK (bandsAt Q252 252) 0 841 :=
    checkRange% 0 841 5

theorem gap252 : Verified 252 := ⟨Q252, prices252, bands252⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

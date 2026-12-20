import Discharge.CenterStepsCert.Q263

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands263 : RangeOK (bandsAt Q263 263) 0 841 :=
    checkRange% 0 841 5

theorem gap263 : Verified 263 := ⟨Q263, prices263, bands263⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

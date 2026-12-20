import Discharge.CenterStepsCert.Q235

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands235 : RangeOK (bandsAt Q235 235) 0 841 :=
    checkRange% 0 841 5

theorem gap235 : Verified 235 := ⟨Q235, prices235, bands235⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q161

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands161 : RangeOK (bandsAt Q161 161) 0 841 :=
    checkRange% 0 841 5

theorem gap161 : Verified 161 := ⟨Q161, prices161, bands161⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

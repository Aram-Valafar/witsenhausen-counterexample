import Discharge.CenterStepsCert.Q240

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands240 : RangeOK (bandsAt Q240 240) 0 841 :=
    checkRange% 0 841 5

theorem gap240 : Verified 240 := ⟨Q240, prices240, bands240⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

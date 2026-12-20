import Discharge.CenterStepsCert.Q197

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands197 : RangeOK (bandsAt Q197 197) 0 841 :=
    checkRange% 0 841 5

theorem gap197 : Verified 197 := ⟨Q197, prices197, bands197⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

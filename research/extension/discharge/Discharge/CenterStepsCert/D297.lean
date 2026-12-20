import Discharge.CenterStepsCert.Q297

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands297 : RangeOK (bandsAt Q297 297) 0 841 :=
    checkRange% 0 841 5

theorem gap297 : Verified 297 := ⟨Q297, prices297, bands297⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q209

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands209 : RangeOK (bandsAt Q209 209) 0 841 :=
    checkRange% 0 841 5

theorem gap209 : Verified 209 := ⟨Q209, prices209, bands209⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

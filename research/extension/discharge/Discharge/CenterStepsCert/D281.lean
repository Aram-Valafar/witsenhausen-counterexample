import Discharge.CenterStepsCert.Q281

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands281 : RangeOK (bandsAt Q281 281) 0 841 :=
    checkRange% 0 841 5

theorem gap281 : Verified 281 := ⟨Q281, prices281, bands281⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

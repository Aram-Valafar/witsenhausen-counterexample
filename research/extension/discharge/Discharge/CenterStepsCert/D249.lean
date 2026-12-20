import Discharge.CenterStepsCert.Q249

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands249 : RangeOK (bandsAt Q249 249) 0 841 :=
    checkRange% 0 841 5

theorem gap249 : Verified 249 := ⟨Q249, prices249, bands249⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

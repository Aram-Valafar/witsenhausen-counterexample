import Discharge.CenterStepsCert.Q185

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands185 : RangeOK (bandsAt Q185 185) 0 841 :=
    checkRange% 0 841 5

theorem gap185 : Verified 185 := ⟨Q185, prices185, bands185⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

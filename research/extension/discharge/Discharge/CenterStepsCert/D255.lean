import Discharge.CenterStepsCert.Q255

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands255 : RangeOK (bandsAt Q255 255) 0 841 :=
    checkRange% 0 841 5

theorem gap255 : Verified 255 := ⟨Q255, prices255, bands255⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

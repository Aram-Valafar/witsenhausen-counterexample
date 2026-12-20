import Discharge.CenterStepsCert.Q278

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands278 : RangeOK (bandsAt Q278 278) 0 841 :=
    checkRange% 0 841 5

theorem gap278 : Verified 278 := ⟨Q278, prices278, bands278⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

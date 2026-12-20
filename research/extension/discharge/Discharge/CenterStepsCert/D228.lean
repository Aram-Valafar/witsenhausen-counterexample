import Discharge.CenterStepsCert.Q228

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands228 : RangeOK (bandsAt Q228 228) 0 841 :=
    checkRange% 0 841 5

theorem gap228 : Verified 228 := ⟨Q228, prices228, bands228⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

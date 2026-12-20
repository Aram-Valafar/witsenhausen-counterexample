import Discharge.CenterStepsCert.Q142

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands142 : RangeOK (bandsAt Q142 142) 0 841 :=
    checkRange% 0 841 5

theorem gap142 : Verified 142 := ⟨Q142, prices142, bands142⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q173

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands173 : RangeOK (bandsAt Q173 173) 0 841 :=
    checkRange% 0 841 5

theorem gap173 : Verified 173 := ⟨Q173, prices173, bands173⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

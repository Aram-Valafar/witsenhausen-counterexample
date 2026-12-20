import Discharge.CenterStepsCert.Q337

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands337 : RangeOK (bandsAt Q337 337) 0 841 :=
    checkRange% 0 841 5

theorem gap337 : Verified 337 := ⟨Q337, prices337, bands337⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

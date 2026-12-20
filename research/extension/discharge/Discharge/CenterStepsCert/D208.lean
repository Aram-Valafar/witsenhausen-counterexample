import Discharge.CenterStepsCert.Q208

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands208 : RangeOK (bandsAt Q208 208) 0 841 :=
    checkRange% 0 841 5

theorem gap208 : Verified 208 := ⟨Q208, prices208, bands208⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q267

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands267 : RangeOK (bandsAt Q267 267) 0 841 :=
    checkRange% 0 841 5

theorem gap267 : Verified 267 := ⟨Q267, prices267, bands267⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

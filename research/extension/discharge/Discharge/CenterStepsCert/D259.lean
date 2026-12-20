import Discharge.CenterStepsCert.Q259

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands259 : RangeOK (bandsAt Q259 259) 0 841 :=
    checkRange% 0 841 5

theorem gap259 : Verified 259 := ⟨Q259, prices259, bands259⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

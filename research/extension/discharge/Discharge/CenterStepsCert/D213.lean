import Discharge.CenterStepsCert.Q213

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands213 : RangeOK (bandsAt Q213 213) 0 841 :=
    checkRange% 0 841 5

theorem gap213 : Verified 213 := ⟨Q213, prices213, bands213⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

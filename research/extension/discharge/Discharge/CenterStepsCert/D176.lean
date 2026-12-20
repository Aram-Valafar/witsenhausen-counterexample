import Discharge.CenterStepsCert.Q176

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands176 : RangeOK (bandsAt Q176 176) 0 841 :=
    checkRange% 0 841 5

theorem gap176 : Verified 176 := ⟨Q176, prices176, bands176⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

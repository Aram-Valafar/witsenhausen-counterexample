import Discharge.CenterStepsCert.Q186

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands186 : RangeOK (bandsAt Q186 186) 0 841 :=
    checkRange% 0 841 5

theorem gap186 : Verified 186 := ⟨Q186, prices186, bands186⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

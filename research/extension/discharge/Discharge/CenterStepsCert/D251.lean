import Discharge.CenterStepsCert.Q251

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands251 : RangeOK (bandsAt Q251 251) 0 841 :=
    checkRange% 0 841 5

theorem gap251 : Verified 251 := ⟨Q251, prices251, bands251⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

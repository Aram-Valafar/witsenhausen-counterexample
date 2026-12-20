import Discharge.CenterStepsCert.Q282

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands282 : RangeOK (bandsAt Q282 282) 0 841 :=
    checkRange% 0 841 5

theorem gap282 : Verified 282 := ⟨Q282, prices282, bands282⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q329

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands329 : RangeOK (bandsAt Q329 329) 0 841 :=
    checkRange% 0 841 5

theorem gap329 : Verified 329 := ⟨Q329, prices329, bands329⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

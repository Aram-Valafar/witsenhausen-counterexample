import Discharge.CenterStepsCert.Q344

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands344 : RangeOK (bandsAt Q344 344) 0 841 :=
    checkRange% 0 841 5

theorem gap344 : Verified 344 := ⟨Q344, prices344, bands344⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

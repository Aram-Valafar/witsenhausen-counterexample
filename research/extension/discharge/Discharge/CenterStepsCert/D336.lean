import Discharge.CenterStepsCert.Q336

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands336 : RangeOK (bandsAt Q336 336) 0 841 :=
    checkRange% 0 841 5

theorem gap336 : Verified 336 := ⟨Q336, prices336, bands336⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

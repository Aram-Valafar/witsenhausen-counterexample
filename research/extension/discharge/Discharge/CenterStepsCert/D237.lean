import Discharge.CenterStepsCert.Q237

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands237 : RangeOK (bandsAt Q237 237) 0 841 :=
    checkRange% 0 841 5

theorem gap237 : Verified 237 := ⟨Q237, prices237, bands237⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q175

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands175 : RangeOK (bandsAt Q175 175) 0 841 :=
    checkRange% 0 841 5

theorem gap175 : Verified 175 := ⟨Q175, prices175, bands175⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

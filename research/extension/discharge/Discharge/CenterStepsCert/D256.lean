import Discharge.CenterStepsCert.Q256

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands256 : RangeOK (bandsAt Q256 256) 0 841 :=
    checkRange% 0 841 5

theorem gap256 : Verified 256 := ⟨Q256, prices256, bands256⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

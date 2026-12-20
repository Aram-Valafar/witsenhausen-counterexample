import Discharge.CenterStepsCert.Q137

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands137 : RangeOK (bandsAt Q137 137) 0 841 :=
    checkRange% 0 841 5

theorem gap137 : Verified 137 := ⟨Q137, prices137, bands137⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

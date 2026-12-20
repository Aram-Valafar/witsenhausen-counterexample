import Discharge.CenterStepsCert.Q128

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands128 : RangeOK (bandsAt Q128 128) 0 841 :=
    checkRange% 0 841 5

theorem gap128 : Verified 128 := ⟨Q128, prices128, bands128⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

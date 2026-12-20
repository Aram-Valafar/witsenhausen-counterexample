import Discharge.CenterStepsCert.Q254

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands254 : RangeOK (bandsAt Q254 254) 0 841 :=
    checkRange% 0 841 5

theorem gap254 : Verified 254 := ⟨Q254, prices254, bands254⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

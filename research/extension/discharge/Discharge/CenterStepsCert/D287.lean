import Discharge.CenterStepsCert.Q287

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands287 : RangeOK (bandsAt Q287 287) 0 841 :=
    checkRange% 0 841 5

theorem gap287 : Verified 287 := ⟨Q287, prices287, bands287⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

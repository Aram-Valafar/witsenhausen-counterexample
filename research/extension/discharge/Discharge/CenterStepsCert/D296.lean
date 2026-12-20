import Discharge.CenterStepsCert.Q296

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands296 : RangeOK (bandsAt Q296 296) 0 841 :=
    checkRange% 0 841 5

theorem gap296 : Verified 296 := ⟨Q296, prices296, bands296⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

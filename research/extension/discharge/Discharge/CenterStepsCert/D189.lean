import Discharge.CenterStepsCert.Q189

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands189 : RangeOK (bandsAt Q189 189) 0 841 :=
    checkRange% 0 841 5

theorem gap189 : Verified 189 := ⟨Q189, prices189, bands189⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

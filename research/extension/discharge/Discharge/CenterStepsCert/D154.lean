import Discharge.CenterStepsCert.Q154

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands154 : RangeOK (bandsAt Q154 154) 0 841 :=
    checkRange% 0 841 5

theorem gap154 : Verified 154 := ⟨Q154, prices154, bands154⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

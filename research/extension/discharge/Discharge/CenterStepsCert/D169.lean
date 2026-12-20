import Discharge.CenterStepsCert.Q169

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands169 : RangeOK (bandsAt Q169 169) 0 841 :=
    checkRange% 0 841 5

theorem gap169 : Verified 169 := ⟨Q169, prices169, bands169⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

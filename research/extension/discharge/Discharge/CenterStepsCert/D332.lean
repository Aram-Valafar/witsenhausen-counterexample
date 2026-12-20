import Discharge.CenterStepsCert.Q332

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands332 : RangeOK (bandsAt Q332 332) 0 841 :=
    checkRange% 0 841 5

theorem gap332 : Verified 332 := ⟨Q332, prices332, bands332⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

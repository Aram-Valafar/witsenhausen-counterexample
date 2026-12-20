import Discharge.CenterStepsCert.Q160

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands160 : RangeOK (bandsAt Q160 160) 0 841 :=
    checkRange% 0 841 5

theorem gap160 : Verified 160 := ⟨Q160, prices160, bands160⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

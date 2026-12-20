import Discharge.CenterStepsCert.Q150

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands150 : RangeOK (bandsAt Q150 150) 0 841 :=
    checkRange% 0 841 5

theorem gap150 : Verified 150 := ⟨Q150, prices150, bands150⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

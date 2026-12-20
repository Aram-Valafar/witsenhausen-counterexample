import Discharge.CenterStepsCert.Q217

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands217 : RangeOK (bandsAt Q217 217) 0 841 :=
    checkRange% 0 841 5

theorem gap217 : Verified 217 := ⟨Q217, prices217, bands217⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

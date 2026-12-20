import Discharge.CenterStepsCert.Q181

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands181 : RangeOK (bandsAt Q181 181) 0 841 :=
    checkRange% 0 841 5

theorem gap181 : Verified 181 := ⟨Q181, prices181, bands181⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

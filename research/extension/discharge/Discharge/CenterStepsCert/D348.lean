import Discharge.CenterStepsCert.Q348

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands348 : RangeOK (bandsAt Q348 348) 0 841 :=
    checkRange% 0 841 5

theorem gap348 : Verified 348 := ⟨Q348, prices348, bands348⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q313

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands313 : RangeOK (bandsAt Q313 313) 0 841 :=
    checkRange% 0 841 5

theorem gap313 : Verified 313 := ⟨Q313, prices313, bands313⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

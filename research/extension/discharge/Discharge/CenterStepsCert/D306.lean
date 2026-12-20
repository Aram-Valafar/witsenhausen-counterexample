import Discharge.CenterStepsCert.Q306

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands306 : RangeOK (bandsAt Q306 306) 0 841 :=
    checkRange% 0 841 5

theorem gap306 : Verified 306 := ⟨Q306, prices306, bands306⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

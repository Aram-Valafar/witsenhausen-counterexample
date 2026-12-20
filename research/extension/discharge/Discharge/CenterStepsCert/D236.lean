import Discharge.CenterStepsCert.Q236

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands236 : RangeOK (bandsAt Q236 236) 0 841 :=
    checkRange% 0 841 5

theorem gap236 : Verified 236 := ⟨Q236, prices236, bands236⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

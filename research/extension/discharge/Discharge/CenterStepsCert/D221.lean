import Discharge.CenterStepsCert.Q221

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands221 : RangeOK (bandsAt Q221 221) 0 841 :=
    checkRange% 0 841 5

theorem gap221 : Verified 221 := ⟨Q221, prices221, bands221⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

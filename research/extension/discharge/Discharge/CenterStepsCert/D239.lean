import Discharge.CenterStepsCert.Q239

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands239 : RangeOK (bandsAt Q239 239) 0 841 :=
    checkRange% 0 841 5

theorem gap239 : Verified 239 := ⟨Q239, prices239, bands239⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

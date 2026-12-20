import Discharge.CenterStepsCert.Q131

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands131 : RangeOK (bandsAt Q131 131) 0 841 :=
    checkRange% 0 841 5

theorem gap131 : Verified 131 := ⟨Q131, prices131, bands131⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

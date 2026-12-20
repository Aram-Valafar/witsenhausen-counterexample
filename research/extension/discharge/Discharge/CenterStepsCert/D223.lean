import Discharge.CenterStepsCert.Q223

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands223 : RangeOK (bandsAt Q223 223) 0 841 :=
    checkRange% 0 841 5

theorem gap223 : Verified 223 := ⟨Q223, prices223, bands223⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

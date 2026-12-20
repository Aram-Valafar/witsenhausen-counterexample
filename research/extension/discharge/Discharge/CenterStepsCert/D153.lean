import Discharge.CenterStepsCert.Q153

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands153 : RangeOK (bandsAt Q153 153) 0 841 :=
    checkRange% 0 841 5

theorem gap153 : Verified 153 := ⟨Q153, prices153, bands153⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

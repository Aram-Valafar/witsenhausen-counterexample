import Discharge.CenterStepsCert.Q145

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands145 : RangeOK (bandsAt Q145 145) 0 841 :=
    checkRange% 0 841 5

theorem gap145 : Verified 145 := ⟨Q145, prices145, bands145⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

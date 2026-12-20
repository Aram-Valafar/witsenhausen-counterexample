import Discharge.CenterStepsCert.Q301

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands301 : RangeOK (bandsAt Q301 301) 0 841 :=
    checkRange% 0 841 5

theorem gap301 : Verified 301 := ⟨Q301, prices301, bands301⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

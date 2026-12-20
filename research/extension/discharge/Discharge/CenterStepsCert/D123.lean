import Discharge.CenterStepsCert.Q123

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands123 : RangeOK (bandsAt Q123 123) 0 841 :=
    checkRange% 0 841 5

theorem gap123 : Verified 123 := ⟨Q123, prices123, bands123⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

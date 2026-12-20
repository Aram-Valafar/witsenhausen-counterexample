import Discharge.CenterStepsCert.Q138

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands138 : RangeOK (bandsAt Q138 138) 0 841 :=
    checkRange% 0 841 5

theorem gap138 : Verified 138 := ⟨Q138, prices138, bands138⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

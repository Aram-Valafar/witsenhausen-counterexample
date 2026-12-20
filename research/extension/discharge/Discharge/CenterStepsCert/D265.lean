import Discharge.CenterStepsCert.Q265

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands265 : RangeOK (bandsAt Q265 265) 0 841 :=
    checkRange% 0 841 5

theorem gap265 : Verified 265 := ⟨Q265, prices265, bands265⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q132

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands132 : RangeOK (bandsAt Q132 132) 0 841 :=
    checkRange% 0 841 5

theorem gap132 : Verified 132 := ⟨Q132, prices132, bands132⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

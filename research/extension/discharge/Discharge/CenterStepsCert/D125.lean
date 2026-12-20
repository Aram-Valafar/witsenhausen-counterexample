import Discharge.CenterStepsCert.Q125

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands125 : RangeOK (bandsAt Q125 125) 0 841 :=
    checkRange% 0 841 5

theorem gap125 : Verified 125 := ⟨Q125, prices125, bands125⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

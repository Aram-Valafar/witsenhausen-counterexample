import Discharge.CenterStepsCert.Q136

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands136 : RangeOK (bandsAt Q136 136) 0 841 :=
    checkRange% 0 841 5

theorem gap136 : Verified 136 := ⟨Q136, prices136, bands136⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

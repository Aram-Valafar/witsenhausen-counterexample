import Discharge.CenterStepsCert.Q247

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands247 : RangeOK (bandsAt Q247 247) 0 841 :=
    checkRange% 0 841 5

theorem gap247 : Verified 247 := ⟨Q247, prices247, bands247⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

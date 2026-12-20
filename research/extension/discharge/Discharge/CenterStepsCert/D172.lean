import Discharge.CenterStepsCert.Q172

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands172 : RangeOK (bandsAt Q172 172) 0 841 :=
    checkRange% 0 841 5

theorem gap172 : Verified 172 := ⟨Q172, prices172, bands172⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

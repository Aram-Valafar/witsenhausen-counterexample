import Discharge.CenterStepsCert.Q165

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands165 : RangeOK (bandsAt Q165 165) 0 841 :=
    checkRange% 0 841 5

theorem gap165 : Verified 165 := ⟨Q165, prices165, bands165⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

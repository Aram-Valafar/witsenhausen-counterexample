import Discharge.CenterStepsCert.Q182

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands182 : RangeOK (bandsAt Q182 182) 0 841 :=
    checkRange% 0 841 5

theorem gap182 : Verified 182 := ⟨Q182, prices182, bands182⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

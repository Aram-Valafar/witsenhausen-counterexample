import Discharge.CenterStepsCert.Q177

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands177 : RangeOK (bandsAt Q177 177) 0 841 :=
    checkRange% 0 841 5

theorem gap177 : Verified 177 := ⟨Q177, prices177, bands177⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

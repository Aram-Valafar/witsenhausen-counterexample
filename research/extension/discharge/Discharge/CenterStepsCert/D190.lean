import Discharge.CenterStepsCert.Q190

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands190 : RangeOK (bandsAt Q190 190) 0 841 :=
    checkRange% 0 841 5

theorem gap190 : Verified 190 := ⟨Q190, prices190, bands190⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

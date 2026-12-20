import Discharge.CenterStepsCert.Q162

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands162 : RangeOK (bandsAt Q162 162) 0 841 :=
    checkRange% 0 841 5

theorem gap162 : Verified 162 := ⟨Q162, prices162, bands162⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

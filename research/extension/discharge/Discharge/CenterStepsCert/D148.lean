import Discharge.CenterStepsCert.Q148

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands148 : RangeOK (bandsAt Q148 148) 0 841 :=
    checkRange% 0 841 5

theorem gap148 : Verified 148 := ⟨Q148, prices148, bands148⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

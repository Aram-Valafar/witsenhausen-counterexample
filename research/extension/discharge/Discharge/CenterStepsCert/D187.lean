import Discharge.CenterStepsCert.Q187

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands187 : RangeOK (bandsAt Q187 187) 0 841 :=
    checkRange% 0 841 5

theorem gap187 : Verified 187 := ⟨Q187, prices187, bands187⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

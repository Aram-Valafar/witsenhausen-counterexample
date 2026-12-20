import Discharge.CenterStepsCert.Q324

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands324 : RangeOK (bandsAt Q324 324) 0 841 :=
    checkRange% 0 841 5

theorem gap324 : Verified 324 := ⟨Q324, prices324, bands324⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

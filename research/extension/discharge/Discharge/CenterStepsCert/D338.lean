import Discharge.CenterStepsCert.Q338

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands338 : RangeOK (bandsAt Q338 338) 0 841 :=
    checkRange% 0 841 5

theorem gap338 : Verified 338 := ⟨Q338, prices338, bands338⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

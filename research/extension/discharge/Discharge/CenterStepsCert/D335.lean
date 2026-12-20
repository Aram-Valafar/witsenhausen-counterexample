import Discharge.CenterStepsCert.Q335

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands335 : RangeOK (bandsAt Q335 335) 0 841 :=
    checkRange% 0 841 5

theorem gap335 : Verified 335 := ⟨Q335, prices335, bands335⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

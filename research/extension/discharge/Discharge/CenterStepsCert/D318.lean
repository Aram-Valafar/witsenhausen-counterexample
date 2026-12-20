import Discharge.CenterStepsCert.Q318

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands318 : RangeOK (bandsAt Q318 318) 0 841 :=
    checkRange% 0 841 5

theorem gap318 : Verified 318 := ⟨Q318, prices318, bands318⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

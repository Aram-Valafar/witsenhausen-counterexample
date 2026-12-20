import Discharge.CenterStepsCert.Q320

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands320 : RangeOK (bandsAt Q320 320) 0 841 :=
    checkRange% 0 841 5

theorem gap320 : Verified 320 := ⟨Q320, prices320, bands320⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

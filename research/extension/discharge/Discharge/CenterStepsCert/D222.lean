import Discharge.CenterStepsCert.Q222

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands222 : RangeOK (bandsAt Q222 222) 0 841 :=
    checkRange% 0 841 5

theorem gap222 : Verified 222 := ⟨Q222, prices222, bands222⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

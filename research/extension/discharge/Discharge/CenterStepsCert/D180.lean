import Discharge.CenterStepsCert.Q180

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands180 : RangeOK (bandsAt Q180 180) 0 841 :=
    checkRange% 0 841 5

theorem gap180 : Verified 180 := ⟨Q180, prices180, bands180⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

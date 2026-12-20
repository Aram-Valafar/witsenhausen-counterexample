import Discharge.CenterStepsCert.Q215

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands215 : RangeOK (bandsAt Q215 215) 0 841 :=
    checkRange% 0 841 5

theorem gap215 : Verified 215 := ⟨Q215, prices215, bands215⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

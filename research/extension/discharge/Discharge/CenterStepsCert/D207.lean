import Discharge.CenterStepsCert.Q207

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands207 : RangeOK (bandsAt Q207 207) 0 841 :=
    checkRange% 0 841 5

theorem gap207 : Verified 207 := ⟨Q207, prices207, bands207⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

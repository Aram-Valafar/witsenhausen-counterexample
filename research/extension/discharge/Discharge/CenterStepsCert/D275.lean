import Discharge.CenterStepsCert.Q275

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands275 : RangeOK (bandsAt Q275 275) 0 841 :=
    checkRange% 0 841 5

theorem gap275 : Verified 275 := ⟨Q275, prices275, bands275⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

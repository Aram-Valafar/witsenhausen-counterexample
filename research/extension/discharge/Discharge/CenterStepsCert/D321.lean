import Discharge.CenterStepsCert.Q321

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands321 : RangeOK (bandsAt Q321 321) 0 841 :=
    checkRange% 0 841 5

theorem gap321 : Verified 321 := ⟨Q321, prices321, bands321⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

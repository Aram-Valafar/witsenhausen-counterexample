import Discharge.CenterStepsCert.Q234

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands234 : RangeOK (bandsAt Q234 234) 0 841 :=
    checkRange% 0 841 5

theorem gap234 : Verified 234 := ⟨Q234, prices234, bands234⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

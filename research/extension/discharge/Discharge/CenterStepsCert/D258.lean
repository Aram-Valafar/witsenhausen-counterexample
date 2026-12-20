import Discharge.CenterStepsCert.Q258

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands258 : RangeOK (bandsAt Q258 258) 0 841 :=
    checkRange% 0 841 5

theorem gap258 : Verified 258 := ⟨Q258, prices258, bands258⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

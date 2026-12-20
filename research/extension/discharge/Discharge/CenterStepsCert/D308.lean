import Discharge.CenterStepsCert.Q308

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands308 : RangeOK (bandsAt Q308 308) 0 841 :=
    checkRange% 0 841 5

theorem gap308 : Verified 308 := ⟨Q308, prices308, bands308⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

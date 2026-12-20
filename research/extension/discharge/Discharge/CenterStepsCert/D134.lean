import Discharge.CenterStepsCert.Q134

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands134 : RangeOK (bandsAt Q134 134) 0 841 :=
    checkRange% 0 841 5

theorem gap134 : Verified 134 := ⟨Q134, prices134, bands134⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q195

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands195 : RangeOK (bandsAt Q195 195) 0 841 :=
    checkRange% 0 841 5

theorem gap195 : Verified 195 := ⟨Q195, prices195, bands195⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

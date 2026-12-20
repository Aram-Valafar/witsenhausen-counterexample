import Discharge.CenterStepsCert.Q167

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands167 : RangeOK (bandsAt Q167 167) 0 841 :=
    checkRange% 0 841 5

theorem gap167 : Verified 167 := ⟨Q167, prices167, bands167⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

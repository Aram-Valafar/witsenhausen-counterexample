import Discharge.CenterStepsCert.Q238

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands238 : RangeOK (bandsAt Q238 238) 0 841 :=
    checkRange% 0 841 5

theorem gap238 : Verified 238 := ⟨Q238, prices238, bands238⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

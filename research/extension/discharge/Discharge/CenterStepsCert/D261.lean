import Discharge.CenterStepsCert.Q261

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands261 : RangeOK (bandsAt Q261 261) 0 841 :=
    checkRange% 0 841 5

theorem gap261 : Verified 261 := ⟨Q261, prices261, bands261⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q171

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands171 : RangeOK (bandsAt Q171 171) 0 841 :=
    checkRange% 0 841 5

theorem gap171 : Verified 171 := ⟨Q171, prices171, bands171⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

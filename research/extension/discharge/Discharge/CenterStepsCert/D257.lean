import Discharge.CenterStepsCert.Q257

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands257 : RangeOK (bandsAt Q257 257) 0 841 :=
    checkRange% 0 841 5

theorem gap257 : Verified 257 := ⟨Q257, prices257, bands257⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

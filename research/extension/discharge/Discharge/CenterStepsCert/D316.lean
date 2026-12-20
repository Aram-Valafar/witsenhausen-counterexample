import Discharge.CenterStepsCert.Q316

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands316 : RangeOK (bandsAt Q316 316) 0 841 :=
    checkRange% 0 841 5

theorem gap316 : Verified 316 := ⟨Q316, prices316, bands316⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

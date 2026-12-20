import Discharge.CenterStepsCert.Q250

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands250 : RangeOK (bandsAt Q250 250) 0 841 :=
    checkRange% 0 841 5

theorem gap250 : Verified 250 := ⟨Q250, prices250, bands250⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q166

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands166 : RangeOK (bandsAt Q166 166) 0 841 :=
    checkRange% 0 841 5

theorem gap166 : Verified 166 := ⟨Q166, prices166, bands166⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

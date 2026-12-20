import Discharge.CenterStepsCert.Q163

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands163 : RangeOK (bandsAt Q163 163) 0 841 :=
    checkRange% 0 841 5

theorem gap163 : Verified 163 := ⟨Q163, prices163, bands163⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

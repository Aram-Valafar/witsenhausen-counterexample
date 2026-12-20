import Discharge.CenterStepsCert.Q146

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands146 : RangeOK (bandsAt Q146 146) 0 841 :=
    checkRange% 0 841 5

theorem gap146 : Verified 146 := ⟨Q146, prices146, bands146⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

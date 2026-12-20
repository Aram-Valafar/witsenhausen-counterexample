import Discharge.CenterStepsCert.Q139

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands139 : RangeOK (bandsAt Q139 139) 0 841 :=
    checkRange% 0 841 5

theorem gap139 : Verified 139 := ⟨Q139, prices139, bands139⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q300

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands300 : RangeOK (bandsAt Q300 300) 0 841 :=
    checkRange% 0 841 5

theorem gap300 : Verified 300 := ⟨Q300, prices300, bands300⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q174

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands174 : RangeOK (bandsAt Q174 174) 0 841 :=
    checkRange% 0 841 5

theorem gap174 : Verified 174 := ⟨Q174, prices174, bands174⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

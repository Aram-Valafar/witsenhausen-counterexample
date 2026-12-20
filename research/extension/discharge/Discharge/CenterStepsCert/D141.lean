import Discharge.CenterStepsCert.Q141

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands141 : RangeOK (bandsAt Q141 141) 0 841 :=
    checkRange% 0 841 5

theorem gap141 : Verified 141 := ⟨Q141, prices141, bands141⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

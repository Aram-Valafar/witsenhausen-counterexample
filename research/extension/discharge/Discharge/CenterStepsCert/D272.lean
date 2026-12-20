import Discharge.CenterStepsCert.Q272

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands272 : RangeOK (bandsAt Q272 272) 0 841 :=
    checkRange% 0 841 5

theorem gap272 : Verified 272 := ⟨Q272, prices272, bands272⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

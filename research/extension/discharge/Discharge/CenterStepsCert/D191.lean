import Discharge.CenterStepsCert.Q191

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands191 : RangeOK (bandsAt Q191 191) 0 841 :=
    checkRange% 0 841 5

theorem gap191 : Verified 191 := ⟨Q191, prices191, bands191⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Q279

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands279 : RangeOK (bandsAt Q279 279) 0 841 :=
    checkRange% 0 841 5

theorem gap279 : Verified 279 := ⟨Q279, prices279, bands279⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

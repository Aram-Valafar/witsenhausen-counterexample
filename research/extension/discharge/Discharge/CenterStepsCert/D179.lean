import Discharge.CenterStepsCert.Q179

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands179 : RangeOK (bandsAt Q179 179) 0 841 :=
    checkRange% 0 841 5

theorem gap179 : Verified 179 := ⟨Q179, prices179, bands179⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

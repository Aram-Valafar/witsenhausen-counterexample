import Discharge.CenterStepsCert.Q201

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands201 : RangeOK (bandsAt Q201 201) 0 841 :=
    checkRange% 0 841 5

theorem gap201 : Verified 201 := ⟨Q201, prices201, bands201⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

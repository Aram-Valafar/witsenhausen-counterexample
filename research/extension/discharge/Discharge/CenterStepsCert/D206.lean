import Discharge.CenterStepsCert.Q206

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands206 : RangeOK (bandsAt Q206 206) 0 841 :=
    checkRange% 0 841 5

theorem gap206 : Verified 206 := ⟨Q206, prices206, bands206⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

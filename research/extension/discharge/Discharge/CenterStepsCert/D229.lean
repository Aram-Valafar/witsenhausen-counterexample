import Discharge.CenterStepsCert.Q229

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands229 : RangeOK (bandsAt Q229 229) 0 841 :=
    checkRange% 0 841 5

theorem gap229 : Verified 229 := ⟨Q229, prices229, bands229⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

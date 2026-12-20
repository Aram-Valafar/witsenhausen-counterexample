import Discharge.CenterStepsCert.Q211

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands211 : RangeOK (bandsAt Q211 211) 0 841 :=
    checkRange% 0 841 5

theorem gap211 : Verified 211 := ⟨Q211, prices211, bands211⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

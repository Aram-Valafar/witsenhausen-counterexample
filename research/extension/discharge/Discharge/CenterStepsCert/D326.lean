import Discharge.CenterStepsCert.Q326

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands326 : RangeOK (bandsAt Q326 326) 0 841 :=
    checkRange% 0 841 5

theorem gap326 : Verified 326 := ⟨Q326, prices326, bands326⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

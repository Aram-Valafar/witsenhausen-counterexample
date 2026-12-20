import Discharge.CenterStepsCert.Q299

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands299 : RangeOK (bandsAt Q299 299) 0 841 :=
    checkRange% 0 841 5

theorem gap299 : Verified 299 := ⟨Q299, prices299, bands299⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

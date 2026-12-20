import Discharge.CenterStepsCert.Q227

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands227 : RangeOK (bandsAt Q227 227) 0 841 :=
    checkRange% 0 841 5

theorem gap227 : Verified 227 := ⟨Q227, prices227, bands227⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

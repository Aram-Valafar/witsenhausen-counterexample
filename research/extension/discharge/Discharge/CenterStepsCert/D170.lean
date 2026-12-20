import Discharge.CenterStepsCert.Q170

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands170 : RangeOK (bandsAt Q170 170) 0 841 :=
    checkRange% 0 841 5

theorem gap170 : Verified 170 := ⟨Q170, prices170, bands170⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

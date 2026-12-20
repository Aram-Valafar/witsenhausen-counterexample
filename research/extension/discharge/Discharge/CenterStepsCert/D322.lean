import Discharge.CenterStepsCert.Q322

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands322 : RangeOK (bandsAt Q322 322) 0 841 :=
    checkRange% 0 841 5

theorem gap322 : Verified 322 := ⟨Q322, prices322, bands322⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

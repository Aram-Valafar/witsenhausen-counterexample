import Discharge.CenterStepsCert.Q323

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands323 : RangeOK (bandsAt Q323 323) 0 841 :=
    checkRange% 0 841 5

theorem gap323 : Verified 323 := ⟨Q323, prices323, bands323⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

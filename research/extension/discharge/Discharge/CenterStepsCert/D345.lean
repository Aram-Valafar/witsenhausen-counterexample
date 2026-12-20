import Discharge.CenterStepsCert.Q345

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands345 : RangeOK (bandsAt Q345 345) 0 841 :=
    checkRange% 0 841 5

theorem gap345 : Verified 345 := ⟨Q345, prices345, bands345⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

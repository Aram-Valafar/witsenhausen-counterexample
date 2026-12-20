import Discharge.CenterStepsCert.Q149

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands149 : RangeOK (bandsAt Q149 149) 0 841 :=
    checkRange% 0 841 5

theorem gap149 : Verified 149 := ⟨Q149, prices149, bands149⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

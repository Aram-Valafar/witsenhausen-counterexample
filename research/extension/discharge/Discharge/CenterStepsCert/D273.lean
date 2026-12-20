import Discharge.CenterStepsCert.Q273

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands273 : RangeOK (bandsAt Q273 273) 0 841 :=
    checkRange% 0 841 5

theorem gap273 : Verified 273 := ⟨Q273, prices273, bands273⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

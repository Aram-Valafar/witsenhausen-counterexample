import Discharge.CenterStepsCert.Q309

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands309 : RangeOK (bandsAt Q309 309) 0 841 :=
    checkRange% 0 841 5

theorem gap309 : Verified 309 := ⟨Q309, prices309, bands309⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

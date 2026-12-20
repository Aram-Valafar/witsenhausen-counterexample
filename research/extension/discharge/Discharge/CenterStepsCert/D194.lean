import Discharge.CenterStepsCert.Q194

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands194 : RangeOK (bandsAt Q194 194) 0 841 :=
    checkRange% 0 841 5

theorem gap194 : Verified 194 := ⟨Q194, prices194, bands194⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

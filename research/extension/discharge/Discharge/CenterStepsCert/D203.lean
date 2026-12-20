import Discharge.CenterStepsCert.Q203

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands203 : RangeOK (bandsAt Q203 203) 0 841 :=
    checkRange% 0 841 5

theorem gap203 : Verified 203 := ⟨Q203, prices203, bands203⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

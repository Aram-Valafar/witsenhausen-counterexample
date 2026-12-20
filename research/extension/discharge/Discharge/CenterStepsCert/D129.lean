import Discharge.CenterStepsCert.Q129

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands129 : RangeOK (bandsAt Q129 129) 0 841 :=
    checkRange% 0 841 5

theorem gap129 : Verified 129 := ⟨Q129, prices129, bands129⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

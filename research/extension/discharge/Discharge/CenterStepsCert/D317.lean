import Discharge.CenterStepsCert.Q317

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands317 : RangeOK (bandsAt Q317 317) 0 841 :=
    checkRange% 0 841 5

theorem gap317 : Verified 317 := ⟨Q317, prices317, bands317⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

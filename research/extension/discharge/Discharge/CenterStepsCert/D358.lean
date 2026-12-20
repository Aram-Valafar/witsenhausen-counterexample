import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q358 : CenterTable.NatTree := .leaf 0

theorem prices358 : RangeOK (pricesAt Q358 358) 0 144 :=
    checkRange% 0 144 2

theorem bands358 : RangeOK (bandsAt Q358 358) 0 841 :=
    checkRange% 0 841 5

theorem gap358 : Verified 358 := ⟨Q358, prices358, bands358⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

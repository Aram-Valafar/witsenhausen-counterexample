import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q355 : CenterTable.NatTree := .leaf 0

theorem prices355 : RangeOK (pricesAt Q355 355) 0 144 :=
    checkRange% 0 144 2

theorem bands355 : RangeOK (bandsAt Q355 355) 0 841 :=
    checkRange% 0 841 5

theorem gap355 : Verified 355 := ⟨Q355, prices355, bands355⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

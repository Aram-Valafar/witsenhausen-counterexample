import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q356 : CenterTable.NatTree := .leaf 0

theorem prices356 : RangeOK (pricesAt Q356 356) 0 144 :=
    checkRange% 0 144 2

theorem bands356 : RangeOK (bandsAt Q356 356) 0 841 :=
    checkRange% 0 841 5

theorem gap356 : Verified 356 := ⟨Q356, prices356, bands356⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

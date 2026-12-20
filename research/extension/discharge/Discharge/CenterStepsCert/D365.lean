import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q365 : CenterTable.NatTree := .leaf 0

theorem prices365 : RangeOK (pricesAt Q365 365) 0 144 :=
    checkRange% 0 144 2

theorem bands365 : RangeOK (bandsAt Q365 365) 0 841 :=
    checkRange% 0 841 5

theorem gap365 : Verified 365 := ⟨Q365, prices365, bands365⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

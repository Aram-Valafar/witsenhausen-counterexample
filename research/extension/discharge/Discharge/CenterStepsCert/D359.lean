import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q359 : CenterTable.NatTree := .leaf 0

theorem prices359 : RangeOK (pricesAt Q359 359) 0 144 :=
    checkRange% 0 144 2

theorem bands359 : RangeOK (bandsAt Q359 359) 0 841 :=
    checkRange% 0 841 5

theorem gap359 : Verified 359 := ⟨Q359, prices359, bands359⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

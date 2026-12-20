import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q360 : CenterTable.NatTree := .leaf 0

theorem prices360 : RangeOK (pricesAt Q360 360) 0 144 :=
    checkRange% 0 144 2

theorem bands360 : RangeOK (bandsAt Q360 360) 0 841 :=
    checkRange% 0 841 5

theorem gap360 : Verified 360 := ⟨Q360, prices360, bands360⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

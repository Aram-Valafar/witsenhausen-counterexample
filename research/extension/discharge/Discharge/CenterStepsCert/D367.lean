import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q367 : CenterTable.NatTree := .leaf 0

theorem prices367 : RangeOK (pricesAt Q367 367) 0 144 :=
    checkRange% 0 144 2

theorem bands367 : RangeOK (bandsAt Q367 367) 0 841 :=
    checkRange% 0 841 5

theorem gap367 : Verified 367 := ⟨Q367, prices367, bands367⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

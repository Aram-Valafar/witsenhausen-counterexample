import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q353 : CenterTable.NatTree := .leaf 0

theorem prices353 : RangeOK (pricesAt Q353 353) 0 144 :=
    checkRange% 0 144 2

theorem bands353 : RangeOK (bandsAt Q353 353) 0 841 :=
    checkRange% 0 841 5

theorem gap353 : Verified 353 := ⟨Q353, prices353, bands353⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

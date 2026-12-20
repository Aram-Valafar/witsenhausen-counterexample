import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q368 : CenterTable.NatTree := .leaf 0

theorem prices368 : RangeOK (pricesAt Q368 368) 0 144 :=
    checkRange% 0 144 2

theorem bands368 : RangeOK (bandsAt Q368 368) 0 841 :=
    checkRange% 0 841 5

theorem gap368 : Verified 368 := ⟨Q368, prices368, bands368⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

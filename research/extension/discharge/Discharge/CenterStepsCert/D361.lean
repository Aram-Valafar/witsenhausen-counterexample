import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q361 : CenterTable.NatTree := .leaf 0

theorem prices361 : RangeOK (pricesAt Q361 361) 0 144 :=
    checkRange% 0 144 2

theorem bands361 : RangeOK (bandsAt Q361 361) 0 841 :=
    checkRange% 0 841 5

theorem gap361 : Verified 361 := ⟨Q361, prices361, bands361⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q362 : CenterTable.NatTree := .leaf 0

theorem prices362 : RangeOK (pricesAt Q362 362) 0 144 :=
    checkRange% 0 144 2

theorem bands362 : RangeOK (bandsAt Q362 362) 0 841 :=
    checkRange% 0 841 5

theorem gap362 : Verified 362 := ⟨Q362, prices362, bands362⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

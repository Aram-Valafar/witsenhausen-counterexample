import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q366 : CenterTable.NatTree := .leaf 0

theorem prices366 : RangeOK (pricesAt Q366 366) 0 144 :=
    checkRange% 0 144 2

theorem bands366 : RangeOK (bandsAt Q366 366) 0 841 :=
    checkRange% 0 841 5

theorem gap366 : Verified 366 := ⟨Q366, prices366, bands366⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

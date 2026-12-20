import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q363 : CenterTable.NatTree := .leaf 0

theorem prices363 : RangeOK (pricesAt Q363 363) 0 144 :=
    checkRange% 0 144 2

theorem bands363 : RangeOK (bandsAt Q363 363) 0 841 :=
    checkRange% 0 841 5

theorem gap363 : Verified 363 := ⟨Q363, prices363, bands363⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

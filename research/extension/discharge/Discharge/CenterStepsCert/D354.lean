import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q354 : CenterTable.NatTree := .leaf 0

theorem prices354 : RangeOK (pricesAt Q354 354) 0 144 :=
    checkRange% 0 144 2

theorem bands354 : RangeOK (bandsAt Q354 354) 0 841 :=
    checkRange% 0 841 5

theorem gap354 : Verified 354 := ⟨Q354, prices354, bands354⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

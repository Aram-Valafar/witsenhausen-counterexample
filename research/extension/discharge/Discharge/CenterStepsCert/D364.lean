import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q364 : CenterTable.NatTree := .leaf 0

theorem prices364 : RangeOK (pricesAt Q364 364) 0 144 :=
    checkRange% 0 144 2

theorem bands364 : RangeOK (bandsAt Q364 364) 0 841 :=
    checkRange% 0 841 5

theorem gap364 : Verified 364 := ⟨Q364, prices364, bands364⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert

import Discharge.ShapeCert.Trials.Lookup

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

private def data : ℕ → ℕ := factorTable% 14336 10

set_option maxHeartbeats 4000000 in
private theorem checks (k : Fin 32) :
        Gauss.checkBlock (fun i => Nat.beq (data i) (factor i)) 5 (14336 + k.val * 32) = true := by
    fin_cases k <;> decide +kernel

def Slice14336 : Segment 14336 15360 := Segment.of_checks data 14336 32 checks

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

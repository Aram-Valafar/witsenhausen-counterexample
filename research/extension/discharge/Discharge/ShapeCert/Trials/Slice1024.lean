import Discharge.ShapeCert.Trials.Lookup

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

private def data : ℕ → ℕ := factorTable% 1024 10

set_option maxHeartbeats 4000000 in
private theorem checks (k : Fin 32) :
        Gauss.checkBlock (fun i => Nat.beq (data i) (factor i)) 5 (1024 + k.val * 32) = true := by
    fin_cases k <;> decide +kernel

def Slice1024 : Segment 1024 2048 := Segment.of_checks data 1024 32 checks

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

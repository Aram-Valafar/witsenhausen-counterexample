import Discharge.ShapeCert.Trials.Lookup

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

private def data : ℕ → ℕ := factorTable% 10240 10

set_option maxHeartbeats 4000000 in
private theorem checks (k : Fin 32) :
        Gauss.checkBlock (fun i => Nat.beq (data i) (factor i)) 5 (10240 + k.val * 32) = true := by
    fin_cases k <;> decide +kernel

def Slice10240 : Segment 10240 11264 := Segment.of_checks data 10240 32 checks

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

import Discharge.ShapeCert.Trials.Lookup

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

private def data : ℕ → ℕ := factorTable% 8192 10

set_option maxHeartbeats 4000000 in
private theorem checks (k : Fin 32) :
        Gauss.checkBlock (fun i => Nat.beq (data i) (factor i)) 5 (8192 + k.val * 32) = true := by
    fin_cases k <;> decide +kernel

def Slice8192 : Segment 8192 9216 := Segment.of_checks data 8192 32 checks

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

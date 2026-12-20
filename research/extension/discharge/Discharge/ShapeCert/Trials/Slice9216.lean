import Discharge.ShapeCert.Trials.Lookup

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

private def data : ℕ → ℕ := factorTable% 9216 10

set_option maxHeartbeats 4000000 in
private theorem checks (k : Fin 32) :
        Gauss.checkBlock (fun i => Nat.beq (data i) (factor i)) 5 (9216 + k.val * 32) = true := by
    fin_cases k <;> decide +kernel

def Slice9216 : Segment 9216 10240 := Segment.of_checks data 9216 32 checks

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

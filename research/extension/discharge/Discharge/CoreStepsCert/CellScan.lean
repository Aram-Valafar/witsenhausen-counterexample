import Discharge.CoreStepsCert.Cells.Pass0
import Discharge.CoreStepsCert.Cells.Pass1
import Discharge.CoreStepsCert.Cells.Pass2
import Discharge.CoreStepsCert.Cells.Pass3
import Discharge.CoreStepsCert.Cells.Pass4
import Discharge.CoreStepsCert.Cells.Pass5
import Discharge.CoreStepsCert.Cells.Pass6

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Mesh

noncomputable def totals : Fin 7 → ℕ :=
    ![Pass0.sum, Pass1.sum, Pass2.sum, Pass3.sum, Pass4.sum, Pass5.sum, Pass6.sum]

theorem verified (a : Fin 7) : Scan a 0 2456 (totals a) := by
    fin_cases a
    · exact Pass0.verified
    · exact Pass1.verified
    · exact Pass2.verified
    · exact Pass3.verified
    · exact Pass4.verified
    · exact Pass5.verified
    · exact Pass6.verified

end Witsenhausen.Anchor.Discharge.CoreStepsCert.Envelope.Numeric.Mesh

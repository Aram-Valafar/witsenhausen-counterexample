import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_20c : ℕ := 18419510044212

private theorem short_20c : ∀ k : StripPrice.Bin, (sbMin_20c : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨20, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨20, by decide⟩) (lnMLo := 217853152399027) (fullHi := 721950520390601) (sbMin := sbMin_20c) (by decide +kernel)

private def ref_20_4 : RefSpec := { sh := 5, m0 := 218867506872320, d0 := 153465355501568, nNeg := 160, nPos := 288, expM0Up := 4450968172318909235, q0Lo := 116133131019005, q0Hi := 116133133341669, bLo := SN.mk true 194724284339284, bHi := SN.mk true 194724275846624, cLo := 2318051980849005, cHi := 2318052167700546 }
private theorem ref_20_4_valid : ref_20_4.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_20_5 : RefSpec := { sh := 5, m0 := 219092992655360, d0 := 153527095656448, nNeg := 160, nPos := 288, expM0Up := 4508385116551509100, q0Lo := 115853081050951, q0Hi := 115853083368014, bLo := SN.mk true 194939873081899, bHi := SN.mk true 194939864580616, cLo := 2322870383411320, cHi := 2322870570648334 }
private theorem ref_20_5_valid : ref_20_5.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_20_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨20, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨20, by decide⟩) (sbMin := sbMin_20c) (ref := ref_20_4) (lo := 512) (n := 128)
    ref_20_4_valid short_20c (by decide +kernel)

private theorem chunk_20_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨20, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨20, by decide⟩) (sbMin := sbMin_20c) (ref := ref_20_5) (lo := 640) (n := 128)
    ref_20_5_valid short_20c (by decide +kernel)

theorem block_20c (j : Fin 1024) (hlo : 512 ≤ j.val) (hhi : j.val < 768) :
    ∃ v p k, StripPrice.Cell (⟨20, by decide⟩, j) v p k := by
  by_cases h : j.val < 640
  · exact chunk_20_4 j hlo h
  · exact chunk_20_5 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_21a : ℕ := 18711099280271

private theorem short_21a : ∀ k : StripPrice.Bin, (sbMin_21a : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨21, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨21, by decide⟩) (lnMLo := 219656680803868) (fullHi := 723034615697969) (sbMin := sbMin_21a) (by decide +kernel)

private def ref_21_0 : RefSpec := { sh := 5, m0 := 219769718439936, d0 := 153702920880128, nNeg := 160, nPos := 288, expM0Up := 4685189810555636487, q0Lo := 115137504597283, q0Hi := 115137506900034, bLo := SN.mk true 195584320675994, bHi := SN.mk true 195584312148933, cLo := 2337306518469120, cHi := 2337306706861025 }
private theorem ref_21_0_valid : ref_21_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_21_1 : RefSpec := { sh := 5, m0 := 219995204222976, d0 := 153755802664960, nNeg := 160, nPos := 288, expM0Up := 4745628185481057725, q0Lo := 114973404806629, q0Hi := 114973407106098, bLo := SN.mk true 195797468890298, bHi := SN.mk true 195797460354711, cLo := 2342092428879124, cHi := 2342092617653901 }
private theorem ref_21_1_valid : ref_21_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_21_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨21, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨21, by decide⟩) (sbMin := sbMin_21a) (ref := ref_21_0) (lo := 0) (n := 128)
    ref_21_0_valid short_21a (by decide +kernel)

private theorem chunk_21_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨21, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨21, by decide⟩) (sbMin := sbMin_21a) (ref := ref_21_1) (lo := 128) (n := 128)
    ref_21_1_valid short_21a (by decide +kernel)

theorem block_21a (j : Fin 1024) (hlo : 0 ≤ j.val) (hhi : j.val < 256) :
    ∃ v p k, StripPrice.Cell (⟨21, by decide⟩, j) v p k := by
  by_cases h : j.val < 128
  · exact chunk_21_0 j hlo h
  · exact chunk_21_1 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

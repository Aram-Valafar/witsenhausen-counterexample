import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_49 : ℕ := 36828532035570

private theorem short_49 : ∀ k : StripPrice.Bin, (sbMin_49 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨49, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨49, by decide⟩) (lnMLo := 271256062594148) (fullHi := 753406409281738) (sbMin := sbMin_49) (by decide +kernel)

private def ref_49_0 : RefSpec := { sh := 5, m0 := 271726474690560, d0 := 166677211774976, nNeg := 160, nPos := 288, expM0Up := 89819858080287881952, q0Lo := 70861294918622, q0Hi := 70861296335849, bLo := SN.mk true 245346573690921, bHi := SN.mk true 245346563173370, cLo := 3593775925743455, cHi := 3593776214652916 }
private theorem ref_49_0_valid : ref_49_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_49_1 : RefSpec := { sh := 5, m0 := 272667609399296, d0 := 166905918783488, nNeg := 160, nPos := 288, expM0Up := 94755832811837642628, q0Lo := 70208573639139, q0Hi := 70208575043312, bLo := SN.mk true 246253257550276, bHi := SN.mk true 246253246996457, cLo := 3619266079824758, cHi := 3619266370773431 }
private theorem ref_49_1_valid : ref_49_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_49_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨49, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨49, by decide⟩) (sbMin := sbMin_49) (ref := ref_49_0) (lo := 0) (n := 128)
    ref_49_0_valid short_49 (by decide +kernel)

private theorem chunk_49_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨49, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨49, by decide⟩) (sbMin := sbMin_49) (ref := ref_49_0) (lo := 128) (n := 128)
    ref_49_0_valid short_49 (by decide +kernel)

private theorem chunk_49_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨49, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨49, by decide⟩) (sbMin := sbMin_49) (ref := ref_49_0) (lo := 256) (n := 128)
    ref_49_0_valid short_49 (by decide +kernel)

private theorem chunk_49_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨49, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨49, by decide⟩) (sbMin := sbMin_49) (ref := ref_49_0) (lo := 384) (n := 128)
    ref_49_0_valid short_49 (by decide +kernel)

private theorem chunk_49_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨49, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨49, by decide⟩) (sbMin := sbMin_49) (ref := ref_49_1) (lo := 512) (n := 128)
    ref_49_1_valid short_49 (by decide +kernel)

private theorem chunk_49_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨49, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨49, by decide⟩) (sbMin := sbMin_49) (ref := ref_49_1) (lo := 640) (n := 128)
    ref_49_1_valid short_49 (by decide +kernel)

private theorem chunk_49_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨49, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨49, by decide⟩) (sbMin := sbMin_49) (ref := ref_49_1) (lo := 768) (n := 128)
    ref_49_1_valid short_49 (by decide +kernel)

private theorem chunk_49_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨49, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨49, by decide⟩) (sbMin := sbMin_49) (ref := ref_49_1) (lo := 896) (n := 128)
    ref_49_1_valid short_49 (by decide +kernel)

theorem block_49 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨49, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_49_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_49_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_49_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_49_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_49_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_49_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_49_6 j (by omega) h6
  exact chunk_49_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

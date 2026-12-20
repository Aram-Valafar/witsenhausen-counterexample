import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_4 : ℕ := 16252977059043

private theorem short_4 : ∀ k : StripPrice.Bin, (sbMin_4 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨4, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨4, by decide⟩) (lnMLo := 189365008145265) (fullHi := 704611098366320) (sbMin := sbMin_4) (by decide +kernel)

private def ref_4_0 : RefSpec := { sh := 5, m0 := 190245039505408, d0 := 145980032811008, nNeg := 160, nPos := 288, expM0Up := 874697416659386458, q0Lo := 148158642309146, q0Hi := 148158645272320, bLo := SN.mk true 167612467303525, bHi := SN.mk true 167612459895338, cLo := 1753864013168537, cHi := 1753864154885039 }
private theorem ref_4_0_valid : ref_4_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_4_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨4, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨4, by decide⟩) (sbMin := sbMin_4) (ref := ref_4_0) (lo := 0) (n := 128)
    ref_4_0_valid short_4 (by decide +kernel)

private theorem chunk_4_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨4, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨4, by decide⟩) (sbMin := sbMin_4) (ref := ref_4_0) (lo := 128) (n := 128)
    ref_4_0_valid short_4 (by decide +kernel)

private theorem chunk_4_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨4, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨4, by decide⟩) (sbMin := sbMin_4) (ref := ref_4_0) (lo := 256) (n := 128)
    ref_4_0_valid short_4 (by decide +kernel)

private theorem chunk_4_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨4, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨4, by decide⟩) (sbMin := sbMin_4) (ref := ref_4_0) (lo := 384) (n := 128)
    ref_4_0_valid short_4 (by decide +kernel)

private theorem chunk_4_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨4, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨4, by decide⟩) (sbMin := sbMin_4) (ref := ref_4_0) (lo := 512) (n := 128)
    ref_4_0_valid short_4 (by decide +kernel)

private theorem chunk_4_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨4, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨4, by decide⟩) (sbMin := sbMin_4) (ref := ref_4_0) (lo := 640) (n := 128)
    ref_4_0_valid short_4 (by decide +kernel)

private theorem chunk_4_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨4, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨4, by decide⟩) (sbMin := sbMin_4) (ref := ref_4_0) (lo := 768) (n := 128)
    ref_4_0_valid short_4 (by decide +kernel)

private theorem chunk_4_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨4, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨4, by decide⟩) (sbMin := sbMin_4) (ref := ref_4_0) (lo := 896) (n := 128)
    ref_4_0_valid short_4 (by decide +kernel)

theorem block_4 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨4, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_4_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_4_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_4_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_4_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_4_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_4_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_4_6 j (by omega) h6
  exact chunk_4_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

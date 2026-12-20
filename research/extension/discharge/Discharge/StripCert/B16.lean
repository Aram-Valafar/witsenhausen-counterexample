import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_16 : ℕ := 17450970226151

private theorem short_16 : ∀ k : StripPrice.Bin, (sbMin_16 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨16, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨16, by decide⟩) (lnMLo := 210666129946155) (fullHi := 717614580428470) (sbMin := sbMin_16) (by decide +kernel)

private def ref_16_0 : RefSpec := { sh := 5, m0 := 211562304372736, d0 := 151591944454144, nNeg := 160, nPos := 288, expM0Up := 2938410984772614990, q0Lo := 123615248692744, q0Hi := 123615251165050, bLo := SN.mk true 187785465586731, bHi := SN.mk true 187785457371624, cLo := 2165752538648479, cHi := 2165752713316065 }
private theorem ref_16_0_valid : ref_16_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_16_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨16, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨16, by decide⟩) (sbMin := sbMin_16) (ref := ref_16_0) (lo := 0) (n := 128)
    ref_16_0_valid short_16 (by decide +kernel)

private theorem chunk_16_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨16, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨16, by decide⟩) (sbMin := sbMin_16) (ref := ref_16_0) (lo := 128) (n := 128)
    ref_16_0_valid short_16 (by decide +kernel)

private theorem chunk_16_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨16, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨16, by decide⟩) (sbMin := sbMin_16) (ref := ref_16_0) (lo := 256) (n := 128)
    ref_16_0_valid short_16 (by decide +kernel)

private theorem chunk_16_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨16, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨16, by decide⟩) (sbMin := sbMin_16) (ref := ref_16_0) (lo := 384) (n := 128)
    ref_16_0_valid short_16 (by decide +kernel)

private theorem chunk_16_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨16, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨16, by decide⟩) (sbMin := sbMin_16) (ref := ref_16_0) (lo := 512) (n := 128)
    ref_16_0_valid short_16 (by decide +kernel)

private theorem chunk_16_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨16, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨16, by decide⟩) (sbMin := sbMin_16) (ref := ref_16_0) (lo := 640) (n := 128)
    ref_16_0_valid short_16 (by decide +kernel)

private theorem chunk_16_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨16, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨16, by decide⟩) (sbMin := sbMin_16) (ref := ref_16_0) (lo := 768) (n := 128)
    ref_16_0_valid short_16 (by decide +kernel)

private theorem chunk_16_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨16, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨16, by decide⟩) (sbMin := sbMin_16) (ref := ref_16_0) (lo := 896) (n := 128)
    ref_16_0_valid short_16 (by decide +kernel)

theorem block_16 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨16, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_16_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_16_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_16_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_16_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_16_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_16_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_16_6 j (by omega) h6
  exact chunk_16_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_14 : ℕ := 17080222417418

private theorem short_14 : ∀ k : StripPrice.Bin, (sbMin_14 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨14, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨14, by decide⟩) (lnMLo := 207088870529911) (fullHi := 715446877769796) (sbMin := sbMin_14) (by decide +kernel)

private def ref_14_0 : RefSpec := { sh := 5, m0 := 207982449131520, d0 := 150659399680000, nNeg := 160, nPos := 288, expM0Up := 2397383041189849889, q0Lo := 127525807985517, q0Hi := 127525810536034, bLo := SN.mk true 184388185305503, bHi := SN.mk true 184388177226287, cLo := 2093170155379198, cHi := 2093170324240193 }
private theorem ref_14_0_valid : ref_14_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_14_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨14, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨14, by decide⟩) (sbMin := sbMin_14) (ref := ref_14_0) (lo := 0) (n := 128)
    ref_14_0_valid short_14 (by decide +kernel)

private theorem chunk_14_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨14, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨14, by decide⟩) (sbMin := sbMin_14) (ref := ref_14_0) (lo := 128) (n := 128)
    ref_14_0_valid short_14 (by decide +kernel)

private theorem chunk_14_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨14, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨14, by decide⟩) (sbMin := sbMin_14) (ref := ref_14_0) (lo := 256) (n := 128)
    ref_14_0_valid short_14 (by decide +kernel)

private theorem chunk_14_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨14, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨14, by decide⟩) (sbMin := sbMin_14) (ref := ref_14_0) (lo := 384) (n := 128)
    ref_14_0_valid short_14 (by decide +kernel)

private theorem chunk_14_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨14, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨14, by decide⟩) (sbMin := sbMin_14) (ref := ref_14_0) (lo := 512) (n := 128)
    ref_14_0_valid short_14 (by decide +kernel)

private theorem chunk_14_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨14, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨14, by decide⟩) (sbMin := sbMin_14) (ref := ref_14_0) (lo := 640) (n := 128)
    ref_14_0_valid short_14 (by decide +kernel)

private theorem chunk_14_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨14, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨14, by decide⟩) (sbMin := sbMin_14) (ref := ref_14_0) (lo := 768) (n := 128)
    ref_14_0_valid short_14 (by decide +kernel)

private theorem chunk_14_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨14, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨14, by decide⟩) (sbMin := sbMin_14) (ref := ref_14_0) (lo := 896) (n := 128)
    ref_14_0_valid short_14 (by decide +kernel)

theorem block_14 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨14, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_14_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_14_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_14_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_14_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_14_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_14_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_14_6 j (by omega) h6
  exact chunk_14_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

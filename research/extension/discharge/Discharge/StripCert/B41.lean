import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_41 : ℕ := 29426182243570

private theorem short_41 : ∀ k : StripPrice.Bin, (sbMin_41 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨41, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨41, by decide⟩) (lnMLo := 256296445177581) (fullHi := 744725475249158) (sbMin := sbMin_41) (by decide +kernel)

private def ref_41_0 : RefSpec := { sh := 5, m0 := 256761466454016, d0 := 162982734594048, nNeg := 160, nPos := 288, expM0Up := 38364933648114647903, q0Lo := 82204142830213, q0Hi := 82204144474297, bLo := SN.mk true 230944163972386, bHi := SN.mk true 230944154030931, cLo := 3201346602466155, cHi := 3201346859981269 }
private theorem ref_41_0_valid : ref_41_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_41_1 : RefSpec := { sh := 5, m0 := 257691595309056, d0 := 163211441602560, nNeg := 160, nPos := 288, expM0Up := 40447933732581795892, q0Lo := 81483344054744, q0Hi := 81483345684412, bLo := SN.mk true 231837255359036, bHi := SN.mk true 231837245381858, cLo := 3224999697983756, cHi := 3224999957391118 }
private theorem ref_41_1_valid : ref_41_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_41_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨41, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨41, by decide⟩) (sbMin := sbMin_41) (ref := ref_41_0) (lo := 0) (n := 128)
    ref_41_0_valid short_41 (by decide +kernel)

private theorem chunk_41_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨41, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨41, by decide⟩) (sbMin := sbMin_41) (ref := ref_41_0) (lo := 128) (n := 128)
    ref_41_0_valid short_41 (by decide +kernel)

private theorem chunk_41_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨41, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨41, by decide⟩) (sbMin := sbMin_41) (ref := ref_41_0) (lo := 256) (n := 128)
    ref_41_0_valid short_41 (by decide +kernel)

private theorem chunk_41_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨41, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨41, by decide⟩) (sbMin := sbMin_41) (ref := ref_41_0) (lo := 384) (n := 128)
    ref_41_0_valid short_41 (by decide +kernel)

private theorem chunk_41_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨41, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨41, by decide⟩) (sbMin := sbMin_41) (ref := ref_41_1) (lo := 512) (n := 128)
    ref_41_1_valid short_41 (by decide +kernel)

private theorem chunk_41_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨41, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨41, by decide⟩) (sbMin := sbMin_41) (ref := ref_41_1) (lo := 640) (n := 128)
    ref_41_1_valid short_41 (by decide +kernel)

private theorem chunk_41_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨41, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨41, by decide⟩) (sbMin := sbMin_41) (ref := ref_41_1) (lo := 768) (n := 128)
    ref_41_1_valid short_41 (by decide +kernel)

private theorem chunk_41_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨41, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨41, by decide⟩) (sbMin := sbMin_41) (ref := ref_41_1) (lo := 896) (n := 128)
    ref_41_1_valid short_41 (by decide +kernel)

theorem block_41 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨41, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_41_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_41_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_41_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_41_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_41_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_41_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_41_6 j (by omega) h6
  exact chunk_41_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

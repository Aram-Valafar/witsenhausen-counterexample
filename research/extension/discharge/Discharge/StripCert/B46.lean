import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_46 : ℕ := 33811837904241

private theorem short_46 : ∀ k : StripPrice.Bin, (sbMin_46 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨46, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨46, by decide⟩) (lnMLo := 265625861060556) (fullHi := 750150761955190) (sbMin := sbMin_46) (by decide +kernel)

private def ref_46_0 : RefSpec := { sh := 5, m0 := 266094161952768, d0 := 165287252983808, nNeg := 160, nPos := 288, expM0Up := 65212174407559346541, q0Lo := 75023414640565, q0Hi := 75023416141035, bLo := SN.mk true 239919013056683, bHi := SN.mk true 239919002756234, cLo := 3443136368710016, cHi := 3443136645568312 }
private theorem ref_46_0_valid : ref_46_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_46_1 : RefSpec := { sh := 5, m0 := 267031270129664, d0 := 165515959992320, nNeg := 160, nPos := 288, expM0Up := 68780110264269896616, q0Lo := 74344950747236, q0Hi := 74344952234136, bLo := SN.mk true 240820709511467, bHi := SN.mk true 240820699174951, cLo := 3467932710969500, cHi := 3467932989811504 }
private theorem ref_46_1_valid : ref_46_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_46_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨46, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨46, by decide⟩) (sbMin := sbMin_46) (ref := ref_46_0) (lo := 0) (n := 128)
    ref_46_0_valid short_46 (by decide +kernel)

private theorem chunk_46_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨46, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨46, by decide⟩) (sbMin := sbMin_46) (ref := ref_46_0) (lo := 128) (n := 128)
    ref_46_0_valid short_46 (by decide +kernel)

private theorem chunk_46_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨46, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨46, by decide⟩) (sbMin := sbMin_46) (ref := ref_46_0) (lo := 256) (n := 128)
    ref_46_0_valid short_46 (by decide +kernel)

private theorem chunk_46_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨46, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨46, by decide⟩) (sbMin := sbMin_46) (ref := ref_46_0) (lo := 384) (n := 128)
    ref_46_0_valid short_46 (by decide +kernel)

private theorem chunk_46_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨46, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨46, by decide⟩) (sbMin := sbMin_46) (ref := ref_46_1) (lo := 512) (n := 128)
    ref_46_1_valid short_46 (by decide +kernel)

private theorem chunk_46_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨46, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨46, by decide⟩) (sbMin := sbMin_46) (ref := ref_46_1) (lo := 640) (n := 128)
    ref_46_1_valid short_46 (by decide +kernel)

private theorem chunk_46_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨46, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨46, by decide⟩) (sbMin := sbMin_46) (ref := ref_46_1) (lo := 768) (n := 128)
    ref_46_1_valid short_46 (by decide +kernel)

private theorem chunk_46_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨46, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨46, by decide⟩) (sbMin := sbMin_46) (ref := ref_46_1) (lo := 896) (n := 128)
    ref_46_1_valid short_46 (by decide +kernel)

theorem block_46 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨46, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_46_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_46_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_46_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_46_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_46_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_46_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_46_6 j (by omega) h6
  exact chunk_46_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_15 : ℕ := 17256435024466

private theorem short_15 : ∀ k : StripPrice.Bin, (sbMin_15 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨15, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨15, by decide⟩) (lnMLo := 208876146105116) (fullHi := 716530706664509) (sbMin := sbMin_15) (by decide +kernel)

private def ref_15_0 : RefSpec := { sh := 5, m0 := 209771034574848, d0 := 151125672067072, nNeg := 160, nPos := 288, expM0Up := 2653944580836276491, q0Lo := 125563147170713, q0Hi := 125563149681977, bLo := SN.mk true 186085052826110, bHi := SN.mk true 186085044679020, cLo := 2129260575673126, cHi := 2129260747421354 }
private theorem ref_15_0_valid : ref_15_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_15_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨15, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨15, by decide⟩) (sbMin := sbMin_15) (ref := ref_15_0) (lo := 0) (n := 128)
    ref_15_0_valid short_15 (by decide +kernel)

private theorem chunk_15_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨15, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨15, by decide⟩) (sbMin := sbMin_15) (ref := ref_15_0) (lo := 128) (n := 128)
    ref_15_0_valid short_15 (by decide +kernel)

private theorem chunk_15_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨15, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨15, by decide⟩) (sbMin := sbMin_15) (ref := ref_15_0) (lo := 256) (n := 128)
    ref_15_0_valid short_15 (by decide +kernel)

private theorem chunk_15_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨15, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨15, by decide⟩) (sbMin := sbMin_15) (ref := ref_15_0) (lo := 384) (n := 128)
    ref_15_0_valid short_15 (by decide +kernel)

private theorem chunk_15_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨15, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨15, by decide⟩) (sbMin := sbMin_15) (ref := ref_15_0) (lo := 512) (n := 128)
    ref_15_0_valid short_15 (by decide +kernel)

private theorem chunk_15_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨15, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨15, by decide⟩) (sbMin := sbMin_15) (ref := ref_15_0) (lo := 640) (n := 128)
    ref_15_0_valid short_15 (by decide +kernel)

private theorem chunk_15_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨15, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨15, by decide⟩) (sbMin := sbMin_15) (ref := ref_15_0) (lo := 768) (n := 128)
    ref_15_0_valid short_15 (by decide +kernel)

private theorem chunk_15_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨15, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨15, by decide⟩) (sbMin := sbMin_15) (ref := ref_15_0) (lo := 896) (n := 128)
    ref_15_0_valid short_15 (by decide +kernel)

theorem block_15 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨15, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_15_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_15_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_15_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_15_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_15_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_15_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_15_6 j (by omega) h6
  exact chunk_15_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

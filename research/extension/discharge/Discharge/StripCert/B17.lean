import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_17 : ℕ := 17664181443204

private theorem short_17 : ∀ k : StripPrice.Bin, (sbMin_17 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨17, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨17, by decide⟩) (lnMLo := 212458822282205) (fullHi := 718698498866222) (sbMin := sbMin_17) (by decide +kernel)

private def ref_17_0 : RefSpec := { sh := 5, m0 := 213356258525184, d0 := 152049358471168, nNeg := 160, nPos := 288, expM0Up := 3253864741855296380, q0Lo := 121802983386628, q0Hi := 121802985822689, bLo := SN.mk true 189486923361835, bHi := SN.mk true 189486915078669, cLo := 2202594950942352, cHi := 2202595128557330 }
private theorem ref_17_0_valid : ref_17_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_17_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨17, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨17, by decide⟩) (sbMin := sbMin_17) (ref := ref_17_0) (lo := 0) (n := 128)
    ref_17_0_valid short_17 (by decide +kernel)

private theorem chunk_17_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨17, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨17, by decide⟩) (sbMin := sbMin_17) (ref := ref_17_0) (lo := 128) (n := 128)
    ref_17_0_valid short_17 (by decide +kernel)

private theorem chunk_17_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨17, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨17, by decide⟩) (sbMin := sbMin_17) (ref := ref_17_0) (lo := 256) (n := 128)
    ref_17_0_valid short_17 (by decide +kernel)

private theorem chunk_17_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨17, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨17, by decide⟩) (sbMin := sbMin_17) (ref := ref_17_0) (lo := 384) (n := 128)
    ref_17_0_valid short_17 (by decide +kernel)

private theorem chunk_17_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨17, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨17, by decide⟩) (sbMin := sbMin_17) (ref := ref_17_0) (lo := 512) (n := 128)
    ref_17_0_valid short_17 (by decide +kernel)

private theorem chunk_17_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨17, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨17, by decide⟩) (sbMin := sbMin_17) (ref := ref_17_0) (lo := 640) (n := 128)
    ref_17_0_valid short_17 (by decide +kernel)

private theorem chunk_17_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨17, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨17, by decide⟩) (sbMin := sbMin_17) (ref := ref_17_0) (lo := 768) (n := 128)
    ref_17_0_valid short_17 (by decide +kernel)

private theorem chunk_17_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨17, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨17, by decide⟩) (sbMin := sbMin_17) (ref := ref_17_0) (lo := 896) (n := 128)
    ref_17_0_valid short_17 (by decide +kernel)

theorem block_17 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨17, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_17_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_17_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_17_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_17_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_17_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_17_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_17_6 j (by omega) h6
  exact chunk_17_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_0 : ℕ := 16355372513269

private theorem short_0 : ∀ k : StripPrice.Bin, (sbMin_0 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨0, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨0, by decide⟩) (lnMLo := 182351212899187) (fullHi := 700278091487105) (sbMin := sbMin_0) (by decide +kernel)

private def ref_0_0 : RefSpec := { sh := 5, m0 := 183225720766464, d0 := 144088905023488, nNeg := 160, nPos := 288, expM0Up := 586912615015950948, q0Lo := 157076345872395, q0Hi := 157076349013923, bLo := SN.mk true 160998841721816, bHi := SN.mk true 160998834578174, cLo := 1628827338571363, cHi := 1628827470284931 }
private theorem ref_0_0_valid : ref_0_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_0_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨0, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨0, by decide⟩) (sbMin := sbMin_0) (ref := ref_0_0) (lo := 0) (n := 128)
    ref_0_0_valid short_0 (by decide +kernel)

private theorem chunk_0_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨0, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨0, by decide⟩) (sbMin := sbMin_0) (ref := ref_0_0) (lo := 128) (n := 128)
    ref_0_0_valid short_0 (by decide +kernel)

private theorem chunk_0_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨0, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨0, by decide⟩) (sbMin := sbMin_0) (ref := ref_0_0) (lo := 256) (n := 128)
    ref_0_0_valid short_0 (by decide +kernel)

private theorem chunk_0_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨0, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨0, by decide⟩) (sbMin := sbMin_0) (ref := ref_0_0) (lo := 384) (n := 128)
    ref_0_0_valid short_0 (by decide +kernel)

private theorem chunk_0_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨0, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨0, by decide⟩) (sbMin := sbMin_0) (ref := ref_0_0) (lo := 512) (n := 128)
    ref_0_0_valid short_0 (by decide +kernel)

private theorem chunk_0_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨0, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨0, by decide⟩) (sbMin := sbMin_0) (ref := ref_0_0) (lo := 640) (n := 128)
    ref_0_0_valid short_0 (by decide +kernel)

private theorem chunk_0_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨0, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨0, by decide⟩) (sbMin := sbMin_0) (ref := ref_0_0) (lo := 768) (n := 128)
    ref_0_0_valid short_0 (by decide +kernel)

private theorem chunk_0_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨0, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨0, by decide⟩) (sbMin := sbMin_0) (ref := ref_0_0) (lo := 896) (n := 128)
    ref_0_0_valid short_0 (by decide +kernel)

theorem block_0 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨0, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_0_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_0_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_0_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_0_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_0_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_0_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_0_6 j (by omega) h6
  exact chunk_0_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_12 : ℕ := 16781385904454

private theorem short_12 : ∀ k : StripPrice.Bin, (sbMin_12 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨12, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨12, by decide⟩) (lnMLo := 203522443192234) (fullHi := 713279355327269) (sbMin := sbMin_12) (by decide +kernel)

private def ref_12_0 : RefSpec := { sh := 5, m0 := 204413331308544, d0 := 149727123341312, nNeg := 160, nPos := 288, expM0Up := 1957164776410574719, q0Lo := 131490277970150, q0Hi := 131490280599957, bLo := SN.mk true 181005192476228, bHi := SN.mk true 181005184532332, cLo := 2022187932614368, cHi := 2022188095796785 }
private theorem ref_12_0_valid : ref_12_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_12_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨12, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨12, by decide⟩) (sbMin := sbMin_12) (ref := ref_12_0) (lo := 0) (n := 128)
    ref_12_0_valid short_12 (by decide +kernel)

private theorem chunk_12_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨12, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨12, by decide⟩) (sbMin := sbMin_12) (ref := ref_12_0) (lo := 128) (n := 128)
    ref_12_0_valid short_12 (by decide +kernel)

private theorem chunk_12_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨12, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨12, by decide⟩) (sbMin := sbMin_12) (ref := ref_12_0) (lo := 256) (n := 128)
    ref_12_0_valid short_12 (by decide +kernel)

private theorem chunk_12_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨12, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨12, by decide⟩) (sbMin := sbMin_12) (ref := ref_12_0) (lo := 384) (n := 128)
    ref_12_0_valid short_12 (by decide +kernel)

private theorem chunk_12_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨12, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨12, by decide⟩) (sbMin := sbMin_12) (ref := ref_12_0) (lo := 512) (n := 128)
    ref_12_0_valid short_12 (by decide +kernel)

private theorem chunk_12_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨12, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨12, by decide⟩) (sbMin := sbMin_12) (ref := ref_12_0) (lo := 640) (n := 128)
    ref_12_0_valid short_12 (by decide +kernel)

private theorem chunk_12_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨12, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨12, by decide⟩) (sbMin := sbMin_12) (ref := ref_12_0) (lo := 768) (n := 128)
    ref_12_0_valid short_12 (by decide +kernel)

private theorem chunk_12_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨12, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨12, by decide⟩) (sbMin := sbMin_12) (ref := ref_12_0) (lo := 896) (n := 128)
    ref_12_0_valid short_12 (by decide +kernel)

theorem block_12 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨12, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_12_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_12_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_12_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_12_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_12_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_12_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_12_6 j (by omega) h6
  exact chunk_12_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_32 : ℕ := 23365294787632

private theorem short_32 : ∀ k : StripPrice.Bin, (sbMin_32 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨32, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨32, by decide⟩) (lnMLo := 239674355473415) (fullHi := 734962512626085) (sbMin := sbMin_32) (by decide +kernel)

private def ref_32_0 : RefSpec := { sh := 5, m0 := 240592256761856, d0 := 158962913640448, nNeg := 160, nPos := 288, expM0Up := 15302721630084036508, q0Lo := 95655990235840, q0Hi := 95655992148961, bLo := SN.mk true 215446158296204, bHi := SN.mk true 215446148974669, cLo := 2805250370752607, cHi := 2805250596580021 }
private theorem ref_32_0_valid : ref_32_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_32_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨32, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨32, by decide⟩) (sbMin := sbMin_32) (ref := ref_32_0) (lo := 0) (n := 128)
    ref_32_0_valid short_32 (by decide +kernel)

private theorem chunk_32_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨32, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨32, by decide⟩) (sbMin := sbMin_32) (ref := ref_32_0) (lo := 128) (n := 128)
    ref_32_0_valid short_32 (by decide +kernel)

private theorem chunk_32_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨32, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨32, by decide⟩) (sbMin := sbMin_32) (ref := ref_32_0) (lo := 256) (n := 128)
    ref_32_0_valid short_32 (by decide +kernel)

private theorem chunk_32_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨32, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨32, by decide⟩) (sbMin := sbMin_32) (ref := ref_32_0) (lo := 384) (n := 128)
    ref_32_0_valid short_32 (by decide +kernel)

private theorem chunk_32_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨32, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨32, by decide⟩) (sbMin := sbMin_32) (ref := ref_32_0) (lo := 512) (n := 128)
    ref_32_0_valid short_32 (by decide +kernel)

private theorem chunk_32_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨32, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨32, by decide⟩) (sbMin := sbMin_32) (ref := ref_32_0) (lo := 640) (n := 128)
    ref_32_0_valid short_32 (by decide +kernel)

private theorem chunk_32_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨32, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨32, by decide⟩) (sbMin := sbMin_32) (ref := ref_32_0) (lo := 768) (n := 128)
    ref_32_0_valid short_32 (by decide +kernel)

private theorem chunk_32_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨32, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨32, by decide⟩) (sbMin := sbMin_32) (ref := ref_32_0) (lo := 896) (n := 128)
    ref_32_0_valid short_32 (by decide +kernel)

theorem block_32 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨32, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_32_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_32_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_32_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_32_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_32_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_32_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_32_6 j (by omega) h6
  exact chunk_32_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

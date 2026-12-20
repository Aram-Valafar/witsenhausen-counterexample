import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_33 : ℕ := 23931125507657

private theorem short_33 : ∀ k : StripPrice.Bin, (sbMin_33 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨33, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨33, by decide⟩) (lnMLo := 241510408149183) (fullHi := 736047121217134) (sbMin := sbMin_33) (by decide +kernel)

private def ref_33_0 : RefSpec := { sh := 5, m0 := 242429697458176, d0 := 159420327657472, nNeg := 160, nPos := 288, expM0Up := 16987488594572946611, q0Lo := 94077124275463, q0Hi := 94077126157007, bLo := SN.mk true 217203559789809, bHi := SN.mk true 217203550397979, cLo := 2848801690507355, cHi := 2848801919818875 }
private theorem ref_33_0_valid : ref_33_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_33_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨33, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨33, by decide⟩) (sbMin := sbMin_33) (ref := ref_33_0) (lo := 0) (n := 128)
    ref_33_0_valid short_33 (by decide +kernel)

private theorem chunk_33_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨33, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨33, by decide⟩) (sbMin := sbMin_33) (ref := ref_33_0) (lo := 128) (n := 128)
    ref_33_0_valid short_33 (by decide +kernel)

private theorem chunk_33_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨33, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨33, by decide⟩) (sbMin := sbMin_33) (ref := ref_33_0) (lo := 256) (n := 128)
    ref_33_0_valid short_33 (by decide +kernel)

private theorem chunk_33_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨33, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨33, by decide⟩) (sbMin := sbMin_33) (ref := ref_33_0) (lo := 384) (n := 128)
    ref_33_0_valid short_33 (by decide +kernel)

private theorem chunk_33_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨33, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨33, by decide⟩) (sbMin := sbMin_33) (ref := ref_33_0) (lo := 512) (n := 128)
    ref_33_0_valid short_33 (by decide +kernel)

private theorem chunk_33_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨33, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨33, by decide⟩) (sbMin := sbMin_33) (ref := ref_33_0) (lo := 640) (n := 128)
    ref_33_0_valid short_33 (by decide +kernel)

private theorem chunk_33_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨33, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨33, by decide⟩) (sbMin := sbMin_33) (ref := ref_33_0) (lo := 768) (n := 128)
    ref_33_0_valid short_33 (by decide +kernel)

private theorem chunk_33_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨33, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨33, by decide⟩) (sbMin := sbMin_33) (ref := ref_33_0) (lo := 896) (n := 128)
    ref_33_0_valid short_33 (by decide +kernel)

theorem block_33 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨33, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_33_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_33_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_33_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_33_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_33_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_33_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_33_6 j (by omega) h6
  exact chunk_33_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

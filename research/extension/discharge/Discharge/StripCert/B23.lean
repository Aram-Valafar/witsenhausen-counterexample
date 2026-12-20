import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_23 : ℕ := 19356317895286

private theorem short_23 : ∀ k : StripPrice.Bin, (sbMin_23 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨23, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨23, by decide⟩) (lnMLo := 223271866267645) (fullHi := 725202937360683) (sbMin := sbMin_23) (by decide +kernel)

private def ref_23_0 : RefSpec := { sh := 5, m0 := 224177428627456, d0 := 154820149248000, nNeg := 160, nPos := 288, expM0Up := 6019208341005767537, q0Lo := 110867388629933, q0Hi := 110867390847282, bLo := SN.mk true 199777737066667, bHi := SN.mk true 199777728371869, cLo := 2432392252150408, cHi := 2432392448149172 }
private theorem ref_23_0_valid : ref_23_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_23_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨23, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨23, by decide⟩) (sbMin := sbMin_23) (ref := ref_23_0) (lo := 0) (n := 128)
    ref_23_0_valid short_23 (by decide +kernel)

private theorem chunk_23_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨23, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨23, by decide⟩) (sbMin := sbMin_23) (ref := ref_23_0) (lo := 128) (n := 128)
    ref_23_0_valid short_23 (by decide +kernel)

private theorem chunk_23_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨23, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨23, by decide⟩) (sbMin := sbMin_23) (ref := ref_23_0) (lo := 256) (n := 128)
    ref_23_0_valid short_23 (by decide +kernel)

private theorem chunk_23_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨23, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨23, by decide⟩) (sbMin := sbMin_23) (ref := ref_23_0) (lo := 384) (n := 128)
    ref_23_0_valid short_23 (by decide +kernel)

private theorem chunk_23_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨23, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨23, by decide⟩) (sbMin := sbMin_23) (ref := ref_23_0) (lo := 512) (n := 128)
    ref_23_0_valid short_23 (by decide +kernel)

private theorem chunk_23_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨23, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨23, by decide⟩) (sbMin := sbMin_23) (ref := ref_23_0) (lo := 640) (n := 128)
    ref_23_0_valid short_23 (by decide +kernel)

private theorem chunk_23_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨23, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨23, by decide⟩) (sbMin := sbMin_23) (ref := ref_23_0) (lo := 768) (n := 128)
    ref_23_0_valid short_23 (by decide +kernel)

private theorem chunk_23_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨23, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨23, by decide⟩) (sbMin := sbMin_23) (ref := ref_23_0) (lo := 896) (n := 128)
    ref_23_0_valid short_23 (by decide +kernel)

theorem block_23 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨23, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_23_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_23_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_23_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_23_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_23_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_23_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_23_6 j (by omega) h6
  exact chunk_23_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

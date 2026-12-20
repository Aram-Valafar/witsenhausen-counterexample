import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_10 : ℕ := 16551771067007

private theorem short_10 : ∀ k : StripPrice.Bin, (sbMin_10 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨10, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨10, by decide⟩) (lnMLo := 199966845823826) (fullHi := 711112014626413) (sbMin := sbMin_10) (by decide +kernel)

private def ref_10_0 : RefSpec := { sh := 5, m0 := 200854950903808, d0 := 148794578567168, nNeg := 160, nPos := 288, expM0Up := 1598756877182403398, q0Lo := 135513732101144, q0Hi := 135513734811419, bLo := SN.mk true 177636402123531, bHi := SN.mk true 177636394314387, cLo := 1952787732819233, cHi := 1952787890449634 }
private theorem ref_10_0_valid : ref_10_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_10_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨10, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨10, by decide⟩) (sbMin := sbMin_10) (ref := ref_10_0) (lo := 0) (n := 128)
    ref_10_0_valid short_10 (by decide +kernel)

private theorem chunk_10_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨10, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨10, by decide⟩) (sbMin := sbMin_10) (ref := ref_10_0) (lo := 128) (n := 128)
    ref_10_0_valid short_10 (by decide +kernel)

private theorem chunk_10_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨10, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨10, by decide⟩) (sbMin := sbMin_10) (ref := ref_10_0) (lo := 256) (n := 128)
    ref_10_0_valid short_10 (by decide +kernel)

private theorem chunk_10_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨10, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨10, by decide⟩) (sbMin := sbMin_10) (ref := ref_10_0) (lo := 384) (n := 128)
    ref_10_0_valid short_10 (by decide +kernel)

private theorem chunk_10_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨10, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨10, by decide⟩) (sbMin := sbMin_10) (ref := ref_10_0) (lo := 512) (n := 128)
    ref_10_0_valid short_10 (by decide +kernel)

private theorem chunk_10_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨10, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨10, by decide⟩) (sbMin := sbMin_10) (ref := ref_10_0) (lo := 640) (n := 128)
    ref_10_0_valid short_10 (by decide +kernel)

private theorem chunk_10_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨10, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨10, by decide⟩) (sbMin := sbMin_10) (ref := ref_10_0) (lo := 768) (n := 128)
    ref_10_0_valid short_10 (by decide +kernel)

private theorem chunk_10_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨10, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨10, by decide⟩) (sbMin := sbMin_10) (ref := ref_10_0) (lo := 896) (n := 128)
    ref_10_0_valid short_10 (by decide +kernel)

theorem block_10 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨10, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_10_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_10_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_10_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_10_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_10_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_10_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_10_6 j (by omega) h6
  exact chunk_10_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

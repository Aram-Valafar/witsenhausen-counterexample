import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_5 : ℕ := 16263902444558

private theorem short_5 : ∀ k : StripPrice.Bin, (sbMin_5 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨5, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨5, by decide⟩) (lnMLo := 191125217142951) (fullHi := 705694468078405) (sbMin := sbMin_5) (by decide +kernel)

private def ref_5_0 : RefSpec := { sh := 5, m0 := 192006512967680, d0 := 146454895132672, nNeg := 160, nPos := 288, expM0Up := 966814059188538172, q0Lo := 145927760194886, q0Hi := 145927763113442, bLo := SN.mk true 169275525927826, bHi := SN.mk true 169275518453117, cLo := 1786082099563534, cHi := 1786082243857483 }
private theorem ref_5_0_valid : ref_5_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_5_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨5, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨5, by decide⟩) (sbMin := sbMin_5) (ref := ref_5_0) (lo := 0) (n := 128)
    ref_5_0_valid short_5 (by decide +kernel)

private theorem chunk_5_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨5, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨5, by decide⟩) (sbMin := sbMin_5) (ref := ref_5_0) (lo := 128) (n := 128)
    ref_5_0_valid short_5 (by decide +kernel)

private theorem chunk_5_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨5, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨5, by decide⟩) (sbMin := sbMin_5) (ref := ref_5_0) (lo := 256) (n := 128)
    ref_5_0_valid short_5 (by decide +kernel)

private theorem chunk_5_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨5, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨5, by decide⟩) (sbMin := sbMin_5) (ref := ref_5_0) (lo := 384) (n := 128)
    ref_5_0_valid short_5 (by decide +kernel)

private theorem chunk_5_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨5, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨5, by decide⟩) (sbMin := sbMin_5) (ref := ref_5_0) (lo := 512) (n := 128)
    ref_5_0_valid short_5 (by decide +kernel)

private theorem chunk_5_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨5, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨5, by decide⟩) (sbMin := sbMin_5) (ref := ref_5_0) (lo := 640) (n := 128)
    ref_5_0_valid short_5 (by decide +kernel)

private theorem chunk_5_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨5, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨5, by decide⟩) (sbMin := sbMin_5) (ref := ref_5_0) (lo := 768) (n := 128)
    ref_5_0_valid short_5 (by decide +kernel)

private theorem chunk_5_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨5, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨5, by decide⟩) (sbMin := sbMin_5) (ref := ref_5_0) (lo := 896) (n := 128)
    ref_5_0_valid short_5 (by decide +kernel)

theorem block_5 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨5, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_5_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_5_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_5_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_5_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_5_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_5_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_5_6 j (by omega) h6
  exact chunk_5_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

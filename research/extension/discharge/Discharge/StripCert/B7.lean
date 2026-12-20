import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_7 : ℕ := 16331522549099

private theorem short_7 : ∀ k : StripPrice.Bin, (sbMin_7 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨7, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨7, by decide⟩) (lnMLo := 194653750685196) (fullHi := 707861347683756) (sbMin := sbMin_7) (by decide +kernel)

private def ref_7_0 : RefSpec := { sh := 5, m0 := 195537781391360, d0 := 147396029841408, nNeg := 160, nPos := 288, expM0Up := 1181730963543843231, q0Lo := 141642772898862, q0Hi := 141642775731719, bLo := SN.mk true 172610439320287, bHi := SN.mk true 172610431712181, cLo := 1851629786338332, cHi := 1851629935876097 }
private theorem ref_7_0_valid : ref_7_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_7_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨7, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨7, by decide⟩) (sbMin := sbMin_7) (ref := ref_7_0) (lo := 0) (n := 128)
    ref_7_0_valid short_7 (by decide +kernel)

private theorem chunk_7_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨7, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨7, by decide⟩) (sbMin := sbMin_7) (ref := ref_7_0) (lo := 128) (n := 128)
    ref_7_0_valid short_7 (by decide +kernel)

private theorem chunk_7_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨7, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨7, by decide⟩) (sbMin := sbMin_7) (ref := ref_7_0) (lo := 256) (n := 128)
    ref_7_0_valid short_7 (by decide +kernel)

private theorem chunk_7_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨7, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨7, by decide⟩) (sbMin := sbMin_7) (ref := ref_7_0) (lo := 384) (n := 128)
    ref_7_0_valid short_7 (by decide +kernel)

private theorem chunk_7_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨7, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨7, by decide⟩) (sbMin := sbMin_7) (ref := ref_7_0) (lo := 512) (n := 128)
    ref_7_0_valid short_7 (by decide +kernel)

private theorem chunk_7_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨7, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨7, by decide⟩) (sbMin := sbMin_7) (ref := ref_7_0) (lo := 640) (n := 128)
    ref_7_0_valid short_7 (by decide +kernel)

private theorem chunk_7_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨7, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨7, by decide⟩) (sbMin := sbMin_7) (ref := ref_7_0) (lo := 768) (n := 128)
    ref_7_0_valid short_7 (by decide +kernel)

private theorem chunk_7_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨7, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨7, by decide⟩) (sbMin := sbMin_7) (ref := ref_7_0) (lo := 896) (n := 128)
    ref_7_0_valid short_7 (by decide +kernel)

theorem block_7 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨7, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_7_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_7_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_7_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_7_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_7_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_7_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_7_6 j (by omega) h6
  exact chunk_7_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_42 : ℕ := 30241638956675

private theorem short_42 : ∀ k : StripPrice.Bin, (sbMin_42 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨42, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨42, by decide⟩) (lnMLo := 258156903516586) (fullHi := 745810452618819) (sbMin := sbMin_42) (by decide +kernel)

private def ref_42_0 : RefSpec := { sh := 5, m0 := 258622529470464, d0 := 163449006981120, nNeg := 160, nPos := 288, expM0Up := 42645981136314224241, q0Lo := 80681754290359, q0Hi := 80681755903995, bLo := SN.mk true 232733916047906, bHi := SN.mk true 232733906034861, cLo := 3248835709136008, cHi := 3248835970450250 }
private theorem ref_42_0_valid : ref_42_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_42_1 : RefSpec := { sh := 5, m0 := 259554268938240, d0 := 163677713989632, nNeg := 160, nPos := 288, expM0Up := 44965534552425779089, q0Lo := 79970126773513, q0Hi := 79970128372916, bLo := SN.mk true 233628926034008, bHi := SN.mk true 233628915985163, cLo := 3272720800040036, cHi := 3272721063265085 }
private theorem ref_42_1_valid : ref_42_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_42_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨42, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨42, by decide⟩) (sbMin := sbMin_42) (ref := ref_42_0) (lo := 0) (n := 128)
    ref_42_0_valid short_42 (by decide +kernel)

private theorem chunk_42_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨42, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨42, by decide⟩) (sbMin := sbMin_42) (ref := ref_42_0) (lo := 128) (n := 128)
    ref_42_0_valid short_42 (by decide +kernel)

private theorem chunk_42_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨42, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨42, by decide⟩) (sbMin := sbMin_42) (ref := ref_42_0) (lo := 256) (n := 128)
    ref_42_0_valid short_42 (by decide +kernel)

private theorem chunk_42_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨42, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨42, by decide⟩) (sbMin := sbMin_42) (ref := ref_42_0) (lo := 384) (n := 128)
    ref_42_0_valid short_42 (by decide +kernel)

private theorem chunk_42_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨42, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨42, by decide⟩) (sbMin := sbMin_42) (ref := ref_42_1) (lo := 512) (n := 128)
    ref_42_1_valid short_42 (by decide +kernel)

private theorem chunk_42_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨42, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨42, by decide⟩) (sbMin := sbMin_42) (ref := ref_42_1) (lo := 640) (n := 128)
    ref_42_1_valid short_42 (by decide +kernel)

private theorem chunk_42_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨42, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨42, by decide⟩) (sbMin := sbMin_42) (ref := ref_42_1) (lo := 768) (n := 128)
    ref_42_1_valid short_42 (by decide +kernel)

private theorem chunk_42_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨42, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨42, by decide⟩) (sbMin := sbMin_42) (ref := ref_42_1) (lo := 896) (n := 128)
    ref_42_1_valid short_42 (by decide +kernel)

theorem block_42 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨42, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_42_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_42_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_42_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_42_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_42_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_42_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_42_6 j (by omega) h6
  exact chunk_42_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

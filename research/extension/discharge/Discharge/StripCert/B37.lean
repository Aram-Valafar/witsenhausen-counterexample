import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_37 : ℕ := 26456868846259

private theorem short_37 : ∀ k : StripPrice.Bin, (sbMin_37 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨37, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨37, by decide⟩) (lnMLo := 248881732709216) (fullHi := 740385970490710) (sbMin := sbMin_37) (by decide +kernel)

private def ref_37_0 : RefSpec := { sh := 5, m0 := 249344057933824, d0 := 161144488591360, nNeg := 160, nPos := 288, expM0Up := 25166481167468298449, q0Lo := 88203305197297, q0Hi := 88203306961364, bLo := SN.mk true 223826754443496, bHi := SN.mk true 223826744786738, cLo := 3016069960748404, cHi := 3016070203441385 }
private theorem ref_37_0_valid : ref_37_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_37_1 : RefSpec := { sh := 5, m0 := 250268818079744, d0 := 161373195599872, nNeg := 160, nPos := 288, expM0Up := 26524783571079994452, q0Lo := 87449786003691, q0Hi := 87449787752688, bLo := SN.mk true 224713101225368, bHi := SN.mk true 224713091533156, cLo := 3038830999603827, cHi := 3038831244117692 }
private theorem ref_37_1_valid : ref_37_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_37_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨37, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨37, by decide⟩) (sbMin := sbMin_37) (ref := ref_37_0) (lo := 0) (n := 128)
    ref_37_0_valid short_37 (by decide +kernel)

private theorem chunk_37_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨37, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨37, by decide⟩) (sbMin := sbMin_37) (ref := ref_37_0) (lo := 128) (n := 128)
    ref_37_0_valid short_37 (by decide +kernel)

private theorem chunk_37_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨37, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨37, by decide⟩) (sbMin := sbMin_37) (ref := ref_37_0) (lo := 256) (n := 128)
    ref_37_0_valid short_37 (by decide +kernel)

private theorem chunk_37_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨37, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨37, by decide⟩) (sbMin := sbMin_37) (ref := ref_37_0) (lo := 384) (n := 128)
    ref_37_0_valid short_37 (by decide +kernel)

private theorem chunk_37_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨37, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨37, by decide⟩) (sbMin := sbMin_37) (ref := ref_37_1) (lo := 512) (n := 128)
    ref_37_1_valid short_37 (by decide +kernel)

private theorem chunk_37_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨37, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨37, by decide⟩) (sbMin := sbMin_37) (ref := ref_37_1) (lo := 640) (n := 128)
    ref_37_1_valid short_37 (by decide +kernel)

private theorem chunk_37_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨37, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨37, by decide⟩) (sbMin := sbMin_37) (ref := ref_37_1) (lo := 768) (n := 128)
    ref_37_1_valid short_37 (by decide +kernel)

private theorem chunk_37_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨37, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨37, by decide⟩) (sbMin := sbMin_37) (ref := ref_37_1) (lo := 896) (n := 128)
    ref_37_1_valid short_37 (by decide +kernel)

theorem block_37 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨37, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_37_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_37_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_37_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_37_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_37_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_37_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_37_6 j (by omega) h6
  exact chunk_37_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

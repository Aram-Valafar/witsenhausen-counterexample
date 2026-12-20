import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_27 : ℕ := 20906240541012

private theorem short_27 : ∀ k : StripPrice.Bin, (sbMin_27 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨27, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨27, by decide⟩) (lnMLo := 230534756498299) (fullHi := 729540100174513) (sbMin := sbMin_27) (by decide +kernel)

private def ref_27_0 : RefSpec := { sh := 5, m0 := 231445855469568, d0 := 156667253620736, nNeg := 160, nPos := 288, expM0Up := 9098576540286350137, q0Lo := 103880811511860, q0Hi := 103880813589478, bLo := SN.mk true 206708501543229, bHi := SN.mk true 206708492571201, cLo := 2593899951436582, cHi := 2593900160355961 }
private theorem ref_27_0_valid : ref_27_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_27_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨27, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨27, by decide⟩) (sbMin := sbMin_27) (ref := ref_27_0) (lo := 0) (n := 128)
    ref_27_0_valid short_27 (by decide +kernel)

private theorem chunk_27_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨27, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨27, by decide⟩) (sbMin := sbMin_27) (ref := ref_27_0) (lo := 128) (n := 128)
    ref_27_0_valid short_27 (by decide +kernel)

private theorem chunk_27_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨27, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨27, by decide⟩) (sbMin := sbMin_27) (ref := ref_27_0) (lo := 256) (n := 128)
    ref_27_0_valid short_27 (by decide +kernel)

private theorem chunk_27_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨27, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨27, by decide⟩) (sbMin := sbMin_27) (ref := ref_27_0) (lo := 384) (n := 128)
    ref_27_0_valid short_27 (by decide +kernel)

private theorem chunk_27_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨27, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨27, by decide⟩) (sbMin := sbMin_27) (ref := ref_27_0) (lo := 512) (n := 128)
    ref_27_0_valid short_27 (by decide +kernel)

private theorem chunk_27_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨27, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨27, by decide⟩) (sbMin := sbMin_27) (ref := ref_27_0) (lo := 640) (n := 128)
    ref_27_0_valid short_27 (by decide +kernel)

private theorem chunk_27_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨27, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨27, by decide⟩) (sbMin := sbMin_27) (ref := ref_27_0) (lo := 768) (n := 128)
    ref_27_0_valid short_27 (by decide +kernel)

private theorem chunk_27_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨27, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨27, by decide⟩) (sbMin := sbMin_27) (ref := ref_27_0) (lo := 896) (n := 128)
    ref_27_0_valid short_27 (by decide +kernel)

theorem block_27 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨27, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_27_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_27_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_27_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_27_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_27_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_27_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_27_6 j (by omega) h6
  exact chunk_27_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_11 : ℕ := 16658089617296

private theorem short_11 : ∀ k : StripPrice.Bin, (sbMin_11 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨11, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨11, by decide⟩) (lnMLo := 201743290903529) (fullHi := 712195662165639) (sbMin := sbMin_11) (by decide +kernel)

private def ref_11_0 : RefSpec := { sh := 5, m0 := 202632798928896, d0 := 149260850954240, nNeg := 160, nPos := 288, expM0Up := 1768771672962187724, q0Lo := 133495278642728, q0Hi := 133495281312634, bLo := SN.mk true 179319008524664, bHi := SN.mk true 179319000648215, cLo := 1987290826799361, cHi := 1987290987190009 }
private theorem ref_11_0_valid : ref_11_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_11_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨11, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨11, by decide⟩) (sbMin := sbMin_11) (ref := ref_11_0) (lo := 0) (n := 128)
    ref_11_0_valid short_11 (by decide +kernel)

private theorem chunk_11_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨11, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨11, by decide⟩) (sbMin := sbMin_11) (ref := ref_11_0) (lo := 128) (n := 128)
    ref_11_0_valid short_11 (by decide +kernel)

private theorem chunk_11_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨11, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨11, by decide⟩) (sbMin := sbMin_11) (ref := ref_11_0) (lo := 256) (n := 128)
    ref_11_0_valid short_11 (by decide +kernel)

private theorem chunk_11_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨11, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨11, by decide⟩) (sbMin := sbMin_11) (ref := ref_11_0) (lo := 384) (n := 128)
    ref_11_0_valid short_11 (by decide +kernel)

private theorem chunk_11_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨11, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨11, by decide⟩) (sbMin := sbMin_11) (ref := ref_11_0) (lo := 512) (n := 128)
    ref_11_0_valid short_11 (by decide +kernel)

private theorem chunk_11_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨11, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨11, by decide⟩) (sbMin := sbMin_11) (ref := ref_11_0) (lo := 640) (n := 128)
    ref_11_0_valid short_11 (by decide +kernel)

private theorem chunk_11_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨11, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨11, by decide⟩) (sbMin := sbMin_11) (ref := ref_11_0) (lo := 768) (n := 128)
    ref_11_0_valid short_11 (by decide +kernel)

private theorem chunk_11_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨11, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨11, by decide⟩) (sbMin := sbMin_11) (ref := ref_11_0) (lo := 896) (n := 128)
    ref_11_0_valid short_11 (by decide +kernel)

theorem block_11 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨11, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_11_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_11_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_11_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_11_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_11_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_11_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_11_6 j (by omega) h6
  exact chunk_11_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

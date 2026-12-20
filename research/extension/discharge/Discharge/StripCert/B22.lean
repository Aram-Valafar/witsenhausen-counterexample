import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_22 : ℕ := 19023236694451

private theorem short_22 : ∀ k : StripPrice.Bin, (sbMin_22 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨22, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨22, by decide⟩) (lnMLo := 221462918701576) (fullHi := 724118754753115) (sbMin := sbMin_22) (by decide +kernel)

private def ref_22_0 : RefSpec := { sh := 5, m0 := 222367099912192, d0 := 154362735230976, nNeg := 160, nPos := 288, expM0Up := 5430604601063455135, q0Lo := 112597112913148, q0Hi := 112597115165092, bLo := SN.mk true 198055028614371, bHi := SN.mk true 198055019988482, cLo := 2393089254060318, cHi := 2393089446914842 }
private theorem ref_22_0_valid : ref_22_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_22_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨22, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨22, by decide⟩) (sbMin := sbMin_22) (ref := ref_22_0) (lo := 0) (n := 128)
    ref_22_0_valid short_22 (by decide +kernel)

private theorem chunk_22_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨22, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨22, by decide⟩) (sbMin := sbMin_22) (ref := ref_22_0) (lo := 128) (n := 128)
    ref_22_0_valid short_22 (by decide +kernel)

private theorem chunk_22_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨22, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨22, by decide⟩) (sbMin := sbMin_22) (ref := ref_22_0) (lo := 256) (n := 128)
    ref_22_0_valid short_22 (by decide +kernel)

private theorem chunk_22_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨22, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨22, by decide⟩) (sbMin := sbMin_22) (ref := ref_22_0) (lo := 384) (n := 128)
    ref_22_0_valid short_22 (by decide +kernel)

private theorem chunk_22_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨22, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨22, by decide⟩) (sbMin := sbMin_22) (ref := ref_22_0) (lo := 512) (n := 128)
    ref_22_0_valid short_22 (by decide +kernel)

private theorem chunk_22_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨22, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨22, by decide⟩) (sbMin := sbMin_22) (ref := ref_22_0) (lo := 640) (n := 128)
    ref_22_0_valid short_22 (by decide +kernel)

private theorem chunk_22_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨22, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨22, by decide⟩) (sbMin := sbMin_22) (ref := ref_22_0) (lo := 768) (n := 128)
    ref_22_0_valid short_22 (by decide +kernel)

private theorem chunk_22_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨22, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨22, by decide⟩) (sbMin := sbMin_22) (ref := ref_22_0) (lo := 896) (n := 128)
    ref_22_0_valid short_22 (by decide +kernel)

theorem block_22 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨22, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_22_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_22_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_22_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_22_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_22_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_22_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_22_6 j (by omega) h6
  exact chunk_22_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_3 : ℕ := 16256932334502

private theorem short_3 : ∀ k : StripPrice.Bin, (sbMin_3 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨3, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨3, by decide⟩) (lnMLo := 187607503731418) (fullHi := 703527775632832) (sbMin := sbMin_3) (by decide +kernel)

private def ref_3_0 : RefSpec := { sh := 5, m0 := 188485981962240, d0 := 145513760423936, nNeg := 160, nPos := 288, expM0Up := 791466198031408010, q0Lo := 150263542177660, q0Hi := 150263545182932, bLo := SN.mk true 165955154793027, bHi := SN.mk true 165955147451133, cLo := 1722067181955111, cHi := 1722067321127866 }
private theorem ref_3_0_valid : ref_3_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_3_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨3, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨3, by decide⟩) (sbMin := sbMin_3) (ref := ref_3_0) (lo := 0) (n := 128)
    ref_3_0_valid short_3 (by decide +kernel)

private theorem chunk_3_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨3, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨3, by decide⟩) (sbMin := sbMin_3) (ref := ref_3_0) (lo := 128) (n := 128)
    ref_3_0_valid short_3 (by decide +kernel)

private theorem chunk_3_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨3, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨3, by decide⟩) (sbMin := sbMin_3) (ref := ref_3_0) (lo := 256) (n := 128)
    ref_3_0_valid short_3 (by decide +kernel)

private theorem chunk_3_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨3, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨3, by decide⟩) (sbMin := sbMin_3) (ref := ref_3_0) (lo := 384) (n := 128)
    ref_3_0_valid short_3 (by decide +kernel)

private theorem chunk_3_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨3, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨3, by decide⟩) (sbMin := sbMin_3) (ref := ref_3_0) (lo := 512) (n := 128)
    ref_3_0_valid short_3 (by decide +kernel)

private theorem chunk_3_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨3, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨3, by decide⟩) (sbMin := sbMin_3) (ref := ref_3_0) (lo := 640) (n := 128)
    ref_3_0_valid short_3 (by decide +kernel)

private theorem chunk_3_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨3, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨3, by decide⟩) (sbMin := sbMin_3) (ref := ref_3_0) (lo := 768) (n := 128)
    ref_3_0_valid short_3 (by decide +kernel)

private theorem chunk_3_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨3, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨3, by decide⟩) (sbMin := sbMin_3) (ref := ref_3_0) (lo := 896) (n := 128)
    ref_3_0_valid short_3 (by decide +kernel)

theorem block_3 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨3, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_3_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_3_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_3_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_3_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_3_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_3_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_3_6 j (by omega) h6
  exact chunk_3_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

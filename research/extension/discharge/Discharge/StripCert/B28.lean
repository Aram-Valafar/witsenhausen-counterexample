import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_28 : ℕ := 21350222584477

private theorem short_28 : ∀ k : StripPrice.Bin, (sbMin_28 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨28, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨28, by decide⟩) (lnMLo := 232357254820142) (fullHi := 730624497975867) (sbMin := sbMin_28) (by decide +kernel)

private def ref_28_0 : RefSpec := { sh := 5, m0 := 233269605957632, d0 := 157124667637760, nNeg := 160, nPos := 288, expM0Up := 10092435572253543520, q0Lo := 102224814737568, q0Hi := 102224816782065, bLo := SN.mk true 208448524293162, bHi := SN.mk true 208448515251532, cLo := 2635300825953486, cHi := 2635301038184935 }
private theorem ref_28_0_valid : ref_28_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_28_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨28, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨28, by decide⟩) (sbMin := sbMin_28) (ref := ref_28_0) (lo := 0) (n := 128)
    ref_28_0_valid short_28 (by decide +kernel)

private theorem chunk_28_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨28, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨28, by decide⟩) (sbMin := sbMin_28) (ref := ref_28_0) (lo := 128) (n := 128)
    ref_28_0_valid short_28 (by decide +kernel)

private theorem chunk_28_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨28, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨28, by decide⟩) (sbMin := sbMin_28) (ref := ref_28_0) (lo := 256) (n := 128)
    ref_28_0_valid short_28 (by decide +kernel)

private theorem chunk_28_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨28, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨28, by decide⟩) (sbMin := sbMin_28) (ref := ref_28_0) (lo := 384) (n := 128)
    ref_28_0_valid short_28 (by decide +kernel)

private theorem chunk_28_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨28, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨28, by decide⟩) (sbMin := sbMin_28) (ref := ref_28_0) (lo := 512) (n := 128)
    ref_28_0_valid short_28 (by decide +kernel)

private theorem chunk_28_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨28, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨28, by decide⟩) (sbMin := sbMin_28) (ref := ref_28_0) (lo := 640) (n := 128)
    ref_28_0_valid short_28 (by decide +kernel)

private theorem chunk_28_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨28, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨28, by decide⟩) (sbMin := sbMin_28) (ref := ref_28_0) (lo := 768) (n := 128)
    ref_28_0_valid short_28 (by decide +kernel)

private theorem chunk_28_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨28, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨28, by decide⟩) (sbMin := sbMin_28) (ref := ref_28_0) (lo := 896) (n := 128)
    ref_28_0_valid short_28 (by decide +kernel)

theorem block_28 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨28, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_28_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_28_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_28_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_28_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_28_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_28_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_28_6 j (by omega) h6
  exact chunk_28_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

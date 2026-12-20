import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_50 : ℕ := 37901640914036

private theorem short_50 : ∀ k : StripPrice.Bin, (sbMin_50 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨50, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨50, by decide⟩) (lnMLo := 273138222399051) (fullHi := 754491703229261) (sbMin := sbMin_50) (by decide +kernel)

private def ref_50_0 : RefSpec := { sh := 5, m0 := 273609280978944, d0 := 167134625792000, nNeg := 160, nPos := 288, expM0Up := 99966110561669988614, q0Lo := 69559753277264, q0Hi := 69559754668460, bLo := SN.mk true 247160650054886, bHi := SN.mk true 247160639464772, cLo := 3644869216354339, cHi := 3644869509351264 }
private theorem ref_50_0_valid : ref_50_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_50_1 : RefSpec := { sh := 5, m0 := 274551757864960, d0 := 167372191170560, nNeg := 160, nPos := 288, expM0Up := 105467710288576463462, q0Lo := 68841113561800, q0Hi := 68841114938623, bLo := SN.mk true 248071627824773, bHi := SN.mk true 248071617198220, cLo := 3670664514772177, cHi := 3670664809832725 }
private theorem ref_50_1_valid : ref_50_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_50_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨50, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨50, by decide⟩) (sbMin := sbMin_50) (ref := ref_50_0) (lo := 0) (n := 128)
    ref_50_0_valid short_50 (by decide +kernel)

private theorem chunk_50_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨50, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨50, by decide⟩) (sbMin := sbMin_50) (ref := ref_50_0) (lo := 128) (n := 128)
    ref_50_0_valid short_50 (by decide +kernel)

private theorem chunk_50_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨50, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨50, by decide⟩) (sbMin := sbMin_50) (ref := ref_50_0) (lo := 256) (n := 128)
    ref_50_0_valid short_50 (by decide +kernel)

private theorem chunk_50_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨50, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨50, by decide⟩) (sbMin := sbMin_50) (ref := ref_50_0) (lo := 384) (n := 128)
    ref_50_0_valid short_50 (by decide +kernel)

private theorem chunk_50_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨50, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨50, by decide⟩) (sbMin := sbMin_50) (ref := ref_50_1) (lo := 512) (n := 128)
    ref_50_1_valid short_50 (by decide +kernel)

private theorem chunk_50_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨50, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨50, by decide⟩) (sbMin := sbMin_50) (ref := ref_50_1) (lo := 640) (n := 128)
    ref_50_1_valid short_50 (by decide +kernel)

private theorem chunk_50_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨50, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨50, by decide⟩) (sbMin := sbMin_50) (ref := ref_50_1) (lo := 768) (n := 128)
    ref_50_1_valid short_50 (by decide +kernel)

private theorem chunk_50_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨50, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨50, by decide⟩) (sbMin := sbMin_50) (ref := ref_50_1) (lo := 896) (n := 128)
    ref_50_1_valid short_50 (by decide +kernel)

theorem block_50 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨50, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_50_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_50_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_50_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_50_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_50_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_50_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_50_6 j (by omega) h6
  exact chunk_50_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_43 : ℕ := 31087395846619

private theorem short_43 : ∀ k : StripPrice.Bin, (sbMin_43 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨43, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨43, by decide⟩) (lnMLo := 260020074166257) (fullHi := 746895470121235) (sbMin := sbMin_43) (by decide +kernel)

private def ref_43_0 : RefSpec := { sh := 5, m0 := 260486545276928, d0 := 163906420998144, nNeg := 160, nPos := 288, expM0Up := 47412697473096370292, q0Lo := 79262339919127, q0Hi := 79262341504374, bLo := SN.mk true 234524654888974, bHi := SN.mk true 234524644804300, cLo := 3296715735953572, cHi := 3296716001098216 }
private theorem ref_43_0_valid : ref_43_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_43_1 : RefSpec := { sh := 5, m0 := 261419358486528, d0 := 164135128006656, nNeg := 160, nPos := 288, expM0Up := 49994568219560505964, q0Lo := 78558405482826, q0Hi := 78558407053995, bLo := SN.mk true 235421101809222, bHi := SN.mk true 235421091688690, cLo := 3320820714964540, cHi := 3320820982037584 }
private theorem ref_43_1_valid : ref_43_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_43_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨43, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨43, by decide⟩) (sbMin := sbMin_43) (ref := ref_43_0) (lo := 0) (n := 128)
    ref_43_0_valid short_43 (by decide +kernel)

private theorem chunk_43_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨43, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨43, by decide⟩) (sbMin := sbMin_43) (ref := ref_43_0) (lo := 128) (n := 128)
    ref_43_0_valid short_43 (by decide +kernel)

private theorem chunk_43_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨43, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨43, by decide⟩) (sbMin := sbMin_43) (ref := ref_43_0) (lo := 256) (n := 128)
    ref_43_0_valid short_43 (by decide +kernel)

private theorem chunk_43_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨43, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨43, by decide⟩) (sbMin := sbMin_43) (ref := ref_43_0) (lo := 384) (n := 128)
    ref_43_0_valid short_43 (by decide +kernel)

private theorem chunk_43_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨43, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨43, by decide⟩) (sbMin := sbMin_43) (ref := ref_43_1) (lo := 512) (n := 128)
    ref_43_1_valid short_43 (by decide +kernel)

private theorem chunk_43_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨43, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨43, by decide⟩) (sbMin := sbMin_43) (ref := ref_43_1) (lo := 640) (n := 128)
    ref_43_1_valid short_43 (by decide +kernel)

private theorem chunk_43_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨43, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨43, by decide⟩) (sbMin := sbMin_43) (ref := ref_43_1) (lo := 768) (n := 128)
    ref_43_1_valid short_43 (by decide +kernel)

private theorem chunk_43_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨43, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨43, by decide⟩) (sbMin := sbMin_43) (ref := ref_43_1) (lo := 896) (n := 128)
    ref_43_1_valid short_43 (by decide +kernel)

theorem block_43 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨43, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_43_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_43_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_43_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_43_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_43_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_43_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_43_6 j (by omega) h6
  exact chunk_43_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_45 : ℕ := 32871952955388

private theorem short_45 : ∀ k : StripPrice.Bin, (sbMin_45 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨45, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨45, by decide⟩) (lnMLo := 263754552831337) (fullHi := 749065624960292) (sbMin := sbMin_45) (by decide +kernel)

private def ref_45_0 : RefSpec := { sh := 5, m0 := 264222361518080, d0 := 164830107402240, nNeg := 160, nPos := 288, expM0Up := 58630007521440455463, q0Lo := 76390724281737, q0Hi := 76390725809553, bLo := SN.mk true 238118557787331, bHi := SN.mk true 238118547558900, cLo := 3393899460033997, cHi := 3393899732953340 }
private theorem ref_45_0_valid : ref_45_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_45_1 : RefSpec := { sh := 5, m0 := 265157859082240, d0 := 165058814410752, nNeg := 160, nPos := 288, expM0Up := 61832153934372302151, q0Lo := 75703719478801, q0Hi := 75703720992877, bLo := SN.mk true 239018348610562, bHi := SN.mk true 239018338346140, cLo := 3418460112282041, cHi := 3418460387166236 }
private theorem ref_45_1_valid : ref_45_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_45_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨45, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨45, by decide⟩) (sbMin := sbMin_45) (ref := ref_45_0) (lo := 0) (n := 128)
    ref_45_0_valid short_45 (by decide +kernel)

private theorem chunk_45_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨45, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨45, by decide⟩) (sbMin := sbMin_45) (ref := ref_45_0) (lo := 128) (n := 128)
    ref_45_0_valid short_45 (by decide +kernel)

private theorem chunk_45_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨45, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨45, by decide⟩) (sbMin := sbMin_45) (ref := ref_45_0) (lo := 256) (n := 128)
    ref_45_0_valid short_45 (by decide +kernel)

private theorem chunk_45_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨45, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨45, by decide⟩) (sbMin := sbMin_45) (ref := ref_45_0) (lo := 384) (n := 128)
    ref_45_0_valid short_45 (by decide +kernel)

private theorem chunk_45_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨45, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨45, by decide⟩) (sbMin := sbMin_45) (ref := ref_45_1) (lo := 512) (n := 128)
    ref_45_1_valid short_45 (by decide +kernel)

private theorem chunk_45_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨45, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨45, by decide⟩) (sbMin := sbMin_45) (ref := ref_45_1) (lo := 640) (n := 128)
    ref_45_1_valid short_45 (by decide +kernel)

private theorem chunk_45_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨45, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨45, by decide⟩) (sbMin := sbMin_45) (ref := ref_45_1) (lo := 768) (n := 128)
    ref_45_1_valid short_45 (by decide +kernel)

private theorem chunk_45_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨45, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨45, by decide⟩) (sbMin := sbMin_45) (ref := ref_45_1) (lo := 896) (n := 128)
    ref_45_1_valid short_45 (by decide +kernel)

theorem block_45 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨45, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_45_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_45_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_45_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_45_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_45_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_45_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_45_6 j (by omega) h6
  exact chunk_45_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

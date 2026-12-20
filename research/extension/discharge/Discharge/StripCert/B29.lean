import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_29 : ℕ := 21817670594700

private theorem short_29 : ∀ k : StripPrice.Bin, (sbMin_29 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨29, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨29, by decide⟩) (lnMLo := 234182463741829) (fullHi := 731708938329038) (sbMin := sbMin_29) (by decide +kernel)

private def ref_29_0 : RefSpec := { sh := 5, m0 := 235096309235712, d0 := 157582081654784, nNeg := 160, nPos := 288, expM0Up := 11196735356883272485, q0Lo := 100584102902556, q0Hi := 100584104914239, bLo := SN.mk true 210192224338068, bHi := SN.mk true 210192215226691, cLo := 2677132412322682, cHi := 2677132627900659 }
private theorem ref_29_0_valid : ref_29_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_29_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨29, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨29, by decide⟩) (sbMin := sbMin_29) (ref := ref_29_0) (lo := 0) (n := 128)
    ref_29_0_valid short_29 (by decide +kernel)

private theorem chunk_29_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨29, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨29, by decide⟩) (sbMin := sbMin_29) (ref := ref_29_0) (lo := 128) (n := 128)
    ref_29_0_valid short_29 (by decide +kernel)

private theorem chunk_29_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨29, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨29, by decide⟩) (sbMin := sbMin_29) (ref := ref_29_0) (lo := 256) (n := 128)
    ref_29_0_valid short_29 (by decide +kernel)

private theorem chunk_29_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨29, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨29, by decide⟩) (sbMin := sbMin_29) (ref := ref_29_0) (lo := 384) (n := 128)
    ref_29_0_valid short_29 (by decide +kernel)

private theorem chunk_29_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨29, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨29, by decide⟩) (sbMin := sbMin_29) (ref := ref_29_0) (lo := 512) (n := 128)
    ref_29_0_valid short_29 (by decide +kernel)

private theorem chunk_29_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨29, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨29, by decide⟩) (sbMin := sbMin_29) (ref := ref_29_0) (lo := 640) (n := 128)
    ref_29_0_valid short_29 (by decide +kernel)

private theorem chunk_29_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨29, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨29, by decide⟩) (sbMin := sbMin_29) (ref := ref_29_0) (lo := 768) (n := 128)
    ref_29_0_valid short_29 (by decide +kernel)

private theorem chunk_29_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨29, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨29, by decide⟩) (sbMin := sbMin_29) (ref := ref_29_0) (lo := 896) (n := 128)
    ref_29_0_valid short_29 (by decide +kernel)

theorem block_29 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨29, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_29_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_29_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_29_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_29_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_29_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_29_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_29_6 j (by omega) h6
  exact chunk_29_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

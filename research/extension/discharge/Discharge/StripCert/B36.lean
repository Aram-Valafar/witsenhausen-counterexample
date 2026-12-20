import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_36 : ℕ := 25785098612147

private theorem short_36 : ∀ k : StripPrice.Bin, (sbMin_36 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨36, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨36, by decide⟩) (lnMLo := 247034834246686) (fullHi := 739301196306163) (sbMin := sbMin_36) (by decide +kernel)

private def ref_36_0 : RefSpec := { sh := 5, m0 := 247496416690176, d0 := 160687074574336, nNeg := 160, nPos := 288, expM0Up := 22657405487365468843, q0Lo := 89721991651713, q0Hi := 89721993446154, bLo := SN.mk true 222056481406843, bHi := SN.mk true 222056471820896, cLo := 2970875821136630, cHi := 2970876060214081 }
private theorem ref_36_0_valid : ref_36_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_36_1 : RefSpec := { sh := 5, m0 := 248419834658816, d0 := 160915781582848, nNeg := 160, nPos := 288, expM0Up := 23878464507181486562, q0Lo := 88960554040351, q0Hi := 88960555819563, bLo := SN.mk true 222941134983277, bHi := SN.mk true 222941125361943, cLo := 2993416280451989, cHi := 2993416521332676 }
private theorem ref_36_1_valid : ref_36_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_36_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨36, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨36, by decide⟩) (sbMin := sbMin_36) (ref := ref_36_0) (lo := 0) (n := 128)
    ref_36_0_valid short_36 (by decide +kernel)

private theorem chunk_36_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨36, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨36, by decide⟩) (sbMin := sbMin_36) (ref := ref_36_0) (lo := 128) (n := 128)
    ref_36_0_valid short_36 (by decide +kernel)

private theorem chunk_36_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨36, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨36, by decide⟩) (sbMin := sbMin_36) (ref := ref_36_0) (lo := 256) (n := 128)
    ref_36_0_valid short_36 (by decide +kernel)

private theorem chunk_36_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨36, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨36, by decide⟩) (sbMin := sbMin_36) (ref := ref_36_0) (lo := 384) (n := 128)
    ref_36_0_valid short_36 (by decide +kernel)

private theorem chunk_36_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨36, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨36, by decide⟩) (sbMin := sbMin_36) (ref := ref_36_1) (lo := 512) (n := 128)
    ref_36_1_valid short_36 (by decide +kernel)

private theorem chunk_36_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨36, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨36, by decide⟩) (sbMin := sbMin_36) (ref := ref_36_1) (lo := 640) (n := 128)
    ref_36_1_valid short_36 (by decide +kernel)

private theorem chunk_36_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨36, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨36, by decide⟩) (sbMin := sbMin_36) (ref := ref_36_1) (lo := 768) (n := 128)
    ref_36_1_valid short_36 (by decide +kernel)

private theorem chunk_36_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨36, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨36, by decide⟩) (sbMin := sbMin_36) (ref := ref_36_1) (lo := 896) (n := 128)
    ref_36_1_valid short_36 (by decide +kernel)

theorem block_36 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨36, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_36_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_36_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_36_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_36_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_36_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_36_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_36_6 j (by omega) h6
  exact chunk_36_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

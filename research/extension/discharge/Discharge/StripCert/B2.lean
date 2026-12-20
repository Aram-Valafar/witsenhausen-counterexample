import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_2 : ℕ := 16275494230778

private theorem short_2 : ∀ k : StripPrice.Bin, (sbMin_2 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨2, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨2, by decide⟩) (lnMLo := 185852703411458) (fullHi := 702444500136634) (sbMin := sbMin_2) (by decide +kernel)

private def ref_2_0 : RefSpec := { sh := 5, m0 := 186729877209088, d0 := 145038898102272, nNeg := 160, nPos := 288, expM0Up := 716275001972470798, q0Lo := 152520132956803, q0Hi := 152520136007207, bLo := SN.mk true 164299401348506, bHi := SN.mk true 164299394072842, cLo := 1690610298355145, cHi := 1690610435011350 }
private theorem ref_2_0_valid : ref_2_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_2_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨2, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨2, by decide⟩) (sbMin := sbMin_2) (ref := ref_2_0) (lo := 0) (n := 128)
    ref_2_0_valid short_2 (by decide +kernel)

private theorem chunk_2_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨2, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨2, by decide⟩) (sbMin := sbMin_2) (ref := ref_2_0) (lo := 128) (n := 128)
    ref_2_0_valid short_2 (by decide +kernel)

private theorem chunk_2_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨2, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨2, by decide⟩) (sbMin := sbMin_2) (ref := ref_2_0) (lo := 256) (n := 128)
    ref_2_0_valid short_2 (by decide +kernel)

private theorem chunk_2_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨2, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨2, by decide⟩) (sbMin := sbMin_2) (ref := ref_2_0) (lo := 384) (n := 128)
    ref_2_0_valid short_2 (by decide +kernel)

private theorem chunk_2_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨2, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨2, by decide⟩) (sbMin := sbMin_2) (ref := ref_2_0) (lo := 512) (n := 128)
    ref_2_0_valid short_2 (by decide +kernel)

private theorem chunk_2_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨2, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨2, by decide⟩) (sbMin := sbMin_2) (ref := ref_2_0) (lo := 640) (n := 128)
    ref_2_0_valid short_2 (by decide +kernel)

private theorem chunk_2_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨2, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨2, by decide⟩) (sbMin := sbMin_2) (ref := ref_2_0) (lo := 768) (n := 128)
    ref_2_0_valid short_2 (by decide +kernel)

private theorem chunk_2_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨2, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨2, by decide⟩) (sbMin := sbMin_2) (ref := ref_2_0) (lo := 896) (n := 128)
    ref_2_0_valid short_2 (by decide +kernel)

theorem block_2 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨2, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_2_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_2_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_2_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_2_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_2_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_2_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_2_6 j (by omega) h6
  exact chunk_2_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_26 : ℕ := 20485286507119

private theorem short_26 : ∀ k : StripPrice.Bin, (sbMin_26 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨26, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨26, by decide⟩) (lnMLo := 228714968631163) (fullHi := 728455744931086) (sbMin := sbMin_26) (by decide +kernel)

private def ref_26_0 : RefSpec := { sh := 5, m0 := 229624789336064, d0 := 156209839603712, nNeg := 160, nPos := 288, expM0Up := 8203840122088130186, q0Lo := 105551377084230, q0Hi := 105551379195259, bLo := SN.mk true 204971925837433, bHi := SN.mk true 204971916934868, cLo := 2552922183970482, cHi := 2552922389611640 }
private theorem ref_26_0_valid : ref_26_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_26_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨26, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨26, by decide⟩) (sbMin := sbMin_26) (ref := ref_26_0) (lo := 0) (n := 128)
    ref_26_0_valid short_26 (by decide +kernel)

private theorem chunk_26_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨26, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨26, by decide⟩) (sbMin := sbMin_26) (ref := ref_26_0) (lo := 128) (n := 128)
    ref_26_0_valid short_26 (by decide +kernel)

private theorem chunk_26_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨26, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨26, by decide⟩) (sbMin := sbMin_26) (ref := ref_26_0) (lo := 256) (n := 128)
    ref_26_0_valid short_26 (by decide +kernel)

private theorem chunk_26_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨26, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨26, by decide⟩) (sbMin := sbMin_26) (ref := ref_26_0) (lo := 384) (n := 128)
    ref_26_0_valid short_26 (by decide +kernel)

private theorem chunk_26_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨26, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨26, by decide⟩) (sbMin := sbMin_26) (ref := ref_26_0) (lo := 512) (n := 128)
    ref_26_0_valid short_26 (by decide +kernel)

private theorem chunk_26_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨26, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨26, by decide⟩) (sbMin := sbMin_26) (ref := ref_26_0) (lo := 640) (n := 128)
    ref_26_0_valid short_26 (by decide +kernel)

private theorem chunk_26_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨26, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨26, by decide⟩) (sbMin := sbMin_26) (ref := ref_26_0) (lo := 768) (n := 128)
    ref_26_0_valid short_26 (by decide +kernel)

private theorem chunk_26_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨26, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨26, by decide⟩) (sbMin := sbMin_26) (ref := ref_26_0) (lo := 896) (n := 128)
    ref_26_0_valid short_26 (by decide +kernel)

theorem block_26 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨26, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_26_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_26_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_26_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_26_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_26_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_26_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_26_6 j (by omega) h6
  exact chunk_26_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

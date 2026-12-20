import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_1 : ℕ := 16308394893879

private theorem short_1 : ∀ k : StripPrice.Bin, (sbMin_1 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨1, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨1, by decide⟩) (lnMLo := 184100606657306) (fullHi := 701361272014366) (sbMin := sbMin_1) (by decide +kernel)

private def ref_1_0 : RefSpec := { sh := 5, m0 := 184976456810496, d0 := 144563767345152, nNeg := 160, nPos := 288, expM0Up := 648326069885860900, q0Lo := 154794180349111, q0Hi := 154794183444996, bLo := SN.mk true 162647245524371, bHi := SN.mk true 162647238314793, cLo := 1659530080411501, cHi := 1659530214581288 }
private theorem ref_1_0_valid : ref_1_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_1_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨1, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨1, by decide⟩) (sbMin := sbMin_1) (ref := ref_1_0) (lo := 0) (n := 128)
    ref_1_0_valid short_1 (by decide +kernel)

private theorem chunk_1_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨1, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨1, by decide⟩) (sbMin := sbMin_1) (ref := ref_1_0) (lo := 128) (n := 128)
    ref_1_0_valid short_1 (by decide +kernel)

private theorem chunk_1_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨1, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨1, by decide⟩) (sbMin := sbMin_1) (ref := ref_1_0) (lo := 256) (n := 128)
    ref_1_0_valid short_1 (by decide +kernel)

private theorem chunk_1_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨1, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨1, by decide⟩) (sbMin := sbMin_1) (ref := ref_1_0) (lo := 384) (n := 128)
    ref_1_0_valid short_1 (by decide +kernel)

private theorem chunk_1_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨1, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨1, by decide⟩) (sbMin := sbMin_1) (ref := ref_1_0) (lo := 512) (n := 128)
    ref_1_0_valid short_1 (by decide +kernel)

private theorem chunk_1_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨1, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨1, by decide⟩) (sbMin := sbMin_1) (ref := ref_1_0) (lo := 640) (n := 128)
    ref_1_0_valid short_1 (by decide +kernel)

private theorem chunk_1_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨1, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨1, by decide⟩) (sbMin := sbMin_1) (ref := ref_1_0) (lo := 768) (n := 128)
    ref_1_0_valid short_1 (by decide +kernel)

private theorem chunk_1_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨1, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨1, by decide⟩) (sbMin := sbMin_1) (ref := ref_1_0) (lo := 896) (n := 128)
    ref_1_0_valid short_1 (by decide +kernel)

theorem block_1 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨1, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_1_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_1_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_1_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_1_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_1_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_1_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_1_6 j (by omega) h6
  exact chunk_1_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_30 : ℕ := 22309029547093

private theorem short_30 : ∀ k : StripPrice.Bin, (sbMin_30 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨30, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨30, by decide⟩) (lnMLo := 236010383400850) (fullHi := 732793420992593) (sbMin := sbMin_30) (by decide +kernel)

private def ref_30_0 : RefSpec := { sh := 5, m0 := 236925428432896, d0 := 158048085606400, nNeg := 160, nPos := 288, expM0Up := 12423572031327519297, q0Lo := 98859584943048, q0Hi := 98859586920240, bLo := SN.mk true 211941605257848, bHi := SN.mk true 211941596076495, cLo := 2719443750680667, cHi := 2719443969643552 }
private theorem ref_30_0_valid : ref_30_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_30_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨30, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨30, by decide⟩) (sbMin := sbMin_30) (ref := ref_30_0) (lo := 0) (n := 128)
    ref_30_0_valid short_30 (by decide +kernel)

private theorem chunk_30_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨30, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨30, by decide⟩) (sbMin := sbMin_30) (ref := ref_30_0) (lo := 128) (n := 128)
    ref_30_0_valid short_30 (by decide +kernel)

private theorem chunk_30_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨30, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨30, by decide⟩) (sbMin := sbMin_30) (ref := ref_30_0) (lo := 256) (n := 128)
    ref_30_0_valid short_30 (by decide +kernel)

private theorem chunk_30_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨30, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨30, by decide⟩) (sbMin := sbMin_30) (ref := ref_30_0) (lo := 384) (n := 128)
    ref_30_0_valid short_30 (by decide +kernel)

private theorem chunk_30_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨30, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨30, by decide⟩) (sbMin := sbMin_30) (ref := ref_30_0) (lo := 512) (n := 128)
    ref_30_0_valid short_30 (by decide +kernel)

private theorem chunk_30_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨30, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨30, by decide⟩) (sbMin := sbMin_30) (ref := ref_30_0) (lo := 640) (n := 128)
    ref_30_0_valid short_30 (by decide +kernel)

private theorem chunk_30_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨30, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨30, by decide⟩) (sbMin := sbMin_30) (ref := ref_30_0) (lo := 768) (n := 128)
    ref_30_0_valid short_30 (by decide +kernel)

private theorem chunk_30_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨30, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨30, by decide⟩) (sbMin := sbMin_30) (ref := ref_30_0) (lo := 896) (n := 128)
    ref_30_0_valid short_30 (by decide +kernel)

theorem block_30 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨30, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_30_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_30_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_30_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_30_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_30_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_30_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_30_6 j (by omega) h6
  exact chunk_30_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

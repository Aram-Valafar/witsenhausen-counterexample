import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_40 : ℕ := 28640496936931

private theorem short_40 : ∀ k : StripPrice.Bin, (sbMin_40 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨40, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨40, by decide⟩) (lnMLo := 254438699039452) (fullHi := 743640538185141) (sbMin := sbMin_40) (by decide +kernel)

private def ref_40_0 : RefSpec := { sh := 5, m0 := 254903087792128, d0 := 162525320577024, nNeg := 160, nPos := 288, expM0Up := 34518908950470246771, q0Lo := 83657631386139, q0Hi := 83657633059293, bLo := SN.mk true 229160383492390, bHi := SN.mk true 229160373622286, cLo := 3154373921331453, cHi := 3154374175088752 }
private theorem ref_40_0_valid : ref_40_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_40_1 : RefSpec := { sh := 5, m0 := 255831874469888, d0 := 162754027585536, nNeg := 160, nPos := 288, expM0Up := 36390315065606790264, q0Lo := 82928762082414, q0Hi := 82928763740990, bLo := SN.mk true 230051793686308, bHi := SN.mk true 230051783780548, cLo := 3177802654726865, cHi := 3177802910358462 }
private theorem ref_40_1_valid : ref_40_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_40_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨40, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨40, by decide⟩) (sbMin := sbMin_40) (ref := ref_40_0) (lo := 0) (n := 128)
    ref_40_0_valid short_40 (by decide +kernel)

private theorem chunk_40_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨40, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨40, by decide⟩) (sbMin := sbMin_40) (ref := ref_40_0) (lo := 128) (n := 128)
    ref_40_0_valid short_40 (by decide +kernel)

private theorem chunk_40_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨40, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨40, by decide⟩) (sbMin := sbMin_40) (ref := ref_40_0) (lo := 256) (n := 128)
    ref_40_0_valid short_40 (by decide +kernel)

private theorem chunk_40_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨40, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨40, by decide⟩) (sbMin := sbMin_40) (ref := ref_40_0) (lo := 384) (n := 128)
    ref_40_0_valid short_40 (by decide +kernel)

private theorem chunk_40_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨40, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨40, by decide⟩) (sbMin := sbMin_40) (ref := ref_40_1) (lo := 512) (n := 128)
    ref_40_1_valid short_40 (by decide +kernel)

private theorem chunk_40_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨40, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨40, by decide⟩) (sbMin := sbMin_40) (ref := ref_40_1) (lo := 640) (n := 128)
    ref_40_1_valid short_40 (by decide +kernel)

private theorem chunk_40_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨40, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨40, by decide⟩) (sbMin := sbMin_40) (ref := ref_40_1) (lo := 768) (n := 128)
    ref_40_1_valid short_40 (by decide +kernel)

private theorem chunk_40_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨40, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨40, by decide⟩) (sbMin := sbMin_40) (ref := ref_40_1) (lo := 896) (n := 128)
    ref_40_1_valid short_40 (by decide +kernel)

theorem block_40 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨40, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_40_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_40_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_40_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_40_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_40_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_40_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_40_6 j (by omega) h6
  exact chunk_40_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

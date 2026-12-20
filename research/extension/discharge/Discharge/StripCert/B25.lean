import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_25 : ℕ := 20086929481231

private theorem short_25 : ∀ k : StripPrice.Bin, (sbMin_25 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨25, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨25, by decide⟩) (lnMLo := 226897891072760) (fullHi := 727371432656199) (sbMin := sbMin_25) (by decide +kernel)

private def ref_25_0 : RefSpec := { sh := 5, m0 := 227806139121664, d0 := 155743567216640, nNeg := 160, nPos := 288, expM0Up := 7398106257541992287, q0Lo := 107344202646942, q0Hi := 107344204793827, bLo := SN.mk true 203236030882452, bHi := SN.mk true 203236022049322, cLo := 2512302615617713, cHi := 2512302818009305 }
private theorem ref_25_0_valid : ref_25_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_25_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨25, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨25, by decide⟩) (sbMin := sbMin_25) (ref := ref_25_0) (lo := 0) (n := 128)
    ref_25_0_valid short_25 (by decide +kernel)

private theorem chunk_25_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨25, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨25, by decide⟩) (sbMin := sbMin_25) (ref := ref_25_0) (lo := 128) (n := 128)
    ref_25_0_valid short_25 (by decide +kernel)

private theorem chunk_25_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨25, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨25, by decide⟩) (sbMin := sbMin_25) (ref := ref_25_0) (lo := 256) (n := 128)
    ref_25_0_valid short_25 (by decide +kernel)

private theorem chunk_25_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨25, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨25, by decide⟩) (sbMin := sbMin_25) (ref := ref_25_0) (lo := 384) (n := 128)
    ref_25_0_valid short_25 (by decide +kernel)

private theorem chunk_25_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨25, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨25, by decide⟩) (sbMin := sbMin_25) (ref := ref_25_0) (lo := 512) (n := 128)
    ref_25_0_valid short_25 (by decide +kernel)

private theorem chunk_25_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨25, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨25, by decide⟩) (sbMin := sbMin_25) (ref := ref_25_0) (lo := 640) (n := 128)
    ref_25_0_valid short_25 (by decide +kernel)

private theorem chunk_25_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨25, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨25, by decide⟩) (sbMin := sbMin_25) (ref := ref_25_0) (lo := 768) (n := 128)
    ref_25_0_valid short_25 (by decide +kernel)

private theorem chunk_25_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨25, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨25, by decide⟩) (sbMin := sbMin_25) (ref := ref_25_0) (lo := 896) (n := 128)
    ref_25_0_valid short_25 (by decide +kernel)

theorem block_25 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨25, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_25_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_25_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_25_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_25_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_25_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_25_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_25_6 j (by omega) h6
  exact chunk_25_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

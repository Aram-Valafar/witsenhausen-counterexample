import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_6 : ℕ := 16289988749817

private theorem short_6 : ∀ k : StripPrice.Bin, (sbMin_6 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨6, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨6, by decide⟩) (lnMLo := 192888131181380) (fullHi := 706777884578236) (sbMin := sbMin_6) (by decide +kernel)

private def ref_6_0 : RefSpec := { sh := 5, m0 := 193770670784512, d0 := 146921167519744, nNeg := 160, nPos := 288, expM0Up := 1068794815951392311, q0Lo := 143845381526114, q0Hi := 143845384403023, bLo := SN.mk true 170939877976848, bHi := SN.mk true 170939870435564, cLo := 1818638352377076, cHi := 1818638499275526 }
private theorem ref_6_0_valid : ref_6_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_6_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨6, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨6, by decide⟩) (sbMin := sbMin_6) (ref := ref_6_0) (lo := 0) (n := 128)
    ref_6_0_valid short_6 (by decide +kernel)

private theorem chunk_6_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨6, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨6, by decide⟩) (sbMin := sbMin_6) (ref := ref_6_0) (lo := 128) (n := 128)
    ref_6_0_valid short_6 (by decide +kernel)

private theorem chunk_6_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨6, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨6, by decide⟩) (sbMin := sbMin_6) (ref := ref_6_0) (lo := 256) (n := 128)
    ref_6_0_valid short_6 (by decide +kernel)

private theorem chunk_6_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨6, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨6, by decide⟩) (sbMin := sbMin_6) (ref := ref_6_0) (lo := 384) (n := 128)
    ref_6_0_valid short_6 (by decide +kernel)

private theorem chunk_6_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨6, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨6, by decide⟩) (sbMin := sbMin_6) (ref := ref_6_0) (lo := 512) (n := 128)
    ref_6_0_valid short_6 (by decide +kernel)

private theorem chunk_6_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨6, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨6, by decide⟩) (sbMin := sbMin_6) (ref := ref_6_0) (lo := 640) (n := 128)
    ref_6_0_valid short_6 (by decide +kernel)

private theorem chunk_6_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨6, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨6, by decide⟩) (sbMin := sbMin_6) (ref := ref_6_0) (lo := 768) (n := 128)
    ref_6_0_valid short_6 (by decide +kernel)

private theorem chunk_6_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨6, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨6, by decide⟩) (sbMin := sbMin_6) (ref := ref_6_0) (lo := 896) (n := 128)
    ref_6_0_valid short_6 (by decide +kernel)

theorem block_6 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨6, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_6_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_6_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_6_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_6_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_6_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_6_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_6_6 j (by omega) h6
  exact chunk_6_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

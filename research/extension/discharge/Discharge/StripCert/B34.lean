import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_34 : ℕ := 24522715888094

private theorem short_34 : ∀ k : StripPrice.Bin, (sbMin_34 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨34, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨34, by decide⟩) (lnMLo := 243349172087609) (fullHi := 737131771518929) (sbMin := sbMin_34) (by decide +kernel)

private def ref_34_0 : RefSpec := { sh := 5, m0 := 244269822509056, d0 := 159886600044544, nNeg := 160, nPos := 288, expM0Up := 18860619182775549935, q0Lo := 92418134036024, q0Hi := 92418135884387, bLo := SN.mk true 218966949095896, bHi := SN.mk true 218966939633529, cLo := 2892850222097170, cHi := 2892850454932572 }
private theorem ref_34_0_valid : ref_34_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_34_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨34, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨34, by decide⟩) (sbMin := sbMin_34) (ref := ref_34_0) (lo := 0) (n := 128)
    ref_34_0_valid short_34 (by decide +kernel)

private theorem chunk_34_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨34, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨34, by decide⟩) (sbMin := sbMin_34) (ref := ref_34_0) (lo := 128) (n := 128)
    ref_34_0_valid short_34 (by decide +kernel)

private theorem chunk_34_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨34, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨34, by decide⟩) (sbMin := sbMin_34) (ref := ref_34_0) (lo := 256) (n := 128)
    ref_34_0_valid short_34 (by decide +kernel)

private theorem chunk_34_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨34, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨34, by decide⟩) (sbMin := sbMin_34) (ref := ref_34_0) (lo := 384) (n := 128)
    ref_34_0_valid short_34 (by decide +kernel)

private theorem chunk_34_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨34, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨34, by decide⟩) (sbMin := sbMin_34) (ref := ref_34_0) (lo := 512) (n := 128)
    ref_34_0_valid short_34 (by decide +kernel)

private theorem chunk_34_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨34, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨34, by decide⟩) (sbMin := sbMin_34) (ref := ref_34_0) (lo := 640) (n := 128)
    ref_34_0_valid short_34 (by decide +kernel)

private theorem chunk_34_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨34, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨34, by decide⟩) (sbMin := sbMin_34) (ref := ref_34_0) (lo := 768) (n := 128)
    ref_34_0_valid short_34 (by decide +kernel)

private theorem chunk_34_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨34, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨34, by decide⟩) (sbMin := sbMin_34) (ref := ref_34_0) (lo := 896) (n := 128)
    ref_34_0_valid short_34 (by decide +kernel)

theorem block_34 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨34, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_34_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_34_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_34_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_34_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_34_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_34_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_34_6 j (by omega) h6
  exact chunk_34_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

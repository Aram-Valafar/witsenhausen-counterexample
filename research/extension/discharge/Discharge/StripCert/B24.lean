import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_24 : ℕ := 19710745561373

private theorem short_24 : ∀ k : StripPrice.Bin, (sbMin_24 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨24, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨24, by decide⟩) (lnMLo := 225083523670714) (fullHi := 726287163411509) (sbMin := sbMin_24) (by decide +kernel)

private def ref_24_0 : RefSpec := { sh := 5, m0 := 225990441697280, d0 := 155286153199616, nNeg := 160, nPos := 288, expM0Up := 6672626810248882706, q0Lo := 109044768043047, q0Hi := 109044770223943, bLo := SN.mk true 201506375008352, bHi := SN.mk true 201506366244409, cLo := 2472166034119619, cHi := 2472166233300285 }
private theorem ref_24_0_valid : ref_24_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_24_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨24, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨24, by decide⟩) (sbMin := sbMin_24) (ref := ref_24_0) (lo := 0) (n := 128)
    ref_24_0_valid short_24 (by decide +kernel)

private theorem chunk_24_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨24, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨24, by decide⟩) (sbMin := sbMin_24) (ref := ref_24_0) (lo := 128) (n := 128)
    ref_24_0_valid short_24 (by decide +kernel)

private theorem chunk_24_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨24, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨24, by decide⟩) (sbMin := sbMin_24) (ref := ref_24_0) (lo := 256) (n := 128)
    ref_24_0_valid short_24 (by decide +kernel)

private theorem chunk_24_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨24, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨24, by decide⟩) (sbMin := sbMin_24) (ref := ref_24_0) (lo := 384) (n := 128)
    ref_24_0_valid short_24 (by decide +kernel)

private theorem chunk_24_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨24, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨24, by decide⟩) (sbMin := sbMin_24) (ref := ref_24_0) (lo := 512) (n := 128)
    ref_24_0_valid short_24 (by decide +kernel)

private theorem chunk_24_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨24, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨24, by decide⟩) (sbMin := sbMin_24) (ref := ref_24_0) (lo := 640) (n := 128)
    ref_24_0_valid short_24 (by decide +kernel)

private theorem chunk_24_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨24, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨24, by decide⟩) (sbMin := sbMin_24) (ref := ref_24_0) (lo := 768) (n := 128)
    ref_24_0_valid short_24 (by decide +kernel)

private theorem chunk_24_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨24, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨24, by decide⟩) (sbMin := sbMin_24) (ref := ref_24_0) (lo := 896) (n := 128)
    ref_24_0_valid short_24 (by decide +kernel)

theorem block_24 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨24, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_24_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_24_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_24_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_24_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_24_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_24_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_24_6 j (by omega) h6
  exact chunk_24_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

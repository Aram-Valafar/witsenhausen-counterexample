import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_13 : ℕ := 16921985918761

private theorem short_13 : ∀ k : StripPrice.Bin, (sbMin_13 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨13, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨13, by decide⟩) (lnMLo := 205304302977367) (fullHi := 714363093903886) (sbMin := sbMin_13) (by decide +kernel)

private def ref_13_0 : RefSpec := { sh := 5, m0 := 206196548042752, d0 := 150193395728384, nNeg := 160, nPos := 288, expM0Up := 2165954234272612408, q0Lo := 129499077295401, q0Hi := 129499079885384, bLo := SN.mk true 182694945770565, bHi := SN.mk true 182694937759079, cLo := 2057480932830058, cHi := 2057481098835914 }
private theorem ref_13_0_valid : ref_13_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_13_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨13, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨13, by decide⟩) (sbMin := sbMin_13) (ref := ref_13_0) (lo := 0) (n := 128)
    ref_13_0_valid short_13 (by decide +kernel)

private theorem chunk_13_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨13, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨13, by decide⟩) (sbMin := sbMin_13) (ref := ref_13_0) (lo := 128) (n := 128)
    ref_13_0_valid short_13 (by decide +kernel)

private theorem chunk_13_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨13, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨13, by decide⟩) (sbMin := sbMin_13) (ref := ref_13_0) (lo := 256) (n := 128)
    ref_13_0_valid short_13 (by decide +kernel)

private theorem chunk_13_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨13, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨13, by decide⟩) (sbMin := sbMin_13) (ref := ref_13_0) (lo := 384) (n := 128)
    ref_13_0_valid short_13 (by decide +kernel)

private theorem chunk_13_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨13, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨13, by decide⟩) (sbMin := sbMin_13) (ref := ref_13_0) (lo := 512) (n := 128)
    ref_13_0_valid short_13 (by decide +kernel)

private theorem chunk_13_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨13, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨13, by decide⟩) (sbMin := sbMin_13) (ref := ref_13_0) (lo := 640) (n := 128)
    ref_13_0_valid short_13 (by decide +kernel)

private theorem chunk_13_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨13, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨13, by decide⟩) (sbMin := sbMin_13) (ref := ref_13_0) (lo := 768) (n := 128)
    ref_13_0_valid short_13 (by decide +kernel)

private theorem chunk_13_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨13, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨13, by decide⟩) (sbMin := sbMin_13) (ref := ref_13_0) (lo := 896) (n := 128)
    ref_13_0_valid short_13 (by decide +kernel)

theorem block_13 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨13, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_13_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_13_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_13_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_13_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_13_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_13_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_13_6 j (by omega) h6
  exact chunk_13_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

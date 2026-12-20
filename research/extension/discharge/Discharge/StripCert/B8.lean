import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_8 : ℕ := 16388796823332

private theorem short_8 : ∀ k : StripPrice.Bin, (sbMin_8 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨8, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨8, by decide⟩) (lnMLo := 196422076050234) (fullHi := 708944857166404) (sbMin := sbMin_8) (by decide +kernel)

private def ref_8_0 : RefSpec := { sh := 5, m0 := 197307307917312, d0 := 147862302228480, nNeg := 160, nPos := 288, expM0Up := 1306780161160035609, q0Lo := 139585450020698, q0Hi := 139585452812408, bLo := SN.mk true 174282029055141, bHi := SN.mk true 174282021380172, cLo := 1884957505160987, cHi := 1884957657364969 }
private theorem ref_8_0_valid : ref_8_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_8_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨8, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨8, by decide⟩) (sbMin := sbMin_8) (ref := ref_8_0) (lo := 0) (n := 128)
    ref_8_0_valid short_8 (by decide +kernel)

private theorem chunk_8_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨8, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨8, by decide⟩) (sbMin := sbMin_8) (ref := ref_8_0) (lo := 128) (n := 128)
    ref_8_0_valid short_8 (by decide +kernel)

private theorem chunk_8_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨8, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨8, by decide⟩) (sbMin := sbMin_8) (ref := ref_8_0) (lo := 256) (n := 128)
    ref_8_0_valid short_8 (by decide +kernel)

private theorem chunk_8_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨8, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨8, by decide⟩) (sbMin := sbMin_8) (ref := ref_8_0) (lo := 384) (n := 128)
    ref_8_0_valid short_8 (by decide +kernel)

private theorem chunk_8_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨8, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨8, by decide⟩) (sbMin := sbMin_8) (ref := ref_8_0) (lo := 512) (n := 128)
    ref_8_0_valid short_8 (by decide +kernel)

private theorem chunk_8_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨8, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨8, by decide⟩) (sbMin := sbMin_8) (ref := ref_8_0) (lo := 640) (n := 128)
    ref_8_0_valid short_8 (by decide +kernel)

private theorem chunk_8_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨8, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨8, by decide⟩) (sbMin := sbMin_8) (ref := ref_8_0) (lo := 768) (n := 128)
    ref_8_0_valid short_8 (by decide +kernel)

private theorem chunk_8_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨8, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨8, by decide⟩) (sbMin := sbMin_8) (ref := ref_8_0) (lo := 896) (n := 128)
    ref_8_0_valid short_8 (by decide +kernel)

theorem block_8 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨8, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_8_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_8_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_8_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_8_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_8_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_8_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_8_6 j (by omega) h6
  exact chunk_8_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

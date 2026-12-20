import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_35 : ℕ := 25140545027028

private theorem short_35 : ∀ k : StripPrice.Bin, (sbMin_35 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨35, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨35, by decide⟩) (lnMLo := 245190647412320) (fullHi := 738216463261306) (sbMin := sbMin_35) (by decide +kernel)

private def ref_35_0 : RefSpec := { sh := 5, m0 := 245651728236544, d0 := 160229660557312, nNeg := 160, nPos := 288, expM0Up := 20401906517212377993, q0Lo := 91256922851630, q0Hi := 91256924676770, bLo := SN.mk true 220289837031120, bHi := SN.mk true 220289827515839, cLo := 2926127458687411, cHi := 2926127694184993 }
private theorem ref_35_0_valid : ref_35_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_35_1 : RefSpec := { sh := 5, m0 := 246573804027904, d0 := 160458367565824, nNeg := 160, nPos := 288, expM0Up := 21499771209257319306, q0Lo := 90487612074546, q0Hi := 90487613884299, bLo := SN.mk true 221172794394229, bHi := SN.mk true 221172784843629, cLo := 2948448308547169, cHi := 2948448545830418 }
private theorem ref_35_1_valid : ref_35_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_35_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨35, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨35, by decide⟩) (sbMin := sbMin_35) (ref := ref_35_0) (lo := 0) (n := 128)
    ref_35_0_valid short_35 (by decide +kernel)

private theorem chunk_35_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨35, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨35, by decide⟩) (sbMin := sbMin_35) (ref := ref_35_0) (lo := 128) (n := 128)
    ref_35_0_valid short_35 (by decide +kernel)

private theorem chunk_35_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨35, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨35, by decide⟩) (sbMin := sbMin_35) (ref := ref_35_0) (lo := 256) (n := 128)
    ref_35_0_valid short_35 (by decide +kernel)

private theorem chunk_35_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨35, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨35, by decide⟩) (sbMin := sbMin_35) (ref := ref_35_0) (lo := 384) (n := 128)
    ref_35_0_valid short_35 (by decide +kernel)

private theorem chunk_35_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨35, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨35, by decide⟩) (sbMin := sbMin_35) (ref := ref_35_1) (lo := 512) (n := 128)
    ref_35_1_valid short_35 (by decide +kernel)

private theorem chunk_35_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨35, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨35, by decide⟩) (sbMin := sbMin_35) (ref := ref_35_1) (lo := 640) (n := 128)
    ref_35_1_valid short_35 (by decide +kernel)

private theorem chunk_35_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨35, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨35, by decide⟩) (sbMin := sbMin_35) (ref := ref_35_1) (lo := 768) (n := 128)
    ref_35_1_valid short_35 (by decide +kernel)

private theorem chunk_35_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨35, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨35, by decide⟩) (sbMin := sbMin_35) (ref := ref_35_1) (lo := 896) (n := 128)
    ref_35_1_valid short_35 (by decide +kernel)

theorem block_35 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨35, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_35_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_35_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_35_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_35_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_35_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_35_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_35_6 j (by omega) h6
  exact chunk_35_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

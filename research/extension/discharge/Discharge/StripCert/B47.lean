import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_47 : ℕ := 34784192101345

private theorem short_47 : ∀ k : StripPrice.Bin, (sbMin_47 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨47, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨47, by decide⟩) (lnMLo := 267499882027944) (fullHi := 751235938433238) (sbMin := sbMin_47) (by decide +kernel)

private def ref_47_0 : RefSpec := { sh := 5, m0 := 267968915177472, d0 := 165753525370880, nNeg := 160, nPos := 288, expM0Up := 72545471485499864118, q0Lo := 73591845660950, q0Hi := 73591847132788, bLo := SN.mk true 241725746524406, bHi := SN.mk true 241725736151688, cLo := 3492910815720449, cHi := 3492911096560701 }
private theorem ref_47_0_valid : ref_47_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_47_1 : RefSpec := { sh := 5, m0 := 268907365531648, d0 := 165982232379392, nNeg := 160, nPos := 288, expM0Up := 76520469860799129342, q0Lo := 72922170914184, q0Hi := 72922172372628, bLo := SN.mk true 242629108807066, bHi := SN.mk true 242629098398213, cLo := 3517937577628965, cHi := 3517937860471357 }
private theorem ref_47_1_valid : ref_47_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_47_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨47, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨47, by decide⟩) (sbMin := sbMin_47) (ref := ref_47_0) (lo := 0) (n := 128)
    ref_47_0_valid short_47 (by decide +kernel)

private theorem chunk_47_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨47, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨47, by decide⟩) (sbMin := sbMin_47) (ref := ref_47_0) (lo := 128) (n := 128)
    ref_47_0_valid short_47 (by decide +kernel)

private theorem chunk_47_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨47, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨47, by decide⟩) (sbMin := sbMin_47) (ref := ref_47_0) (lo := 256) (n := 128)
    ref_47_0_valid short_47 (by decide +kernel)

private theorem chunk_47_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨47, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨47, by decide⟩) (sbMin := sbMin_47) (ref := ref_47_0) (lo := 384) (n := 128)
    ref_47_0_valid short_47 (by decide +kernel)

private theorem chunk_47_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨47, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨47, by decide⟩) (sbMin := sbMin_47) (ref := ref_47_1) (lo := 512) (n := 128)
    ref_47_1_valid short_47 (by decide +kernel)

private theorem chunk_47_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨47, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨47, by decide⟩) (sbMin := sbMin_47) (ref := ref_47_1) (lo := 640) (n := 128)
    ref_47_1_valid short_47 (by decide +kernel)

private theorem chunk_47_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨47, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨47, by decide⟩) (sbMin := sbMin_47) (ref := ref_47_1) (lo := 768) (n := 128)
    ref_47_1_valid short_47 (by decide +kernel)

private theorem chunk_47_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨47, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨47, by decide⟩) (sbMin := sbMin_47) (ref := ref_47_1) (lo := 896) (n := 128)
    ref_47_1_valid short_47 (by decide +kernel)

theorem block_47 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨47, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_47_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_47_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_47_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_47_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_47_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_47_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_47_6 j (by omega) h6
  exact chunk_47_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_44 : ℕ := 31963987260118

private theorem short_44 : ∀ k : StripPrice.Bin, (sbMin_44 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨44, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨44, by decide⟩) (lnMLo := 261885957236030) (fullHi := 747980527641610) (sbMin := sbMin_44) (by decide +kernel)

private def ref_44_0 : RefSpec := { sh := 5, m0 := 262352977002496, d0 := 164363835015168, nNeg := 160, nPos := 288, expM0Up := 52719448670288819042, q0Lo := 77858745867338, q0Hi := 77858747424514, bLo := SN.mk true 236318504619597, bHi := SN.mk true 236318494463169, cLo := 3345042405838052, cHi := 3345042674848830 }
private theorem ref_44_0_valid : ref_44_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_44_1 : RefSpec := { sh := 5, m0 := 263287400824832, d0 := 164601400393728, nNeg := 160, nPos := 288, expM0Up := 55595389601668142639, q0Lo := 77081605588198, q0Hi := 77081607129831, bLo := SN.mk true 237219482050800, bHi := SN.mk true 237219471858333, cLo := 3369449746664156, cHi := 3369450017627522 }
private theorem ref_44_1_valid : ref_44_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_44_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨44, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨44, by decide⟩) (sbMin := sbMin_44) (ref := ref_44_0) (lo := 0) (n := 128)
    ref_44_0_valid short_44 (by decide +kernel)

private theorem chunk_44_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨44, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨44, by decide⟩) (sbMin := sbMin_44) (ref := ref_44_0) (lo := 128) (n := 128)
    ref_44_0_valid short_44 (by decide +kernel)

private theorem chunk_44_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨44, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨44, by decide⟩) (sbMin := sbMin_44) (ref := ref_44_0) (lo := 256) (n := 128)
    ref_44_0_valid short_44 (by decide +kernel)

private theorem chunk_44_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨44, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨44, by decide⟩) (sbMin := sbMin_44) (ref := ref_44_0) (lo := 384) (n := 128)
    ref_44_0_valid short_44 (by decide +kernel)

private theorem chunk_44_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨44, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨44, by decide⟩) (sbMin := sbMin_44) (ref := ref_44_1) (lo := 512) (n := 128)
    ref_44_1_valid short_44 (by decide +kernel)

private theorem chunk_44_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨44, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨44, by decide⟩) (sbMin := sbMin_44) (ref := ref_44_1) (lo := 640) (n := 128)
    ref_44_1_valid short_44 (by decide +kernel)

private theorem chunk_44_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨44, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨44, by decide⟩) (sbMin := sbMin_44) (ref := ref_44_1) (lo := 768) (n := 128)
    ref_44_1_valid short_44 (by decide +kernel)

private theorem chunk_44_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨44, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨44, by decide⟩) (sbMin := sbMin_44) (ref := ref_44_1) (lo := 896) (n := 128)
    ref_44_1_valid short_44 (by decide +kernel)

theorem block_44 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨44, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_44_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_44_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_44_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_44_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_44_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_44_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_44_6 j (by omega) h6
  exact chunk_44_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

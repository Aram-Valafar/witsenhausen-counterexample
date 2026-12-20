import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_48 : ℕ := 35789570348677

private theorem short_48 : ∀ k : StripPrice.Bin, (sbMin_48 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨48, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨48, by decide⟩) (lnMLo := 269376615837895) (fullHi := 752321154247672) (sbMin := sbMin_48) (by decide +kernel)

private def ref_48_0 : RefSpec := { sh := 5, m0 := 269846352756736, d0 := 166210939387904, nNeg := 160, nPos := 288, expM0Up := 80715734297884163454, q0Lo := 72256389278149, q0Hi := 72256390723278, bLo := SN.mk true 243533182591495, bHi := SN.mk true 243533172146479, cLo := 3543076424909475, cHi := 3543076709762975 }
private theorem ref_48_0_valid : ref_48_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_48_1 : RefSpec := { sh := 5, m0 := 270786145288192, d0 := 166439646396416, nNeg := 160, nPos := 288, expM0Up := 85144903282695668954, q0Lo := 71594884278009, q0Hi := 71594885709908, bLo := SN.mk true 244438206234885, bHi := SN.mk true 244438195753669, cLo := 3568334260645798, cHi := 3568334547519926 }
private theorem ref_48_1_valid : ref_48_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_48_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨48, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨48, by decide⟩) (sbMin := sbMin_48) (ref := ref_48_0) (lo := 0) (n := 128)
    ref_48_0_valid short_48 (by decide +kernel)

private theorem chunk_48_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨48, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨48, by decide⟩) (sbMin := sbMin_48) (ref := ref_48_0) (lo := 128) (n := 128)
    ref_48_0_valid short_48 (by decide +kernel)

private theorem chunk_48_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨48, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨48, by decide⟩) (sbMin := sbMin_48) (ref := ref_48_0) (lo := 256) (n := 128)
    ref_48_0_valid short_48 (by decide +kernel)

private theorem chunk_48_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨48, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨48, by decide⟩) (sbMin := sbMin_48) (ref := ref_48_0) (lo := 384) (n := 128)
    ref_48_0_valid short_48 (by decide +kernel)

private theorem chunk_48_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨48, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨48, by decide⟩) (sbMin := sbMin_48) (ref := ref_48_1) (lo := 512) (n := 128)
    ref_48_1_valid short_48 (by decide +kernel)

private theorem chunk_48_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨48, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨48, by decide⟩) (sbMin := sbMin_48) (ref := ref_48_1) (lo := 640) (n := 128)
    ref_48_1_valid short_48 (by decide +kernel)

private theorem chunk_48_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨48, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨48, by decide⟩) (sbMin := sbMin_48) (ref := ref_48_1) (lo := 768) (n := 128)
    ref_48_1_valid short_48 (by decide +kernel)

private theorem chunk_48_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨48, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨48, by decide⟩) (sbMin := sbMin_48) (ref := ref_48_1) (lo := 896) (n := 128)
    ref_48_1_valid short_48 (by decide +kernel)

theorem block_48 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨48, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_48_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_48_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_48_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_48_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_48_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_48_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_48_6 j (by omega) h6
  exact chunk_48_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

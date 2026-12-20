import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_19c : ℕ := 18148080455403

private theorem short_19c : ∀ k : StripPrice.Bin, (sbMin_19c : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨19, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨19, by decide⟩) (lnMLo := 216052333305753) (fullHi := 720866469037096) (sbMin := sbMin_19c) (by decide +kernel)

private def ref_19_4 : RefSpec := { sh := 5, m0 := 217065231220736, d0 := 153007941484544, nNeg := 160, nPos := 288, expM0Up := 4017557494736194739, q0Lo := 117904201938124, q0Hi := 117904204296210, bLo := SN.mk true 193011977832748, bHi := SN.mk true 193011969408581, cLo := 2279962776399238, cHi := 2279962960203642 }
private theorem ref_19_4_valid : ref_19_4.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_19_5 : RefSpec := { sh := 5, m0 := 217290180132864, d0 := 153060823269376, nNeg := 160, nPos := 288, expM0Up := 4069259308659206629, q0Lo := 117738505863132, q0Hi := 117738508217903, bLo := SN.mk true 193224444389397, bHi := SN.mk true 193224435956731, cLo := 2284671606007112, cHi := 2284671790188223 }
private theorem ref_19_5_valid : ref_19_5.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_19_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨19, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨19, by decide⟩) (sbMin := sbMin_19c) (ref := ref_19_4) (lo := 512) (n := 128)
    ref_19_4_valid short_19c (by decide +kernel)

private theorem chunk_19_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨19, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨19, by decide⟩) (sbMin := sbMin_19c) (ref := ref_19_5) (lo := 640) (n := 128)
    ref_19_5_valid short_19c (by decide +kernel)

theorem block_19c (j : Fin 1024) (hlo : 512 ≤ j.val) (hhi : j.val < 768) :
    ∃ v p k, StripPrice.Cell (⟨19, by decide⟩, j) v p k := by
  by_cases h : j.val < 640
  · exact chunk_19_4 j hlo h
  · exact chunk_19_5 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

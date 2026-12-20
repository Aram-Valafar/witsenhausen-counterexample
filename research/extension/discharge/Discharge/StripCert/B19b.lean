import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_19b : ℕ := 18148080455403

private theorem short_19b : ∀ k : StripPrice.Bin, (sbMin_19b : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨19, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨19, by decide⟩) (lnMLo := 216052333305753) (fullHi := 720866469037096) (sbMin := sbMin_19b) (by decide +kernel)

private def ref_19_2 : RefSpec := { sh := 5, m0 := 216615064961024, d0 := 152893587980288, nNeg := 160, nPos := 288, expM0Up := 3916056452332329187, q0Lo := 118348944144718, q0Hi := 118348946511698, bLo := SN.mk true 192584433470397, bHi := SN.mk true 192584425063331, cLo := 2270503988555873, cHi := 2270504171603574 }
private theorem ref_19_2_valid : ref_19_2.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_19_3 : RefSpec := { sh := 5, m0 := 216840013873152, d0 := 152946469765120, nNeg := 160, nPos := 288, expM0Up := 3966452052554821780, q0Lo := 118183224656002, q0Hi := 118183227019668, bLo := SN.mk true 192796864944973, bHi := SN.mk true 192796856529410, cLo := 2275201778121192, cHi := 2275201961544716 }
private theorem ref_19_3_valid : ref_19_3.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_19_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨19, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨19, by decide⟩) (sbMin := sbMin_19b) (ref := ref_19_2) (lo := 256) (n := 128)
    ref_19_2_valid short_19b (by decide +kernel)

private theorem chunk_19_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨19, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨19, by decide⟩) (sbMin := sbMin_19b) (ref := ref_19_3) (lo := 384) (n := 128)
    ref_19_3_valid short_19b (by decide +kernel)

theorem block_19b (j : Fin 1024) (hlo : 256 ≤ j.val) (hhi : j.val < 512) :
    ∃ v p k, StripPrice.Cell (⟨19, by decide⟩, j) v p k := by
  by_cases h : j.val < 384
  · exact chunk_19_2 j hlo h
  · exact chunk_19_3 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

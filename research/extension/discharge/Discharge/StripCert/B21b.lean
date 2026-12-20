import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_21b : ℕ := 18711099280271

private theorem short_21b : ∀ k : StripPrice.Bin, (sbMin_21b : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨21, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨21, by decide⟩) (lnMLo := 219656680803868) (fullHi := 723034615697969) (sbMin := sbMin_21b) (by decide +kernel)

private def ref_21_2 : RefSpec := { sh := 5, m0 := 220220958441472, d0 := 153817274384384, nNeg := 160, nPos := 288, expM0Up := 4806919554942983247, q0Lo := 114698591623539, q0Hi := 114698593917512, bLo := SN.mk true 196013308037435, bHi := SN.mk true 196013299493215, cLo := 2346942626122949, cHi := 2346942815285742 }
private theorem ref_21_2_valid : ref_21_2.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_21_3 : RefSpec := { sh := 5, m0 := 220446712659968, d0 := 153870156169216, nNeg := 160, nPos := 288, expM0Up := 4869002523007900657, q0Lo := 114535155836916, q0Hi := 114535158127620, bLo := SN.mk true 196226726804555, bHi := SN.mk true 196226718251797, cLo := 2351744969679825, cHi := 2351745159226806 }
private theorem ref_21_3_valid : ref_21_3.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_21_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨21, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨21, by decide⟩) (sbMin := sbMin_21b) (ref := ref_21_2) (lo := 256) (n := 128)
    ref_21_2_valid short_21b (by decide +kernel)

private theorem chunk_21_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨21, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨21, by decide⟩) (sbMin := sbMin_21b) (ref := ref_21_3) (lo := 384) (n := 128)
    ref_21_3_valid short_21b (by decide +kernel)

theorem block_21b (j : Fin 1024) (hlo : 256 ≤ j.val) (hhi : j.val < 512) :
    ∃ v p k, StripPrice.Cell (⟨21, by decide⟩, j) v p k := by
  by_cases h : j.val < 384
  · exact chunk_21_2 j hlo h
  · exact chunk_21_3 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_21c : ℕ := 18711099280271

private theorem short_21c : ∀ k : StripPrice.Bin, (sbMin_21c : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨21, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨21, by decide⟩) (lnMLo := 219656680803868) (fullHi := 723034615697969) (sbMin := sbMin_21c) (by decide +kernel)

private def ref_21_4 : RefSpec := { sh := 5, m0 := 220672466878464, d0 := 153931627888640, nNeg := 160, nPos := 288, expM0Up := 4931887313414273674, q0Lo := 114260741226102, q0Hi := 114260743511318, bLo := SN.mk true 196442601974871, bHi := SN.mk true 196442593413479, cLo := 2356606436279733, cHi := 2356606626215630 }
private theorem ref_21_4_valid : ref_21_4.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_21_5 : RefSpec := { sh := 5, m0 := 220898221096960, d0 := 153984509673472, nNeg := 160, nPos := 288, expM0Up := 4995584282382967546, q0Lo := 114097351158678, q0Hi := 114097353440626, bLo := SN.mk true 196656055333914, bHi := SN.mk true 196656046763983, cLo := 2361419912732920, cHi := 2361420103053896 }
private theorem ref_21_5_valid : ref_21_5.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_21_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨21, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨21, by decide⟩) (sbMin := sbMin_21c) (ref := ref_21_4) (lo := 512) (n := 128)
    ref_21_4_valid short_21c (by decide +kernel)

private theorem chunk_21_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨21, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨21, by decide⟩) (sbMin := sbMin_21c) (ref := ref_21_5) (lo := 640) (n := 128)
    ref_21_5_valid short_21c (by decide +kernel)

theorem block_21c (j : Fin 1024) (hlo : 512 ≤ j.val) (hhi : j.val < 768) :
    ∃ v p k, StripPrice.Cell (⟨21, by decide⟩, j) v p k := by
  by_cases h : j.val < 640
  · exact chunk_21_4 j hlo h
  · exact chunk_21_5 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

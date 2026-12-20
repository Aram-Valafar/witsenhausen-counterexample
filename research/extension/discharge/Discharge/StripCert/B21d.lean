import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_21d : ℕ := 18711099280271

private theorem short_21d : ∀ k : StripPrice.Bin, (sbMin_21d : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨21, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨21, by decide⟩) (lnMLo := 219656680803868) (fullHi := 723034615697969) (sbMin := sbMin_21d) (by decide +kernel)

private def ref_21_6 : RefSpec := { sh := 5, m0 := 221124243750912, d0 := 154045981392896, nNeg := 160, nPos := 288, expM0Up := 5060181129117870467, q0Lo := 113823954371114, q0Hi := 113823956647595, bLo := SN.mk true 196872202411915, bHi := SN.mk true 196872193833339, cLo := 2366297992088698, cHi := 2366298182799921 }
private theorem ref_21_6_valid : ref_21_6.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_21_7 : RefSpec := { sh := 5, m0 := 221349997969408, d0 := 154107453112320, nNeg := 160, nPos := 288, expM0Up := 5125535055262634738, q0Lo := 113550257664224, q0Hi := 113550259935230, bLo := SN.mk true 197088131716761, bHi := SN.mk true 197088123129548, cLo := 2371176407620809, cHi := 2371176598722305 }
private theorem ref_21_7_valid : ref_21_7.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_21_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨21, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨21, by decide⟩) (sbMin := sbMin_21d) (ref := ref_21_6) (lo := 768) (n := 128)
    ref_21_6_valid short_21d (by decide +kernel)

private theorem chunk_21_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨21, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨21, by decide⟩) (sbMin := sbMin_21d) (ref := ref_21_7) (lo := 896) (n := 128)
    ref_21_7_valid short_21d (by decide +kernel)

theorem block_21d (j : Fin 1024) (hlo : 768 ≤ j.val) (hhi : j.val < 1024) :
    ∃ v p k, StripPrice.Cell (⟨21, by decide⟩, j) v p k := by
  by_cases h : j.val < 896
  · exact chunk_21_6 j hlo h
  · exact chunk_21_7 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

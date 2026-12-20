import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_18b : ℕ := 17896429063025

private theorem short_18b : ∀ k : StripPrice.Bin, (sbMin_18b : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨18, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨18, by decide⟩) (lnMLo := 214254223332939) (fullHi := 719782461776574) (sbMin := sbMin_18b) (by decide +kernel)

private def ref_18_2 : RefSpec := { sh := 5, m0 := 214816010534912, d0 := 152427584028672, nNeg := 160, nPos := 288, expM0Up := 3535379808717636066, q0Lo := 120251358893884, q0Hi := 120251361298912, bLo := SN.mk true 190873967189680, bHi := SN.mk true 190873958851034, cLo := 2232870224846031, cHi := 2232870404883031 }
private theorem ref_18_2_valid : ref_18_2.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_18_3 : RefSpec := { sh := 5, m0 := 215040691011584, d0 := 152489055748096, nNeg := 160, nPos := 288, expM0Up := 3580821854767297252, q0Lo := 119969254901932, q0Hi := 119969257301318, bLo := SN.mk true 191088443418792, bHi := SN.mk true 191088435071566, cLo := 2237570559098652, cHi := 2237570739511679 }
private theorem ref_18_3_valid : ref_18_3.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_18_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨18, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨18, by decide⟩) (sbMin := sbMin_18b) (ref := ref_18_2) (lo := 256) (n := 128)
    ref_18_2_valid short_18b (by decide +kernel)

private theorem chunk_18_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨18, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨18, by decide⟩) (sbMin := sbMin_18b) (ref := ref_18_3) (lo := 384) (n := 128)
    ref_18_3_valid short_18b (by decide +kernel)

theorem block_18b (j : Fin 1024) (hlo : 256 ≤ j.val) (hhi : j.val < 512) :
    ∃ v p k, StripPrice.Cell (⟨18, by decide⟩, j) v p k := by
  by_cases h : j.val < 384
  · exact chunk_18_2 j hlo h
  · exact chunk_18_3 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

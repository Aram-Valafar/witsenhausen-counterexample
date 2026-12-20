import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_18d : ℕ := 17896429063025

private theorem short_18d : ∀ k : StripPrice.Bin, (sbMin_18d : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨18, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨18, by decide⟩) (lnMLo := 214254223332939) (fullHi := 719782461776574) (sbMin := sbMin_18d) (by decide +kernel)

private def ref_18_6 : RefSpec := { sh := 5, m0 := 215715269312512, d0 := 152656291037184, nNeg := 160, nPos := 288, expM0Up := 3720796207052345120, q0Lo := 119355859661965, q0Hi := 119355862049083, bLo := SN.mk true 191727607097943, bHi := SN.mk true 191727598725150, cLo := 2251611382396392, cHi := 2251611563932685 }
private theorem ref_18_6_valid : ref_18_6.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_18_7 : RefSpec := { sh := 5, m0 := 215939949789184, d0 := 152717762756608, nNeg := 160, nPos := 288, expM0Up := 3768621504341751837, q0Lo := 119074496466713, q0Hi := 119074498848203, bLo := SN.mk true 191942156875551, bHi := SN.mk true 191942148494176, cLo := 2256333999877099, cHi := 2256334181791201 }
private theorem ref_18_7_valid : ref_18_7.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_18_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨18, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨18, by decide⟩) (sbMin := sbMin_18d) (ref := ref_18_6) (lo := 768) (n := 128)
    ref_18_6_valid short_18d (by decide +kernel)

private theorem chunk_18_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨18, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨18, by decide⟩) (sbMin := sbMin_18d) (ref := ref_18_7) (lo := 896) (n := 128)
    ref_18_7_valid short_18d (by decide +kernel)

theorem block_18d (j : Fin 1024) (hlo : 768 ≤ j.val) (hhi : j.val < 1024) :
    ∃ v p k, StripPrice.Cell (⟨18, by decide⟩, j) v p k := by
  by_cases h : j.val < 896
  · exact chunk_18_6 j hlo h
  · exact chunk_18_7 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

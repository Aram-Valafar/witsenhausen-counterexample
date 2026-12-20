import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_18c : ℕ := 17896429063025

private theorem short_18c : ∀ k : StripPrice.Bin, (sbMin_18c : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨18, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨18, by decide⟩) (lnMLo := 214254223332939) (fullHi := 719782461776574) (sbMin := sbMin_18c) (by decide +kernel)

private def ref_18_4 : RefSpec := { sh := 5, m0 := 215265371488256, d0 := 152541937532928, nNeg := 160, nPos := 288, expM0Up := 3626847990571034830, q0Lo := 119802770814139, q0Hi := 119802773210196, bLo := SN.mk true 191300515501829, bHi := SN.mk true 191300507146121, cLo := 2242224543940663, cHi := 2242224724726009 }
private theorem ref_18_4_valid : ref_18_4.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_18_5 : RefSpec := { sh := 5, m0 := 215490320400384, d0 := 152603409252352, nNeg := 160, nPos := 288, expM0Up := 3673521776577222124, q0Lo := 119521684510636, q0Hi := 119521686901071, bLo := SN.mk true 191515264111099, bHi := SN.mk true 191515255746801, cLo := 2246941199624064, cHi := 2246941380786743 }
private theorem ref_18_5_valid : ref_18_5.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_18_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨18, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨18, by decide⟩) (sbMin := sbMin_18c) (ref := ref_18_4) (lo := 512) (n := 128)
    ref_18_4_valid short_18c (by decide +kernel)

private theorem chunk_18_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨18, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨18, by decide⟩) (sbMin := sbMin_18c) (ref := ref_18_5) (lo := 640) (n := 128)
    ref_18_5_valid short_18c (by decide +kernel)

theorem block_18c (j : Fin 1024) (hlo : 512 ≤ j.val) (hhi : j.val < 768) :
    ∃ v p k, StripPrice.Cell (⟨18, by decide⟩, j) v p k := by
  by_cases h : j.val < 640
  · exact chunk_18_4 j hlo h
  · exact chunk_18_5 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

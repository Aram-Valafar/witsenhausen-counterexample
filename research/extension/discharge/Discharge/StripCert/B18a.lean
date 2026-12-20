import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_18a : ℕ := 17896429063025

private theorem short_18a : ∀ k : StripPrice.Bin, (sbMin_18a : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨18, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨18, by decide⟩) (lnMLo := 214254223332939) (fullHi := 719782461776574) (sbMin := sbMin_18a) (by decide +kernel)

private def ref_18_0 : RefSpec := { sh := 5, m0 := 214366649581568, d0 := 152313230524416, nNeg := 160, nPos := 288, expM0Up := 3446218431805223169, q0Lo := 120700320609377, q0Hi := 120700323023385, bLo := SN.mk true 190447491151706, bHi := SN.mk true 190447482830118, cLo := 2223538031277915, cHi := 2223538210568341 }
private theorem ref_18_0_valid : ref_18_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_18_1 : RefSpec := { sh := 5, m0 := 214591330058240, d0 := 152374702243840, nNeg := 160, nPos := 288, expM0Up := 3490514440923972110, q0Lo := 120417851671584, q0Hi := 120417854079942, bLo := SN.mk true 190661930487220, bHi := SN.mk true 190661922157055, cLo := 2228227235013859, cHi := 2228227414679420 }
private theorem ref_18_1_valid : ref_18_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_18_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨18, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨18, by decide⟩) (sbMin := sbMin_18a) (ref := ref_18_0) (lo := 0) (n := 128)
    ref_18_0_valid short_18a (by decide +kernel)

private theorem chunk_18_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨18, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨18, by decide⟩) (sbMin := sbMin_18a) (ref := ref_18_1) (lo := 128) (n := 128)
    ref_18_1_valid short_18a (by decide +kernel)

theorem block_18a (j : Fin 1024) (hlo : 0 ≤ j.val) (hhi : j.val < 256) :
    ∃ v p k, StripPrice.Cell (⟨18, by decide⟩, j) v p k := by
  by_cases h : j.val < 128
  · exact chunk_18_0 j hlo h
  · exact chunk_18_1 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

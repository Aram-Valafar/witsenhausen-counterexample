import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_19a : ℕ := 18148080455403

private theorem short_19a : ∀ k : StripPrice.Bin, (sbMin_19a : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨19, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨19, by decide⟩) (lnMLo := 216052333305753) (fullHi := 720866469037096) (sbMin := sbMin_19a) (by decide +kernel)

private def ref_19_0 : RefSpec := { sh := 5, m0 := 216164898701312, d0 := 152779234476032, nNeg := 160, nPos := 288, expM0Up := 3817119769169213384, q0Lo := 118794081188962, q0Hi := 118794083564845, bLo := SN.mk true 192156960868944, bHi := SN.mk true 192156952478977, cLo := 2261067425540566, cHi := 2261067607833342 }
private theorem ref_19_0_valid : ref_19_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_19_1 : RefSpec := { sh := 5, m0 := 216389847613440, d0 := 152832116260864, nNeg := 160, nPos := 288, expM0Up := 3866242156556482859, q0Lo := 118628342747600, q0Hi := 118628345120168, bLo := SN.mk true 192369357179745, bHi := SN.mk true 192369348781282, cLo := 2265754178359426, cHi := 2265754361027143 }
private theorem ref_19_1_valid : ref_19_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_19_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨19, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨19, by decide⟩) (sbMin := sbMin_19a) (ref := ref_19_0) (lo := 0) (n := 128)
    ref_19_0_valid short_19a (by decide +kernel)

private theorem chunk_19_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨19, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨19, by decide⟩) (sbMin := sbMin_19a) (ref := ref_19_1) (lo := 128) (n := 128)
    ref_19_1_valid short_19a (by decide +kernel)

theorem block_19a (j : Fin 1024) (hlo : 0 ≤ j.val) (hhi : j.val < 256) :
    ∃ v p k, StripPrice.Cell (⟨19, by decide⟩, j) v p k := by
  by_cases h : j.val < 128
  · exact chunk_19_0 j hlo h
  · exact chunk_19_1 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

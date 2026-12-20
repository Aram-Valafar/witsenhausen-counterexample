import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_20b : ℕ := 18419510044212

private theorem short_20b : ∀ k : StripPrice.Bin, (sbMin_20b : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨20, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨20, by decide⟩) (lnMLo := 217853152399027) (fullHi := 721950520390601) (sbMin := sbMin_20b) (by decide +kernel)

private def ref_20_2 : RefSpec := { sh := 5, m0 := 218416535306240, d0 := 153351001997312, nNeg := 160, nPos := 288, expM0Up := 4338318686462523056, q0Lo := 116574326993246, q0Hi := 116574329324733, bLo := SN.mk true 194295747114733, bHi := SN.mk true 194295738639215, cLo := 2308488354782652, cHi := 2308488540869104 }
private theorem ref_20_2_valid : ref_20_2.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_20_3 : RefSpec := { sh := 5, m0 := 218642021089280, d0 := 153412742152192, nNeg := 160, nPos := 288, expM0Up := 4394282466179903729, q0Lo := 116293877009127, q0Hi := 116293879335006, bLo := SN.mk true 194511299540545, bHi := SN.mk true 194511291056405, cLo := 2313295519581069, cHi := 2313295706052093 }
private theorem ref_20_3_valid : ref_20_3.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_20_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨20, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨20, by decide⟩) (sbMin := sbMin_20b) (ref := ref_20_2) (lo := 256) (n := 128)
    ref_20_2_valid short_20b (by decide +kernel)

private theorem chunk_20_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨20, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨20, by decide⟩) (sbMin := sbMin_20b) (ref := ref_20_3) (lo := 384) (n := 128)
    ref_20_3_valid short_20b (by decide +kernel)

theorem block_20b (j : Fin 1024) (hlo : 256 ≤ j.val) (hhi : j.val < 512) :
    ∃ v p k, StripPrice.Cell (⟨20, by decide⟩, j) v p k := by
  by_cases h : j.val < 384
  · exact chunk_20_2 j hlo h
  · exact chunk_20_3 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

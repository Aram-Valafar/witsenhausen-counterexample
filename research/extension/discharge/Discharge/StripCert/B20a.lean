import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_20a : ℕ := 18419510044212

private theorem short_20a : ∀ k : StripPrice.Bin, (sbMin_20a : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨20, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨20, by decide⟩) (lnMLo := 217853152399027) (fullHi := 721950520390601) (sbMin := sbMin_20a) (by decide +kernel)

private def ref_20_0 : RefSpec := { sh := 5, m0 := 217966100611072, d0 := 153236648493056, nNeg := 160, nPos := 288, expM0Up := 4228649292232251695, q0Lo := 117017205001646, q0Hi := 117017207341991, bLo := SN.mk true 193867752655783, bHi := SN.mk true 193867744197384, cLo := 2298957561977572, cHi := 2298957747301559 }
private theorem ref_20_0_valid : ref_20_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_20_1 : RefSpec := { sh := 5, m0 := 218191317958656, d0 := 153298388647936, nNeg := 160, nPos := 288, expM0Up := 4283132994125876653, q0Lo := 116735724454706, q0Hi := 116735726789421, bLo := SN.mk true 194083032940136, bHi := SN.mk true 194083024473127, cLo := 2303748243881408, cHi := 2303748429588650 }
private theorem ref_20_1_valid : ref_20_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_20_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨20, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨20, by decide⟩) (sbMin := sbMin_20a) (ref := ref_20_0) (lo := 0) (n := 128)
    ref_20_0_valid short_20a (by decide +kernel)

private theorem chunk_20_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨20, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨20, by decide⟩) (sbMin := sbMin_20a) (ref := ref_20_1) (lo := 128) (n := 128)
    ref_20_1_valid short_20a (by decide +kernel)

theorem block_20a (j : Fin 1024) (hlo : 0 ≤ j.val) (hhi : j.val < 256) :
    ∃ v p k, StripPrice.Cell (⟨20, by decide⟩, j) v p k := by
  by_cases h : j.val < 128
  · exact chunk_20_0 j hlo h
  · exact chunk_20_1 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

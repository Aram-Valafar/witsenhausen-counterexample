import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_20d : ℕ := 18419510044212

private theorem short_20d : ∀ k : StripPrice.Bin, (sbMin_20d : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨20, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨20, by decide⟩) (lnMLo := 217853152399027) (fullHi := 721950520390601) (sbMin := sbMin_20d) (by decide +kernel)

private def ref_20_6 : RefSpec := { sh := 5, m0 := 219318478438400, d0 := 153588567375872, nNeg := 160, nPos := 288, expM0Up := 4566542732940790825, q0Lo := 115576854041242, q0Hi := 115576856352780, bLo := SN.mk true 195155404117652, bHi := SN.mk true 195155395607748, cLo := 2327692778899005, cHi := 2327692966521811 }
private theorem ref_20_6_valid : ref_20_6.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_20_7 : RefSpec := { sh := 5, m0 := 219543964221440, d0 := 153641449160704, nNeg := 160, nPos := 288, expM0Up := 4625450574644738235, q0Lo := 115412713550665, q0Hi := 115412715858920, bLo := SN.mk true 195368517623831, bHi := SN.mk true 195368509105402, cLo := 2332467581166951, cHi := 2332467769171740 }
private theorem ref_20_7_valid : ref_20_7.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_20_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨20, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨20, by decide⟩) (sbMin := sbMin_20d) (ref := ref_20_6) (lo := 768) (n := 128)
    ref_20_6_valid short_20d (by decide +kernel)

private theorem chunk_20_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨20, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨20, by decide⟩) (sbMin := sbMin_20d) (ref := ref_20_7) (lo := 896) (n := 128)
    ref_20_7_valid short_20d (by decide +kernel)

theorem block_20d (j : Fin 1024) (hlo : 768 ≤ j.val) (hhi : j.val < 1024) :
    ∃ v p k, StripPrice.Cell (⟨20, by decide⟩, j) v p k := by
  by_cases h : j.val < 896
  · exact chunk_20_6 j hlo h
  · exact chunk_20_7 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

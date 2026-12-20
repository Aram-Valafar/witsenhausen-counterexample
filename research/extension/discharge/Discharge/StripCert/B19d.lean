import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_19d : ℕ := 18148080455403

private theorem short_19d : ∀ k : StripPrice.Bin, (sbMin_19d : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨19, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨19, by decide⟩) (lnMLo := 216052333305753) (fullHi := 720866469037096) (sbMin := sbMin_19d) (by decide +kernel)

private def ref_19_6 : RefSpec := { sh := 5, m0 := 217515397480448, d0 := 153122294988800, nNeg := 160, nPos := 288, expM0Up := 4121689362989663275, q0Lo := 117459863612221, q0Hi := 117459865961419, bLo := SN.mk true 193439593783746, bHi := SN.mk true 193439585342475, cLo := 2289443795648747, cHi := 2289443980211633 }
private theorem ref_19_6_valid : ref_19_6.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_19_7 : RefSpec := { sh := 5, m0 := 217740614828032, d0 := 153184035143680, nNeg := 160, nPos := 288, expM0Up := 4174794948219845110, q0Lo := 117177987858767, q0Hi := 117177990202328, bLo := SN.mk true 193654837619597, bHi := SN.mk true 193654829169715, cLo := 2294223264669122, cHi := 2294223449614366 }
private theorem ref_19_7_valid : ref_19_7.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_19_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨19, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨19, by decide⟩) (sbMin := sbMin_19d) (ref := ref_19_6) (lo := 768) (n := 128)
    ref_19_6_valid short_19d (by decide +kernel)

private theorem chunk_19_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨19, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨19, by decide⟩) (sbMin := sbMin_19d) (ref := ref_19_7) (lo := 896) (n := 128)
    ref_19_7_valid short_19d (by decide +kernel)

theorem block_19d (j : Fin 1024) (hlo : 768 ≤ j.val) (hhi : j.val < 1024) :
    ∃ v p k, StripPrice.Cell (⟨19, by decide⟩, j) v p k := by
  by_cases h : j.val < 896
  · exact chunk_19_6 j hlo h
  · exact chunk_19_7 j (by omega) hhi

end Witsenhausen.Anchor.Discharge.StripCert

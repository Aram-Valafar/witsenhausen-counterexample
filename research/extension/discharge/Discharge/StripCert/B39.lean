import Discharge.StripCert.Core

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge.TriplesCert

private def sbMin_39 : ℕ := 27884060012625

private theorem short_39 : ∀ k : StripPrice.Bin, (sbMin_39 : ℝ) / TriplesCert.S ≤ StripPrice.shortBin ⟨39, by decide⟩ k :=
  checkShortBlock_sound (b := ⟨39, by decide⟩) (lnMLo := 252583664990977) (fullHi := 742555641589075) (sbMin := sbMin_39) (by decide +kernel)

private def ref_39_0 : RefSpec := { sh := 5, m0 := 253047393484800, d0 := 162067906560000, nNeg := 160, nPos := 288, expM0Up := 31063181729100930851, q0Lo := 85127207865533, q0Hi := 85127209568078, bLo := SN.mk true 227379969874692, bHi := SN.mk true 227379960075805, cLo := 3107848570933289, cHi := 3107848820968560 }
private theorem ref_39_0_valid : ref_39_0.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private def ref_39_1 : RefSpec := { sh := 5, m0 := 253974837985280, d0 := 162296613568512, nNeg := 160, nPos := 288, expM0Up := 32744740929541186939, q0Lo := 84390301072094, q0Hi := 84390302759901, bLo := SN.mk true 228269695926597, bHi := SN.mk true 228269686092121, cLo := 3131053888270684, cHi := 3131054140162380 }
private theorem ref_39_1_valid : ref_39_1.Valid :=
  RefSpec.of_qEvalBox rfl (by decide +kernel)

private theorem chunk_39_0 : ∀ j : Fin 1024, 0 ≤ j.val → j.val < 128 →
    ∃ v p k, StripPrice.Cell (⟨39, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨39, by decide⟩) (sbMin := sbMin_39) (ref := ref_39_0) (lo := 0) (n := 128)
    ref_39_0_valid short_39 (by decide +kernel)

private theorem chunk_39_1 : ∀ j : Fin 1024, 128 ≤ j.val → j.val < 256 →
    ∃ v p k, StripPrice.Cell (⟨39, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨39, by decide⟩) (sbMin := sbMin_39) (ref := ref_39_0) (lo := 128) (n := 128)
    ref_39_0_valid short_39 (by decide +kernel)

private theorem chunk_39_2 : ∀ j : Fin 1024, 256 ≤ j.val → j.val < 384 →
    ∃ v p k, StripPrice.Cell (⟨39, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨39, by decide⟩) (sbMin := sbMin_39) (ref := ref_39_0) (lo := 256) (n := 128)
    ref_39_0_valid short_39 (by decide +kernel)

private theorem chunk_39_3 : ∀ j : Fin 1024, 384 ≤ j.val → j.val < 512 →
    ∃ v p k, StripPrice.Cell (⟨39, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨39, by decide⟩) (sbMin := sbMin_39) (ref := ref_39_0) (lo := 384) (n := 128)
    ref_39_0_valid short_39 (by decide +kernel)

private theorem chunk_39_4 : ∀ j : Fin 1024, 512 ≤ j.val → j.val < 640 →
    ∃ v p k, StripPrice.Cell (⟨39, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨39, by decide⟩) (sbMin := sbMin_39) (ref := ref_39_1) (lo := 512) (n := 128)
    ref_39_1_valid short_39 (by decide +kernel)

private theorem chunk_39_5 : ∀ j : Fin 1024, 640 ≤ j.val → j.val < 768 →
    ∃ v p k, StripPrice.Cell (⟨39, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨39, by decide⟩) (sbMin := sbMin_39) (ref := ref_39_1) (lo := 640) (n := 128)
    ref_39_1_valid short_39 (by decide +kernel)

private theorem chunk_39_6 : ∀ j : Fin 1024, 768 ≤ j.val → j.val < 896 →
    ∃ v p k, StripPrice.Cell (⟨39, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨39, by decide⟩) (sbMin := sbMin_39) (ref := ref_39_1) (lo := 768) (n := 128)
    ref_39_1_valid short_39 (by decide +kernel)

private theorem chunk_39_7 : ∀ j : Fin 1024, 896 ≤ j.val → j.val < 1024 →
    ∃ v p k, StripPrice.Cell (⟨39, by decide⟩, j) v p k :=
  checkStripRange_sound (b := ⟨39, by decide⟩) (sbMin := sbMin_39) (ref := ref_39_1) (lo := 896) (n := 128)
    ref_39_1_valid short_39 (by decide +kernel)

theorem block_39 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨39, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 128
  · exact chunk_39_0 j (by omega) h0
  by_cases h1 : j.val < 256
  · exact chunk_39_1 j (by omega) h1
  by_cases h2 : j.val < 384
  · exact chunk_39_2 j (by omega) h2
  by_cases h3 : j.val < 512
  · exact chunk_39_3 j (by omega) h3
  by_cases h4 : j.val < 640
  · exact chunk_39_4 j (by omega) h4
  by_cases h5 : j.val < 768
  · exact chunk_39_5 j (by omega) h5
  by_cases h6 : j.val < 896
  · exact chunk_39_6 j (by omega) h6
  exact chunk_39_7 j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert

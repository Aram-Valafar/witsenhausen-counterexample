import Discharge.CalEarly.Block

namespace Witsenhausen.Anchor.Discharge.CalEarly

open Set Cal Shape CalLinksCore CalLinksDriver CalLinksBands CalSheetNumeric.Short

def AllPairs :=
    ∀ (p : Fin 4) {θ t : ℝ}, |16 * θ / 3| ≤ 1 → |t| ≤ tiltLimit p → Target p θ t

private lemma nine_lt_true (θ : ℝ) (i : Fin 5)
        (h : ((Nine.atPhase (-θ)).row false i).a < ((Nine.atPhase (-θ)).row false i).b) :
        (Nine.atPhase θ).prev true i < (Nine.atPhase θ).edge true i := by
    change ((Nine.atPhase θ).row true i).a < ((Nine.atPhase θ).row true i).b
    rw [nine_row_true θ i]
    exact h

theorem link_fields (test : ∀ z, CalSheetNumeric.Short.Checked z) (pairs : AllPairs)
        (e : Extended) (h : ∀ l, RankBox e l) (m : Moving e) (j : Fin 8) :
        let J := (early e).link j
        Cal.debit J.M J.c J.A.P.signal J.B.P.signal J.t ≤ J.rates.K ∧
        J.sign * avg J.hA ∈ Icc J.rates.lowA J.rates.highA ∧
        J.sign * avg J.hB ∈ Icc J.rates.lowB J.rates.highB ∧
        sd J.hA ≤ J.rates.devA ∧
        sd J.hB ≤ J.rates.devB := by
    let θ := midpoint e.toFirst
    have hθ_pos : |16 * θ / 3| ≤ 1 := by
        rw [abs_div, abs_mul]
        norm_num
        have bound : |θ| < 3/16 := m.shift
        linarith only [bound]
    have hθ_neg : |16 * (-θ) / 3| ≤ 1 := by
        have : 16 * (-θ) / 3 = -(16 * θ / 3) := by ring
        rw [this, abs_neg]
        exact hθ_pos
    have htilt := CalSheetNumeric.Short.tilt test e h m j
    fin_cases j
    · obtain ⟨hA_lt, hB_lt, h5⟩ := pairs 3 hθ_neg htilt
      exact link_fields_of_rev _ rfl
          (nine_row_true θ 3 ▸
              CalLinksBands.reflected_left (Nine.atPhase θ) 3 (nine_lt_true θ 3 hA_lt))
          (nine_row_true θ 4 ▸
              CalLinksBands.reflected_left (Nine.atPhase θ) 4 (nine_lt_true θ 4 hB_lt))
          hA_lt hB_lt h5
    · obtain ⟨hA_lt, hB_lt, h5⟩ := pairs 2 hθ_neg htilt
      exact link_fields_of_rev _ rfl
          (nine_row_true θ 2 ▸
              CalLinksBands.reflected_left (Nine.atPhase θ) 2 (nine_lt_true θ 2 hA_lt))
          (nine_row_true θ 3 ▸
              CalLinksBands.reflected_left (Nine.atPhase θ) 3 (nine_lt_true θ 3 hB_lt))
          hA_lt hB_lt h5
    · obtain ⟨hA_lt, hB_lt, h5⟩ := pairs 1 hθ_neg htilt
      exact link_fields_of_rev _ rfl
          (nine_row_true θ 1 ▸
              CalLinksBands.reflected_left (Nine.atPhase θ) 1 (nine_lt_true θ 1 hA_lt))
          (nine_row_true θ 2 ▸
              CalLinksBands.reflected_left (Nine.atPhase θ) 2 (nine_lt_true θ 2 hB_lt))
          hA_lt hB_lt h5
    · obtain ⟨hA_lt, hB_lt, h5⟩ := pairs 0 hθ_neg htilt
      exact link_fields_of_rev _ rfl
          (nine_row_true θ 0 ▸ reflected_nine_zero θ (nine_lt_true θ 0 hA_lt))
          (nine_row_true θ 1 ▸
              CalLinksBands.reflected_left (Nine.atPhase θ) 1 (nine_lt_true θ 1 hB_lt))
          hA_lt hB_lt h5
    · exact link_fields_of_pos _ rfl (pairs 0 hθ_pos htilt).2.2
    · exact link_fields_of_pos _ rfl (pairs 1 hθ_pos htilt).2.2
    · exact link_fields_of_pos _ rfl (pairs 2 hθ_pos htilt).2.2
    · exact link_fields_of_pos _ rfl (pairs 3 hθ_pos htilt).2.2


end Witsenhausen.Anchor.Discharge.CalEarly

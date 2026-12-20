import AnchorStripShift

/-! Closed scalar formulas for the truncated input moments and a
one-sided comparison to the full excess law. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open Cal Shape

variable {H L : ℝ}

theorem mean_formula (H : ℝ) :
        mean H = 25*(sourcePDF H-sourcePDF (H+5.2))/mass H (H+5.2) := by
    rw [mean,meanOn,Q_push (ordered H) measurable_id]
    congr 1
    change mass H (H+5.2)*avg (Q H (H+5.2)) = _
    rw [first_moment (ordered H),Cal.L,Cal.L]
    ring

theorem variance_formula (H : ℝ) :
        variance H = 25 + 25*(H*sourcePDF H-(H+5.2)*sourcePDF (H+5.2))/mass H (H+5.2) -
            (mean H)^2 := by
    have p : 0 < mass H (H+5.2) := source_Ioo (ordered H)
    have i := bounded (f := fun x => (x-mean H)^2) (by fun_prop) H
    have k := (bounded (f := fun x => x-mean H) (by fun_prop) H).const_mul (2*mean H)
    have e : (∫ x in Ioo H (H+5.2), x^2 ∂source) =
            mass H (H+5.2)*(variance H+mean H^2) := by
        have u (x : ℝ) : x^2 = (x-mean H)^2+2*mean H*(x-mean H)+mean H^2 := by ring
        conv => lhs; enter [2,x]; rw [u]
        rw [integral_add (show IntegrableOn (fun x =>
            (x-mean H)^2+2*mean H*(x-mean H)) _ source from i.add k)
            (integrable_const _),integral_add i k,integral_const_mul,deviation,sub_self,
            mul_zero,mul_zero,add_zero,setIntegral_const,smul_eq_mul,variance,meanOn,
            mul_add,mul_div_cancel₀ _ p.ne']
        rfl
    rw [Q_push (ordered H) (by fun_prop)] at e
    have u := (second_moment (ordered H)).symm.trans e
    rw [J,J] at u
    have m := mass_eq (ordered H).le
    apply (eq_sub_iff_add_eq.mpr _)
    apply mul_left_cancel₀ p.ne'
    rw [← u,mul_add (mass H (H+5.2)),mul_div_cancel₀ _ p.ne',m]
    ring

def full (H : ℝ) := 25*sourcePDF H/survival H

theorem to_full (p : 0 ≤ H) : mean H ≤ full H := by
    have h := mean_cut (ordered H) (show Integrable id source from
        moderate_id.integrable 0 25) (monotone_id.monotoneOn _)
    rw [Excess.integral] at h
    simp only [id_eq,tail_first p] at h
    exact h

theorem full_mono (h : L ≤ H) : full L ≤ full H := by
    let t := H-L
    have v : 0 ≤ t := sub_nonneg.mpr h
    have b : survival H ≤ shiftFactor L t * survival L := by
        have k := tail_less v L
        rw [show L+t = H by unfold t; ring] at k
        exact k
    have e : sourcePDF H = shiftFactor L t * sourcePDF L := by
        rw [sourcePDF_exp H,sourcePDF_exp L,shiftFactor,mul_left_comm,← Real.exp_add]
        unfold t
        congr 2
        ring
    rw [full,full,div_le_div_iff₀ (survival_pos L) (survival_pos H),e]
    linarith only [mul_le_mul_of_nonneg_left b (sourcePDF_pos L).le]

end StripPrice

end

end Witsenhausen.Anchor

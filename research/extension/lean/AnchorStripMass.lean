import AnchorTriplePayment

/-! Raise the added strip to the full ray mass before testing separation.
The old population and the inserted probability profile stay fixed.
The outward receiver cost is paid only in the retained proportion. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open Cloud

variable {A B : Cloud} {q l r u v : ℝ}

def raised (B : Cloud) (p : 0 < q) : Cloud where
    μ := ENNReal.ofReal (q/B.mass) • B.μ
    finite := ⟨by
        rw [Measure.smul_apply,smul_eq_mul]
        exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top (measure_lt_top _ _)⟩
    live := by
        simp only [measureReal_def,Measure.smul_apply,smul_eq_mul,ENNReal.toReal_mul,
            ENNReal.toReal_ofReal (div_pos p B.mass_pos).le]
        exact mul_pos (div_pos p B.mass_pos) B.mass_pos

theorem raised_mass (B : Cloud) (p : 0 < q) : (raised B p).mass = q := by
    change (ENNReal.ofReal (q/B.mass) • B.μ).real univ = q
    rw [measureReal_def,Measure.smul_apply,smul_eq_mul,ENNReal.toReal_mul,
        ENNReal.toReal_ofReal (div_pos p B.mass_pos).le]
    exact div_mul_cancel₀ _ B.mass_pos.ne'

theorem raised_int (B : Cloud) (p : 0 < q) (f : ℝ → ℝ) :
        (∫ x, f x ∂(raised B p).μ) = q/B.mass * ∫ x, f x ∂B.μ := by
    simp only [raised,integral_smul_measure,smul_eq_mul,ENNReal.toReal_ofReal (div_pos p B.mass_pos).le]

theorem raised_within (h : B.Within l r) (p : 0 < q) : (raised B p).Within l r := by
    refine ⟨h.lt,?_⟩
    have e := h.bound
    rw [ae_iff] at e ⊢
    simp only [raised,Measure.smul_apply,smul_eq_mul,e,mul_zero]

theorem raised_center (B : Cloud) (p : 0 < q) : (raised B p).center = B.center := by
    apply mul_left_cancel₀ (raised B p).mass_pos.ne'
    rw [mass_mul_center,raised_mass,raised_int,← mass_mul_center,← mul_assoc,
        div_mul_cancel₀ _ B.mass_pos.ne']

theorem raised_variance (B : Cloud) (p : 0 < q) :
        (raised B p).variance = B.variance := by
    apply mul_left_cancel₀ (raised B p).mass_pos.ne'
    rw [mass_mul_variance,raised_mass,raised_center,raised_int,← mass_mul_variance,
        ← mul_assoc,div_mul_cancel₀ _ B.mass_pos.ne']

def increment (A B : Cloud) (p : 0 < q) := ((A.merge (raised B p)).D - A.D)/q

theorem added {g : ℝ → ℝ} (h : A.Within l r) (k : B.Within u v) (o : r ≤ u)
        (m : Moderate g) (p : 0 < q) (e : B.mass ≤ q) :
        B.mass * increment A B p ≤ A.high g + B.area g := by
    have a := h.addition (raised_within k p) o m
    rw [show (raised B p).area g = q/B.mass * B.area g by exact raised_int B p _] at a
    rw [increment,← mul_div_assoc,div_le_iff₀ p]
    have w := mul_le_mul_of_nonneg_left a B.mass_pos.le
    have y : B.mass * (q/B.mass * B.area g) = q * B.area g := by
        rw [← mul_assoc,mul_div_cancel₀ _ B.mass_pos.ne']
    linarith only [w,y,mul_le_mul_of_nonneg_right e (h.high_nn m)]

theorem increment_nn (h : A.Within l r) (k : B.Within u v) (p : 0 < q) :
        0 ≤ increment A B p := by
    have x := raised_within k p
    have d := (h.merge x).bounded_predict
    have v := h.optimal d
    have w : 0 ≤ (raised B p).area (A.merge (raised B p)).predict :=
        integral_nonneg (risk_nonneg _)
    apply div_nonneg _ p.le
    rw [D,h.area_merge x d]
    exact sub_nonneg.mpr (v.trans (le_add_of_nonneg_right w))

end StripPrice

end

end Witsenhausen.Anchor

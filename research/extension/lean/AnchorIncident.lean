import AnchorSigned

/-! Stationary-center derivative test. The dual interval inputs contain only
scalar exponential ratios, and the orientation is explicit. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {g : ℝ → ℝ} {a b d r : ℝ}

def dualA (d a b z : ℝ) := z + (a-b*(z+d))*tilt (-d) z
def dualL (d b z : ℝ) := 1 + d*z - b*tilt (-d) z
def dualRatio (d a b z : ℝ) := dualL d b z ^ 2 / dualA d a b z

def DualTest (d r : ℝ) : Prop :=
    ∃ a b M : ℝ, 0 ≤ a ∧ 0 ≤ M ∧
        (∀ z, 0 < dualA d a b z) ∧
        (∫⁻ z, ENNReal.ofReal (dualRatio d a b z) ∂noise) ≤ ENNReal.ofReal M ∧
        r < 2*d - a*0.145 - M

theorem num_integral {f : ℝ → ℝ} {μ : Measure ℝ} {M : ℝ}
        (hm : Measurable f) (hf : ∀ x, 0 ≤ f x) (hp : 0 ≤ M)
        (h : (∫⁻ x, ENNReal.ofReal (f x) ∂μ) ≤ ENNReal.ofReal M) :
        Integrable f μ ∧ (∫ x, f x ∂μ) ≤ M := by
    have i : Integrable f μ := ⟨hm.aestronglyMeasurable,
        (hasFiniteIntegral_iff_ofReal (.of_forall hf)).mpr
            (lt_of_le_of_lt h ENNReal.ofReal_lt_top)⟩
    rw [← ofReal_integral_eq_lintegral_ofReal i (.of_forall hf)] at h
    exact ⟨i,(ENNReal.ofReal_le_ofReal_iff hp).mp h⟩

theorem change_noise {f : ℝ → ℝ} (h : Measurable f) (d : ℝ) :
        (∫ z, f z ∂noise) = ∫ z, f (d+z)*tilt (-d) z ∂noise := by
    rw [← smooth, smooth_eq (by fun_prop : Measurable (fun z => f (d+z)))]
    simp only [← add_assoc, add_neg_cancel, zero_add]

def forceTerm (g : ℝ → ℝ) (a z : ℝ) := z*err g a z ^ 2 - 2*err g a z

theorem Moderate.forceTerm (h : Moderate g) (a : ℝ) : Moderate (Anchor.forceTerm g a) :=
    (moderate_id.mul (h.err a).sq).sub ((moderate_const 2).mul (h.err a))

theorem dual_velocity (h : Moderate g) (test : DualTest d r) (hz : velocity g 0 = 0)
        (hr : risk g 0 ≤ 0.145) : r < velocity g d := by
    obtain ⟨a,b,M,ha,hm,pos,hi,lt⟩ := test
    have n (z : ℝ) : 0 ≤ dualRatio d a b z := div_nonneg (sq_nonneg _) (pos z).le
    obtain ⟨i,w⟩ := num_integral (by unfold dualRatio dualL dualA; fun_prop) n hm hi
    have l := (moderate_id.integrable 0 1).mul_const (d^2)
    have t := (h.forceTerm d).integrable 0 1
    have u := ((((h.err 0).sq.translate d).mul (moderate_tilt (-d))).integrable 0 1).const_mul a
    have v := ((((h.forceTerm 0).translate d).mul
        (moderate_tilt (-d))).integrable 0 1).const_mul b
    have point (z : ℝ) : z*d^2 + 2*d - dualRatio d a b z ≤
            forceTerm g d z + a*(err g 0 (d+z)^2 * tilt (-d) z) -
            b*(forceTerm g 0 (d+z)*tilt (-d) z) := by
        simp only [forceTerm, err, zero_add, sub_zero, dualRatio, dualL, dualA]
        linarith only [Contact.incident_dual z d (g (d+z)) (tilt (-d) z) a b,
            Contact.incident_dual_floor (z+(a-b*(z+d))*tilt (-d) z)
                (1+d*z-b*tilt (-d) z) (g (d+z)) (pos z)]
    have j := integral_mono ((l.add (integrable_const (2*d))).sub i) ((t.add u).sub v)
        (fun z => point z)
    simp only [Pi.sub_apply, Pi.add_apply] at j
    have first : Integrable (fun z : ℝ => z*d^2+2*d) noise :=
        l.add (integrable_const (2*d))
    have second : Integrable (fun z => forceTerm g d z + a*(err g 0 (d+z)^2 *
        tilt (-d) z)) noise := t.add u
    rw [integral_sub first i, integral_add l (integrable_const _), integral_sub second v,
        integral_add t u, integral_mul_const, integral_id_gaussianReal, integral_const,
        measureReal_univ_eq_one, one_smul, integral_const_mul, integral_const_mul,
        ← change_noise (h.err 0).sq.measurable d, ← change_noise (h.forceTerm 0).measurable d] at j
    have x : (∫ z, forceTerm g 0 z ∂noise) = 0 := (velocity_integral h 0).symm.trans hz
    have y : (∫ z, err g 0 z ^ 2 ∂noise) ≤ 0.145 := hr
    change r < velocity g d
    rw [velocity_integral h]
    change r < ∫ z, forceTerm g d z ∂noise
    rw [x] at j
    linarith [mul_le_mul_of_nonneg_left y ha]

structure IncidentCells : Prop where
    initial : ∀ d : ℝ, 0 < d → d ≤ 3/8 →
        ∃ k : ℝ, 1 < k ∧ k*d ≤ Real.pi/2 ∧
        0.08*(22*d/3) < (crest k-0.145)*k*Real.sin (k*d)
    first : ∀ d : ℝ, 3/8 ≤ d → d ≤ 9/16 → DualTest d (0.08*(22*d/3))
    second : ∀ d : ℝ, 9/16 ≤ d → d ≤ 3/2 → DualTest d (0.08*(37/8-d))
    next : ∀ d : ℝ, 3/2 ≤ d → d ≤ 13/4 →
        ∃ w : ℝ, 0 ≤ w ∧ 0.145*w + 0.145 + d*(2*(37/8)-d)/25 < cross d w 1
    backward : ∀ d : ℝ, 0 ≤ d → d ≤ 9/16 →
        ∃ k : ℝ, 1 < k ∧ k*d ≤ Real.pi ∧ 0 ≤ Real.cos (k*d) ∧
        0.145 < crest k + (0.27-crest k)*Real.cos (k*d) -
            0.08*(37/8-d)*Real.sin (k*d)/k

theorem derivative_small (f : IncidentCells) (h : Moderate g)
        (hz : velocity g a = 0) (hr : risk g a ≤ 0.145)
        (hp : a < b) (hd : b-a ≤ 9/16) :
        0.08*(22*(b-a)/3) < velocity g b := by
    rcases le_total (b-a) (3/8) with l|l
    · obtain ⟨k,hk,t,u⟩ := f.initial _ (sub_pos.mpr hp) l
      have y := Real.sin_nonneg_of_nonneg_of_le_pi
          (mul_nonneg (by linarith : 0 ≤ k) (sub_nonneg.mpr hp.le))
          (by linarith [Real.pi_pos])
      exact u.trans_le ((mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_right (sub_le_sub_left hr _) (by linarith)) y).trans
          (slope_oscillator h hk hp.le t hz))
    · have u := dual_velocity (h.err a) (f.first _ l hd)
          (by simp [velocity_err h, hz]) (by simpa only [risk_err, add_zero])
      simpa only [velocity_err h, add_sub_cancel] using u

theorem derivative_medium (f : IncidentCells) (h : Moderate g)
        (hz : velocity g a = 0) (hr : risk g a ≤ 0.145)
        (lo : 9/16 ≤ b-a) (hi : b-a ≤ 3/2) :
        0.08*(37/8-(b-a)) < velocity g b := by
    have u := dual_velocity (h.err a) (f.second _ lo hi)
        (by simp [velocity_err h, hz]) (by simpa only [risk_err, add_zero])
    simpa only [velocity_err h, add_sub_cancel] using u

theorem right_contact (f : IncidentCells) (h : Moderate g) {x : ℝ}
        (hz : velocity g a = 0) (hr : risk g a ≤ 0.145)
        (hy : x-a ≤ 37/8) (lo : a ≤ b) (hi : b-a ≤ 13/4) (hb : Best g x b) :
        b-a < 9/16 ∧ b-a ≤ 0.12 * |x-a| ∧ risk g b < 0.27 := by
    have de := hb.stationary h
    have d : b-a < 9/16 := by
        by_contra! u
        rcases le_total (b-a) (3/2) with l|l
        · linarith [derivative_medium f h hz hr u l]
        obtain ⟨w,hw,t⟩ := f.next _ l hi
        have c := hb a
        unfold conditional at c
        nlinarith [full_price h lo hw zero_le_one, mul_le_mul_of_nonneg_left hr hw,
            mul_le_mul_of_nonneg_left hy (sub_nonneg.mpr lo)]
    refine ⟨d, ?_, ?_⟩
    · rcases lo.eq_or_lt with e|e
      · rw [e, sub_self]; positivity
      linarith [derivative_small f h hz hr e d.le, le_abs_self (x-a)]
    · obtain ⟨k,hk,t,u,v⟩ := f.backward _ (sub_nonneg.mpr lo) d.le
      have y := Real.sin_nonneg_of_nonneg_of_le_pi
          (mul_nonneg (by linarith : 0 ≤ k) (sub_nonneg.mpr lo)) t
      by_contra! e
      have w : velocity g b ≤ 0.08*(37/8-(b-a)) := by linarith
      linarith [left_oscillator h hk lo t,
          mul_le_mul_of_nonneg_right (sub_le_sub_right e (crest k)) u,
          div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right w y) (by linarith : 0 ≤ k)]

theorem Best.reflect {x : ℝ} (hb : Best g x b) (h : Moderate g) :
        Best (Anchor.reflect g) (-x) (-b) := by
    intro t
    have e := hb (-t)
    unfold conditional at e ⊢
    simp only [risk_reflect h.measurable, neg_neg]
    linarith

theorem contact (f : IncidentCells) (h : Moderate g) {x : ℝ}
        (hz : velocity g a = 0) (hr : risk g a ≤ 0.145)
        (hy : |x-a| ≤ 37/8) (hi : |b-a| ≤ 13/4) (hb : Best g x b) :
        |b-a| < 9/16 ∧ |b-a| ≤ 0.12 * |x-a| ∧ risk g b < 0.27 := by
    rcases le_total a b with e|e
    · rw [abs_of_nonneg (sub_nonneg.mpr e)] at hi ⊢
      exact right_contact f h hz hr (abs_le.mp hy).2 e hi hb
    · rw [abs_of_nonpos (sub_nonpos.mpr e)] at hi ⊢
      have u := right_contact f h.reflect (a := -a) (b := -b)
          (by simp [velocity_reflect h, hz]) (by simpa only [risk_reflect h.measurable, neg_neg])
          (by linarith [(abs_le.mp hy).1] : -x - -a ≤ 37/8) (neg_le_neg e)
          (by linarith) (hb.reflect h)
      simpa only [risk_reflect h.measurable, neg_neg, show -b - -a = -(b-a) by ring,
          show -x - -a = -(x-a) by ring, abs_neg] using u

end

end Witsenhausen.Anchor

import AnchorTilted

/-! Scalar odds witnesses for the jump test. The exponent is represented by
a finite lower bound E with E*q² ≤ margin, including on a zero-face tile. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

def back (z : ℝ) := max (-z) 0

structure ProbeCells : Prop where
    mass : Real.exp (-0.003)+Real.exp (-3.96*39/25) ≤ 1
    remote : ∀ z w : ℝ, 0 ≤ w →
        phi (z+w) ≤ Real.exp ((back z)^2/2)*phi z ∧
        w*phi (z+w) ≤ (1+back z)*Real.exp ((back z)^2/2)*phi z

structure Witness (B : Tile) (q D z d l E : ℝ) : Prop where
    pos : 0 < d
    rate : 0 < l
    slack : l ≤ 1/25-(D+q*back z)/13
    prior : B.v/2 ≤ D-q*z
    exponent : E*q^2 ≤ B.m₀-D*(D/2-q*z)
    balance : (q*(1+back z)+d)*Real.exp ((back z)^2/2) ≤
        (D-q^2/(13*l)-d)*Real.exp E

def Sample (B : Tile) (q D z d : ℝ) :=
    d = 0 ∨ ∃ l E, Witness B q D z d l E

variable {s g : ℝ → ℝ} {T R q t a b u y v d D z l E : ℝ} {B : Tile}

theorem Walk.prior_floor (j : Walk s g T a b R) (h : leftLim s R-b ≤ 2*(y-b)) :
        Shape.mass T R*phi (y-b) ≤ ∫ x in Ioo T R, phi (y-s x) ∂source := by
    have k := integral_mono_ae (integrable_const (phi (y-b)))
        ((kernel_integrable j.facing.measurable y).restrict (s := Ioo T R)) (by
            filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
            have w := j.facing.response.monotone.le_leftLim hx.2
            apply phi_mono
            rw [abs_le]
            constructor <;> linarith only [w,h,j.next hx.1,le_abs_self (y-b)])
    rw [setIntegral_const,smul_eq_mul] at k
    exact k

theorem Walk.drift (j : Walk s g T a b R) (p : b ≤ v) (k : v ≤ u)
        (w : (∫ x in Ioo T R, influence s y v x ∂source) ≤ 0)
        (h : leftLim s R-b ≤ 2*(y-b)) {c : ℝ}
        (new : ∀ x > R, influence s y u x ≤ c)
        (balance : survival R*c ≤ (u-v)*(Shape.mass T R*phi (y-b))) :
        g y ≤ u := by
    have i := influence_int j.facing.measurable y u
    have old : (∫ x in Iio T, influence s y u x ∂source) ≤ 0 := by
        apply setIntegral_nonpos measurableSet_Iio
        intro x hx
        have a : s x ≤ b := by
            rw [j.right]
            exact j.facing.response.monotone.le_rightLim (mem_Iio.mp hx).le
        exact mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (a.trans (p.trans k))) (phi_pos _).le
    have m := integral_mono_ae (i.restrict (s := Ioi R)) (integrable_const c)
        ((ae_restrict_mem measurableSet_Ioi).mono new)
    rw [setIntegral_const,smul_eq_mul] at m
    have e : (∫ x in Ioo T R, influence s y u x ∂source) ≤
            0-(u-v)*(Shape.mass T R*phi (y-b)) := by
        have r : influence s y u = fun x => influence s y v x-(u-v)*phi (y-s x) := by
            funext x
            unfold influence
            ring
        rw [r,integral_sub (influence_int j.facing.measurable _ _).restrict
            ((kernel_integrable j.facing.measurable y).restrict.const_mul _),integral_const_mul]
        exact sub_le_sub w (mul_le_mul_of_nonneg_left (j.prior_floor h) (sub_nonneg.mpr k))
    apply sub_nonpos.mp
    apply nonpos_of_mul_nonpos_right _ (density_pos j.facing.measurable y)
    rw [← j.facing.influence_eq,← population_sum j.ordered.le i]
    change _ ≤ survival R*c at m
    linarith only [m,balance,old,e]

theorem Witness.room (h : Witness B q D z d l E) (p : 0 < q) :
        0 < D-q^2/(13*l)-d := by
    have r : 0 ≤ back z := le_max_right _ _
    have f := h.pos
    exact pos_of_mul_pos_left (lt_of_lt_of_le (by positivity) h.balance) (Real.exp_pos E).le

theorem odds_scaled (w : E*q^2 ≤ B.m₀-D*(D/2-q*z)) (i : Inside T R q t B)
        (k : ProbeCells) (e : q*(u-b) = D) :
        survival R*(Real.exp E*phi z) ≤ Shape.mass T R*phi (u-z-b) := by
    have p := i.qpos
    have n : E-z^2/2 ≤ B.m₀/q^2-(u-z-b)^2/2 := by
        have f := w
        rw [← e] at f
        field_simp
        linarith only [f]
    have r : Real.exp E*phi z ≤ Real.exp (B.m₀/q^2)*phi (u-z-b) := by
        rw [phi_exp z,phi_exp (u-z-b),mul_left_comm,mul_left_comm (Real.exp (B.m₀/q^2)),
            ← Real.exp_add,← Real.exp_add]
        exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by linarith)) (phi_pos 0).le
    refine (mul_le_mul_of_nonneg_left r (show 0 ≤ survival R from (source_Ioi _).le)).trans ?_
    rw [← mul_assoc,mul_comm (survival R)]
    exact mul_le_mul_of_nonneg_right (i.min_mass k.mass) (phi_pos _).le

theorem Witness.read (w : Witness B q D z d l E) (i : Inside T R q t B)
        (j : Walk s g T a b R) (k : ProbeCells) (g₁ : u = rightLim s R) (e : q*(u-b) = D) :
        d ≤ q*(u-g (u-z)) := by
    have p := i.qpos
    have a₁ := w.rate
    have d₁ := w.pos
    have n : 0 ≤ back z := le_max_right _ _
    have h := j.old_le.trans (j.facing.response.monotone.leftLim_le_rightLim le_rfl)
    rw [← g₁] at h
    have l₀ : 0 ≤ D := e ▸ mul_nonneg p.le (sub_nonneg.mpr h)
    let Y := (D+q*back z)/q
    have l₁ : u-z-b ≤ Y := by
        unfold Y
        rw [le_div_iff₀ p]
        linarith only [e,mul_le_mul_of_nonneg_left (show -z ≤ back z from le_max_left _ _) p.le]
    have h₁ : l/q ≤ T/25-Y/13 := by
        apply le_of_mul_le_mul_left _ p
        have r : q*Y = D+q*back z := mul_div_cancel₀ _ p.ne'
        linarith only [w.slack,i.unit,r,mul_div_cancel₀ l p.ne']
    let v := b+1/(13*(l/q))
    have l₂ : b ≤ v := le_add_of_nonneg_right (by positivity)
    have t₁ : q*(u-d/q-v) = D-q^2/(13*l)-d := by
        unfold v
        rw [← e]
        field_simp
        ring
    have t₂ : v ≤ u-d/q := sub_nonneg.mp
        (nonneg_of_mul_nonneg_right ((w.room p).le.trans_eq t₁.symm) p)
    have a₂ : leftLim s R-b ≤ 2*(u-z-b) := by
        apply le_of_mul_le_mul_left _ p
        linarith only [i.width j,w.prior,e]
    let c := (1+back z+d/q)*Real.exp ((back z)^2/2)*phi z
    have later (x : ℝ) (a : R < x) : influence s (u-z) (u-d/q) x ≤ c := by
        have l : 0 ≤ s x-u := sub_nonneg.mpr
            (g₁.le.trans (j.facing.response.monotone.rightLim_le a))
        obtain ⟨y,v⟩ := k.remote z _ l
        unfold influence c
        rw [show u-z-s x = -(z+(s x-u)) by ring,phi_even]
        linarith only [v,mul_le_mul_of_nonneg_left y (show 0 ≤ d/q by positivity)]
    have mass : survival R*c ≤ (u-d/q-v)*(Shape.mass T R*phi (u-z-b)) := by
        have y := mul_le_mul_of_nonneg_left (odds_scaled w.exponent i k e) (sub_nonneg.mpr t₂)
        apply le_trans _ y
        have h := mul_le_mul_of_nonneg_right w.balance
            (mul_nonneg (show 0 ≤ survival R from (source_Ioi _).le) (phi_pos z).le)
        apply le_of_mul_le_mul_left _ p
        unfold c
        rw [← mul_assoc,← mul_assoc q (u-d/q-v),t₁]
        linarith only [h,congrArg (· * (survival R*Real.exp ((back z)^2/2)*phi z))
            (mul_div_cancel₀ d p.ne')]
    have r := j.drift l₂ t₂ (j.tilt_mean (show 0 ≤ Y by unfold Y; positivity)
        l₁ h₁ (by positivity)) a₂ later mass
    rw [← div_le_iff₀' p]
    linarith only [r]

end Excess

end

end Witsenhausen.Anchor

import AnchorStageH

/-!
# Geometric spacing of the optimal signal's tail jumps

For consecutive switches S and T, let B and b be their right limits and a
the left limit at T. Write D = b - B. We first bound the observation risk
near B and b. Indifference at T then fixes (b - T) / D to first order.
The Gaussian odds give a stable recurrence for D / T. Its errors decrease
geometrically, so the normalized locations themselves converge.

The argument uses the uniform estimates in the tail region. It does not
require further numerical tables.
-/

open MeasureTheory Set Filter Topology

namespace Witsenhausen.Anchor.Discharge.Asymptotic

open Parameters Lateral

noncomputable section

variable {p : Policy} {a : Chart} {j : Triple} {x y z : ℝ}

/-! The observation at a growing distance to the right of the crossing is
estimated within a bounded distance of the outgoing action. We derive its
width from the optimality inequality below. -/

open Lateral.Budget

private theorem first_unit (h : Zone j) :
        survival j.T / 2 ≤ Shape.mass j.T (j.T + 1) := by
    have d : 1 ≤ exponent j.T (j.T + 1) := by
        unfold exponent
        linarith only [h.level]
    have e : Real.exp (-exponent j.T (j.T + 1)) ≤ 1 / 2 := by
        rw [Real.exp_neg, ← one_div]
        exact one_div_le_one_div_of_le (by norm_num)
            (le_trans (by linarith only [d]) (Real.add_one_le_exp _))
    have t : j.T ≤ j.T + 1 := by linarith
    have s := (div_le_iff₀ (survival_pos _)).mp ((survival_fall t).trans e)
    rw [Cal.mass_tail t]
    linarith only [s]

private theorem lower_density (f : Physical p false j false 23) (h : Zone j)
        (hz : 0 ≤ z) :
        phi z * survival j.T * (Real.exp (-z-1) / 2) ≤ density (enc p false) (j.b-z) := by
    have k := kernel_integrable (f.stat.ordered_side false).measurable (j.b-z)
    have v : j.T + 1 ≤ j.V := by
        have a := h.length
        unfold Triple.length at a
        linarith only [a]
    have a : phi z * Real.exp (-z-1) ≤ phi (z+1) := by
        rw [phi_exp z, phi_exp (z+1), mul_assoc, ← Real.exp_add]
        apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
        rw [Real.exp_le_exp]
        linarith
    refine le_trans (b := ∫ _ in Ioo j.T (j.T + 1), phi (z+1) ∂source) ?_ ?_
    · rw [setIntegral_const, smul_eq_mul]
      have q := mul_le_mul (first_unit h) a
          (mul_nonneg (phi_pos _).le (Real.exp_pos _).le) (source_Ioo (by linarith)).le
      unfold Shape.mass at q
      linarith only [q]
    refine le_trans ?_ (setIntegral_le_integral (s := Ioo j.T (j.T+1))
        k (.of_forall fun _ => (phi_pos _).le))
    apply integral_mono_ae (integrable_const _) k.integrableOn
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
    obtain ⟨l, u⟩ := (f.local_at x).2.2.2.1 ⟨hx.1, hx.2.trans_le v⟩
    apply phi_mono
    rw [abs_of_nonneg (show 0 ≤ z+1 by linarith only [hz])]
    exact abs_le.mpr ⟨by linarith only [hx.2,u], by linarith only [hz,l]⟩

private theorem past_factor (h : Zone j) (e : z ≤ j.c-2) :
        2.861 * j.D * Real.exp ((z-j.c)*j.D) ≤ Real.exp (-z-1) / 2 * 6 := by
    have d : 8.4 ≤ j.D := h.here.distance.1
    have l := mul_le_mul_of_nonneg_right (show z-j.c ≤ -2 by linarith only [e])
        (show 0 ≤ j.D by linarith only [d])
    have k : 2.861 * j.D ≤ 3 * Real.exp j.D := by
        linarith only [d, Real.add_one_le_exp j.D]
    apply (mul_le_mul_of_nonneg_right k (Real.exp_pos _).le).trans
    rw [mul_assoc, ← Real.exp_add, show Real.exp (-z-1) / 2 * 6 = 3 * Real.exp (-z-1) by ring]
    gcongr
    linarith only [h.here.cross.2.1,d,e,l]

private theorem plateau_lower (f : Physical p false j false 23) (h : Zone j)
        (e : j.b - (j.c-2) ≤ y) : j.b - 6 ≤ p.receiver y := by
    let u := j.c-2
    have hu : 0 ≤ u := by unfold u; linarith only [h.here.cross.1]
    have d : 0 < j.D := by linarith only [h.here.distance.1]
    have fs := Bend.thirteen f (by norm_num)
    have pr := Bend.prior h
    have v := lower_density f h hu
    have positive := mul_pos (mul_pos (phi_pos u) (survival_pos j.T))
        (div_pos (Real.exp_pos (-u-1)) (by norm_num : (0:ℝ) < 2))
    have b := past_price fs pr
        (show u ≤ 0.8*j.D by unfold u; linarith only [d,h.here.cross.2.1])
    have t := b.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left
        (strip_gain fs pr hu) d.le))
    rw [atoms f.lo d] at t
    have w := positive_bound f (by norm_num : (0:ℝ) ≤ 6) positive v
        (t.trans (by
            have a := mul_le_mul_of_nonneg_left (past_factor h (le_refl u))
                (mul_pos (phi_pos u) (survival_pos j.T)).le
            linarith only [a]))
    have mon : Monotone (dec p false) := by
        rw [f.stat.side_bayes false]
        exact posterior_mono (f.stat.ordered_side false).measurable
    have m := (le_max_left _ _).trans w
    unfold residue at m
    change j.b - 6 ≤ dec p false y
    exact (sub_le_comm.mp m).trans (mon e)

private theorem plateau_upper (f : Physical p false j false 23) (h : Zone j)
        (e : y ≤ j.b + 0.54*j.E) : p.receiver y ≤ j.b + 2 := by
    have c := Bend.near f (by norm_num) h (show y-j.b ≤ 0.54*j.E by linarith only [e])
    rw [add_sub_cancel] at c
    have d : 1 / (Bend.beta 23 * j.T) ≤ 1 := by
        have t : 1 ≤ Bend.beta 23 * j.T := by
            unfold Bend.beta
            linarith only [h.level]
        exact one_div_le_one_div_of_le (by norm_num) t |>.trans (by norm_num)
    have w := le_max_right j.E (11.4:ℝ)
    by_contra! r
    change j.b + 2 < dec p false y at r
    have b := mul_le_mul w
        (show 1 ≤ dec p false y - j.b - 1 / (Bend.beta 23 * j.T) by linarith only [r,d])
        (by norm_num) (by linarith only [w])
    linarith only [c,b]

/-! A local receiver estimate on an interval of radius proportional to a
gap gives an integrated estimate of lower order than the squared gap. -/

private structure Growth (g : ℝ → ℝ) (C : ℝ) : Prop where
    one : 1 ≤ C
    bound : ∀ y, |g y| ≤ C * (1 + |y|)

private theorem growth_bound (s : Stationary p) : ∃ C, Growth p.receiver C := by
    obtain ⟨c, h⟩ := s.growth
    exact ⟨max 1 c, le_max_left _ _, fun y => (h y).trans
        (mul_le_mul_of_nonneg_right (le_max_right _ _) (by positivity))⟩

variable {C δ D b v : ℝ}

private def spread (C δ : ℝ) := 6 + C * (1 + 21/δ) + 20/δ

private def charge (C δ : ℝ) := 4 * spread C δ ^ 2 + 8 * spread C δ

private theorem spread_bound (h : Growth p.receiver C) (hd : 0 < δ) :
        6 ≤ spread C δ := by
    have q : 0 ≤ C := by linarith only [h.one]
    unfold spread
    exact le_add_of_le_of_nonneg (le_add_of_nonneg_right (by positivity)) (by positivity)

private theorem charge_pos (h : Growth p.receiver C) (hd : 0 < δ) : 0 < charge C δ := by
    have q : 0 < spread C δ := by linarith only [spread_bound h hd]
    unfold charge
    positivity

private theorem outside (h : Growth p.receiver C) (hd : 0 < δ)
        (hb : |b| ≤ 20*D) (hv : |v| ≤ D) (e : δ*D ≤ |z|) :
        |p.receiver (b+v+z)-b| ≤ spread C δ * (1+|z|) := by
    have q : 0 ≤ C := by linarith only [h.one]
    have k : D ≤ |z|/δ := (le_div_iff₀ hd).mpr (by rwa [mul_comm])
    have u : |b+v+z| ≤ (1+21/δ)*|z| := by
        have t := (abs_add_le (b+v) z).trans
            (add_le_add_right (abs_add_le b v) |z|)
        rw [add_mul, one_mul, div_mul_eq_mul_div, mul_div_assoc]
        linarith only [hb,hv,k,t]
    refine (abs_sub _ _).trans ((add_le_add (h.bound _) hb).trans ?_)
    have f : 1 + |b+v+z| ≤ (1+21/δ)*(1+|z|) := by
        rw [mul_add, mul_one]
        linarith only [u, show 0 ≤ 21/δ by positivity]
    have d : 20*D ≤ 20/δ * (1+|z|) := by
        rw [mul_add, mul_one, div_mul_eq_mul_div, mul_div_assoc]
        linarith only [k, show 0 ≤ 20/δ by positivity]
    unfold spread
    linarith only [mul_le_mul_of_nonneg_left f q,d,abs_nonneg z]

private theorem majorant (k : 1 ≤ D) (l : 0 ≤ x) :
        (x*(1+|z|))^2 + 2*D*(x*(1+|z|)) ≤
            (4*x^2+8*x) * D / 2 * (1+z^2) := by
    have a : (1+|z|)^2 ≤ 2*(1+z^2) := by
        nlinarith only [sq_abs z,sq_nonneg (1-|z|)]
    have b : 1+|z| ≤ 2*(1+z^2) := by
        nlinarith only [sq_abs z,sq_nonneg z,sq_nonneg (1-|z|)]
    have c := mul_le_mul_of_nonneg_left (a.trans (le_mul_of_one_le_right
        (by positivity) k)) (sq_nonneg x)
    have u := mul_le_mul_of_nonneg_left b (show 0 ≤ D*x by
        exact mul_nonneg (by linarith only [k]) l)
    linarith only [c,u]

private theorem moment (k : ℝ) : Integrable (fun z => k / 2 * (1 + z^2)) noise ∧
        (∫ z, k / 2 * (1+z^2) ∂noise) = k := by
    have m : Integrable (fun z : ℝ => z^2) noise := (moderate_pow 2).integrable 0 1
    have w : Integrable (fun z => 1 + z^2) noise := (integrable_const _).add m
    refine ⟨w.const_mul _, ?_⟩
    rw [integral_const_mul, integral_add (integrable_const _) m, noise_second]
    simp
    ring

private theorem risk_upper (s : Stationary p) (h : Growth p.receiver C) (hd : 0 < δ)
        (hd' : 1 ≤ D) (hb : |b| ≤ 20*D) (hv : |v| ≤ D)
        (u : ∀ z, |z| ≤ δ*D → |p.receiver (b+v+z)-b| ≤ 6) :
        risk p.receiver (b+v) ≤ v^2 + charge C δ * D := by
    have k := spread_bound h hd
    obtain ⟨i, m⟩ := moment (charge C δ * D)
    have e (z : ℝ) : |p.receiver (b+v+z)-b| ≤ spread C δ * (1+|z|) := by
        rcases le_total |z| (δ*D) with t|t
        · exact (u _ t).trans (k.trans
              (le_mul_of_one_le_right (by linarith only [k]) (by simp)))
        exact outside h hd hb hv t
    have a := integral_mono (s.finite (b+v)) ((integrable_const (v^2)).add i)
    have bnd : ∀ z, (p.receiver (b+v+z)-(b+v))^2 ≤
            v^2 + charge C δ * D / 2 * (1+z^2) := by
        intro z
        let w := p.receiver (b+v+z)-b
        have c : w^2 ≤ (spread C δ * (1+|z|))^2 :=
            sq_le_sq.mpr ((e z).trans (le_abs_self _))
        have d := mul_le_mul hv (e z) (abs_nonneg _) (by linarith only [hd'])
        have t := (neg_le_abs (v*w)).trans (abs_mul _ _).le
        have r := majorant (z := z) hd' (show 0 ≤ spread C δ by linarith only [k])
        unfold charge
        dsimp [w] at c t
        linarith only [c,r,t,d]
    have z := a (fun z => bnd z)
    simp only [Pi.add_apply] at z
    rw [integral_add (integrable_const _) i,m] at z
    simpa [risk] using z

private theorem risk_lower (s : Stationary p) (h : Growth p.receiver C) (hd : 0 < δ)
        (hd' : 1 ≤ D) (hb : |b| ≤ 20*D) (hv : 0 ≤ v) (hv' : v ≤ D)
        (u : ∀ z, |z| ≤ δ*D → p.receiver (b+v+z) ≤ b+2) :
        v^2 ≤ risk p.receiver (b+v) + charge C δ * D := by
    have k := spread_bound h hd
    obtain ⟨i, m⟩ := moment (charge C δ * D)
    have e (z : ℝ) : p.receiver (b+v+z)-b ≤ spread C δ * (1+|z|) := by
        rcases le_total |z| (δ*D) with t|t
        · exact le_trans (by linarith only [u z t,k] : p.receiver (b+v+z)-b ≤ spread C δ)
              (le_mul_of_one_le_right (by linarith only [k]) (by simp))
        exact (le_abs_self _).trans (outside h hd hb (by rwa [abs_of_nonneg hv]) t)
    have a := integral_mono (integrable_const (v^2)) ((s.finite (b+v)).add i)
    have bnd : ∀ z, v^2 ≤ (p.receiver (b+v+z)-(b+v))^2 +
            charge C δ * D / 2 * (1+z^2) := by
        intro z
        have c : 0 ≤ spread C δ := by linarith only [k]
        have t := (mul_le_mul_of_nonneg_left (e z) hv).trans
            (mul_le_mul_of_nonneg_right hv' (by positivity))
        have r := majorant (z := z) hd' c
        unfold charge
        linarith only [sq_nonneg (p.receiver (b+v+z)-b),r,t,sq_nonneg (spread C δ*(1+|z|))]
    have z := a (fun z => bnd z)
    simp only [Pi.add_apply] at z
    rw [integral_add (s.finite _) i,m] at z
    simpa [risk] using z

/-! Comparing the actions on the two sides of the switching input. -/

private theorem position (q : Zone j) :
        1 ≤ j.D ∧ |j.B| ≤ 20*j.D ∧ |j.b| ≤ 20*j.D := by
    have s : 0.41*j.D ≤ j.b - j.T := q.here.offset.1
    have t : j.b - j.T ≤ 0.55*j.D := q.here.offset.2
    have w : j.b - j.B = j.D := rfl
    refine ⟨by linarith only [q.here.distance.1], abs_le.mpr ⟨?_,?_⟩, abs_le.mpr ⟨?_,?_⟩⟩ <;>
        linarith only [s,t,w,q.here.distance.1,q.here.scale.1,q.here.scale.2]

private theorem first_window (h : Root p a) (n : ℕ) :
        let j := band p a false (n+1)
        (∀ y, j.B ≤ y → j.B - 6 ≤ p.receiver y) ∧
        (∀ y, y ≤ j.B + 0.54*j.D → p.receiver y ≤ j.B + 2) := by
    have f := physical_root h false n
    have q := root_zone h false n
    refine ⟨?_, fun _ hy => plateau_upper f q hy⟩
    intro y hy
    apply plateau_lower f q
    change (band p a false n).b ≤ y at hy
    linarith only [q.here.cross.1,hy]

private theorem tested (h : Root p a) (n : ℕ) (l : Growth p.receiver C) :
        let j := band p a false (n+1)
        let v := (j.T - j.B)/26
        risk p.receiver (j.B+v) ≤ v^2 + charge C 0.01 * j.D := by
    let j := band p a false (n+1)
    have q : Zone j := root_zone h false (n+1)
    obtain ⟨hd,hb,_⟩ := position q
    have f : 0.41*j.D ≤ j.b-j.T := q.here.offset.1
    have g : j.b-j.T ≤ 0.55*j.D := q.here.offset.2
    have w : j.b-j.B = j.D := rfl
    have k : 0.01*j.D ≤ (j.T - j.B)/26 := by linarith only [hd,g,w]
    have t : (j.T - j.B)/26 ≤ 0.03*j.D := by linarith only [hd,f,w]
    refine risk_upper h.equations l (by norm_num) hd hb
        (abs_le.mpr ⟨by linarith only [hd,k],by linarith only [hd,t]⟩) ?_
    intro z hz
    obtain ⟨i,o⟩ := abs_le.mp hz
    apply abs_le.mpr
    obtain ⟨left,right⟩ := first_window h n
    have e := left (j.B + (j.T - j.B)/26 + z) (by linarith only [k,i])
    have r := right (j.B + (j.T - j.B)/26 + z) (by linarith only [hd,t,o])
    exact ⟨by linarith only [e],by linarith only [r]⟩

private theorem incoming (h : Root p a) (n : ℕ) (l : Growth p.receiver C) :
        let j := band p a false (n+1)
        (j.a-j.B)^2 ≤ risk p.receiver j.a + charge C 0.01 * j.D := by
    let j := band p a false (n+1)
    have q : Zone j := root_zone h false (n+1)
    obtain ⟨hd,hb,_⟩ := position q
    have e : j.B ≤ j.a := (h.equations.ordered_side false).rightLim_le_leftLim
        (root_ord h false (n+1))
    have t : j.a-j.B ≤ (j.T-j.S)/23 := past_span h false (n+1)
    have w : j.T-j.S ≤ 1.24*j.D := q.here.step.2
    have v := risk_lower h.equations l (by norm_num : (0:ℝ) < 0.01) hd hb
        (sub_nonneg.mpr e) (by linarith only [hd,t,w]) (fun z hz =>
            (first_window h n).2 _ (by linarith only [t,w,hd,(abs_le.mp hz).2]))
    rw [add_sub_cancel] at v
    exact v

private def budget (C : ℝ) := 650 * (1 + charge C 0.01)

private theorem budget_pos (l : Growth p.receiver C) : 0 < budget C := by
    unfold budget
    linarith only [charge_pos l (by norm_num : (0:ℝ) < 0.01)]

private theorem comparison (r : Regular p) (h : Root p a) (n : ℕ) (l : Growth p.receiver C) :
        let j := band p a false (n+1)
        let change := 26*j.h^2 - 25*(j.D-j.h)^2
        change ≤ budget C * j.D ∧
        (26*(j.a-j.B) - (j.D-j.h))^2 ≤ change + budget C * j.D := by
    let j := band p a false (n+1)
    have q : Zone j := root_zone h false (n+1)
    have d : 1 ≤ j.D := (position q).1
    have b : Best p.receiver j.T j.b := r.best j.T j.b (Or.inr rfl)
    have t : conditional p.receiver j.T j.a = conditional p.receiver j.T j.b :=
        r.tie j.T
    have u : 0 ≤ risk p.receiver j.b := integral_nonneg fun _ => sq_nonneg _
    have v : risk p.receiver j.b ≤ 0.052*(j.b-j.T) := (h.geometry false (n+1)).risk_le
    have w : j.b-j.T ≤ 0.55*(j.b-j.B) := q.here.offset.2
    have e : 1 ≤ j.b-j.B := d
    have i : (j.a-j.B)^2 ≤ risk p.receiver j.a + charge C 0.01 * (j.b-j.B) :=
        incoming h n l
    have z : risk p.receiver (j.B+(j.T-j.B)/26) ≤
            ((j.T-j.B)/26)^2 + charge C 0.01 * (j.b-j.B) := tested h n l
    have best := b (j.B+(j.T-j.B)/26)
    unfold conditional at t best
    dsimp only [budget, Triple.D, Triple.h]
    constructor
    · linarith only [e,u,best,z]
    · linarith only [e,v,w,i,t]

private theorem crossing_bound (r : Regular p) (h : Root p a) (n : ℕ)
        (l : Growth p.receiver C) (hp : 0 < δ) (hu : δ ≤ 0.01) :
        let j := band p a false n
        j.c ≤ 2 + 2*δ*j.D ∨ δ*j.D ≤ 50*charge C δ := by
    let j := band p a false n
    have q : Zone j := root_zone h false n
    have f := physical_root h false n
    obtain ⟨hd,_,hb⟩ := position q
    have dp : 0 < j.D := by linarith only [hd]
    have w := mul_pos hp dp
    have z := mul_le_mul_of_nonneg_right hu dp.le
    refine or_iff_not_imp_left.mpr fun e => ?_
    have v : 2 + 2*δ*j.D < j.c := lt_of_not_ge e
    have a := risk_upper h.equations l hp hd hb
        (v := -(δ*j.D)) (by rw [abs_neg,abs_of_pos w]; linarith only [hd,z])
    have k : 0 < j.E := by linarith only [q.next.distance.1]
    have m := a (fun x hx => by
        apply abs_le.mpr
        have t := plateau_lower f q (y := j.b + -(δ*j.D) + x)
            (by linarith only [v,(abs_le.mp hx).1])
        have s := plateau_upper f q (y := j.b + -(δ*j.D) + x)
            (by linarith only [k,(abs_le.mp hx).2])
        exact ⟨by linarith only [t],by linarith only [s]⟩)
    have best : conditional p.receiver j.T j.b ≤
            conditional p.receiver j.T (j.b + -(δ*j.D)) := r.best j.T j.b (Or.inr rfl) _
    have ps : 0 ≤ risk p.receiver j.b := integral_nonneg fun _ => sq_nonneg _
    have min : 0.41*j.D ≤ j.b-j.T := q.here.offset.1
    have a' := mul_le_mul_of_nonneg_left min w.le
    have b' := mul_le_mul_of_nonneg_left z w.le
    have mul := mul_nonneg w.le dp.le
    unfold conditional at best
    apply le_of_mul_le_mul_right _ dp
    linarith only [m,best,ps,a',b',mul]

/-! The indifference equation fixes the first-order action offsets. -/

/-- Limiting offset of the right action in units of the interband gap. -/
def alpha : ℝ := 5*Real.sqrt 26 - 25

private theorem alpha_spec : alpha^2 + 50*alpha - 25 = 0 ∧
        0.49509756796392 < alpha ∧ alpha < 0.49509756796393 := by
    have q := Real.sq_sqrt (show (0:ℝ) ≤ 26 by norm_num)
    have n := Real.sqrt_nonneg 26
    unfold alpha
    refine ⟨by linarith only [q],?_,?_⟩ <;> nlinarith only [q,n]

private abbrev step (p : Policy) (a : Chart) (n : ℕ) := band p a false (n+1)

private theorem gap_pos (h : Root p a) (n : ℕ) : 0 < (step p a n).D := by
    have q : Zone (step p a n) := root_zone h false (n+1)
    linarith only [q.here.distance.1]

private theorem offsets (r : Regular p) (h : Root p a) (n : ℕ)
        {C : ℝ} (l : Growth p.receiver C) :
        let j := step p a n
        |j.h - alpha*j.D| ≤ budget C ∧
        (26*(j.a-j.B) - (j.D-j.h))^2 ≤ 2*budget C*j.D := by
    let j := step p a n
    have d : 0 < j.D := gap_pos h n
    have q : Zone j := root_zone h false (n+1)
    obtain ⟨upper,lower⟩ := comparison r h n l
    have err := sq_nonneg (26*(j.a-j.B) - (j.D-j.h))
    have w : |26*j.h^2 - 25*(j.D-j.h)^2| ≤ budget C*j.D :=
        abs_le.mpr ⟨by linarith only [lower,err], upper⟩
    have i : 26*j.h^2 - 25*(j.D-j.h)^2 =
            (j.h - alpha*j.D)*(j.h+(50+alpha)*j.D) := by
        linarith only [congrArg (fun x : ℝ => x*j.D^2) alpha_spec.1]
    have u : j.D ≤ j.h + (50+alpha)*j.D := by
        have a := mul_le_mul_of_nonneg_right alpha_spec.2.1.le d.le
        linarith only [a,q.here.offset.1,d]
    rw [i,abs_mul] at w
    refine ⟨le_of_mul_le_mul_right ((mul_le_mul_of_nonneg_left
        (u.trans (le_abs_self _)) (abs_nonneg _)).trans w) d, ?_⟩
    linarith only [upper,lower]

/-! The logarithmic odds of two successive bands determine their relative
widths. The error here is uniform in the index of the later cut. -/

private def ratio (j : Triple) := j.D / j.T

private def switch (j : Triple) := j.h / j.D

private def previous (j : Triple) := j.S / j.T

private def balance (j : Triple) := 1 - 25 * ratio j ^ 2 - previous j ^ 2

private theorem index_zone (h : Root p a) (n : ℕ) : Zone (step p a n) := root_zone h false (n+1)

private theorem ratio_range (q : Zone j) : ratio j ∈ Icc (1/15 : ℝ) (1/4) := by
    have d : 0 < j.T := by linarith only [q.level]
    exact ⟨(le_div_iff₀ d).mpr (by linarith only [q.here.scale.2]),
        (div_le_iff₀ d).mpr (by linarith only [q.here.scale.1])⟩

private theorem scaled_log (q : Zone j) (hs : 40 ≤ j.S) :
        |balance j| ≤ 50 * (j.c/j.D + 1/j.D) := by
    have d : 1 ≤ j.D := by linarith only [q.here.distance.1]
    have dp : 0 < j.D := by linarith only [d]
    have s : 0 < j.S := by linarith only [hs]
    have t : 0 < j.T := by linarith only [q.level]
    have a : 5.2 ≤ j.T-j.S := by linarith only [q.here.step.1,d,q.here.distance.1]
    have b : (j.T-j.S)/j.S ≤ 1 :=
        (div_le_iff₀ s).mpr (by linarith only [hs,q.here.step.2,q.here.distance.2])
    have lo := lower_log hs a
    have hi := upper_log s (show j.S < j.T by linarith only [a])
    rw [crossing_id dp] at lo hi
    unfold exponent at lo hi
    have c : 0 ≤ j.c := by linarith only [q.here.cross.1]
    have e : |j.T^2 - 25*j.D^2 - j.S^2| ≤ 50 * (j.c+1)*j.D := by
        have r := mul_nonneg c dp.le
        exact abs_le.mpr ⟨by linarith only [lo,hi,b,d,r], by linarith only [lo,d,r]⟩
    have u : j.D^2 ≤ j.T^2 :=
        pow_le_pow_left₀ dp.le (by linarith only [d,q.here.scale.1]) 2
    have v : balance j = (j.T^2 - 25*j.D^2 - j.S^2)/j.T^2 := by
        unfold balance ratio previous
        field_simp
    rw [v,abs_div,abs_of_pos (sq_pos_of_pos t)]
    apply le_trans (div_le_div_of_nonneg_right e (sq_nonneg _))
    apply (div_le_div_of_nonneg_left (by positivity) (sq_pos_of_pos dp) u).trans
    apply le_of_eq
    field_simp

private theorem relation {k : Triple} (q : Zone j) (w : Zone k)
        (s : k.T = j.S) (b : k.b = j.B) :
        previous j * (1 + switch k * ratio k) = 1 - (1 - switch j)*ratio j := by
    have a₀ : 0 < j.T := by linarith only [q.level]
    have a₁ : 0 < k.T := by linarith only [w.level]
    have a₂ : 0 < j.D := by linarith only [q.here.distance.1]
    have a₃ : 0 < k.D := by linarith only [w.here.distance.1]
    unfold previous ratio switch
    field_simp
    unfold Triple.D Triple.h
    rw [s,b]
    ring

private def rule (x y : ℝ) :=
    (1 - 25*x^2)*(1+alpha*y)^2 - (1-(1-alpha)*x)^2

/-! The normalized gap has a fixed point on a narrow rational interval. -/

private def window := Icc (1/15 : ℝ) (1/4)

private def closeTo (m : ℝ) := m ∈ Icc (0.0743902634943:ℝ) 0.0743902634945

private theorem within {m : ℝ} (q : closeTo m) : m ∈ window := by
    exact ⟨by linarith only [q.1], by linarith only [q.2]⟩

private theorem fixed : ∃ m, closeTo m ∧ rule m m = 0 := by
    have f : Continuous fun x => rule x x := by unfold rule; fun_prop
    refine intermediate_value_Icc' (by norm_num : (0.0743902634943:ℝ) ≤ 0.0743902634945)
        f.continuousOn ?_
    unfold rule
    constructor <;> linarith only [alpha_spec.1, alpha_spec.2.1, alpha_spec.2.2]

/-! The comparison at a varying offset gives a summable error. The exponent
in the geometric majorant only serves to dominate the quadratic price of a
shrinking observation window. -/

private def decay (n : ℕ) : ℝ := 0.99^n

private theorem decay_bounds (n : ℕ) : 0 < decay n ∧ decay n ≤ 1 :=
    ⟨by unfold decay; positivity, pow_le_one₀ (by norm_num) (by norm_num)⟩

private theorem decay_succ (n : ℕ) : decay (n+1) = decay n * 0.99 := pow_succ _ _

private theorem width (h : Root p a) (n : ℕ) : 1 ≤ (step p a n).D * decay n ^ 4 := by
    have e (i : ℕ) : 15 ≤ (step p a i).T * decay i ^ 4 := by
        induction i with
        | zero =>
            simpa only [decay,pow_zero,one_pow,mul_one] using
                (show 15 ≤ (step p a 0).T by linarith only [(index_zone h 0).level])
        | succ i ih =>
            have z := index_zone h (i+1)
            have g : 1.053 * (step p a i).T ≤ (step p a (i+1)).T := by
                change 1.053 * (step p a (i+1)).S ≤ _
                linarith only [z.here.step.1,z.here.scale.2,z.here.distance.1]
            rw [decay_succ]
            linarith only [ih,mul_le_mul_of_nonneg_right g (pow_nonneg
                (decay_bounds i).1.le 4)]
    linarith only [e n,mul_le_mul_of_nonneg_right (index_zone h n).here.scale.2
        (pow_nonneg (decay_bounds n).1.le 4)]

private theorem scaled_charge (l : Growth p.receiver C) {t : ℝ} (ht : 0 < t) (hu : t ≤ 1) :
        charge C (0.01*t) * t^2 ≤ charge C 0.01 := by
    have pos : 0 ≤ C := by linarith only [l.one]
    have f : 0 ≤ spread C (0.01*t) :=
        le_trans (by norm_num) (spread_bound l (by positivity))
    have e : spread C (0.01*t) * t ≤ spread C 0.01 := by
        unfold spread
        field_simp
        linarith only [hu,mul_le_of_le_one_right pos hu]
    have a := pow_le_pow_left₀ (mul_nonneg f ht.le) e 2
    have b := (mul_le_of_le_one_right (mul_nonneg f ht.le) hu).trans e
    unfold charge
    linarith only [a,b]

private def bound (C : ℝ) := 1000 * budget C

private theorem large_bound (l : Growth p.receiver C) : 650 ≤ budget C := by
    unfold budget
    linarith only [charge_pos l (show (0:ℝ) < 0.01 by norm_num)]

private theorem odds (r : Regular p) (h : Root p a) (l : Growth p.receiver C) (n : ℕ) :
        let j := step p a n
        |balance j| ≤ bound C * decay n := by
    let j := step p a n
    let t := decay n
    have q := index_zone h n
    obtain ⟨ht,hu⟩ := decay_bounds n
    have dp : 0 < j.D := gap_pos h n
    have w : 1 ≤ j.D*t^4 := width h n
    have b : 1 ≤ j.D*t := w.trans (mul_le_mul_of_nonneg_left
        (pow_le_of_le_one ht.le hu (by decide)) dp.le)
    have bt : 650 * t ≤ budget C * t :=
        mul_le_mul_of_nonneg_right (large_bound l) ht.le
    have i : 1/j.D ≤ t := (div_le_iff₀ dp).mpr (by linarith only [b])
    have e : j.c/j.D ≤ 10 * budget C * t := by
        rcases crossing_bound r h (n+1) l (show 0 < 0.01*t by positivity)
            (by linarith only [hu]) with u | u
        · apply (div_le_iff₀ dp).mpr
          linarith only [u,b,mul_le_mul_of_nonneg_right bt dp.le]
        · have z := mul_le_mul_of_nonneg_right u (pow_nonneg ht.le 2)
          have y : j.D*t^3 ≤ 10*budget C := by
              unfold budget
              linarith only [z,scaled_charge l ht hu,
                  charge_pos l (show (0:ℝ) < 0.01 by norm_num)]
          have v : 1 ≤ 10*budget C*t := by
              linarith only [w,mul_le_mul_of_nonneg_right y ht.le]
          exact le_trans ((div_le_iff₀ dp).mpr
              (by linarith only [q.here.cross.2,dp] : j.c ≤ 1*j.D)) v
    have s : 40 ≤ j.S :=
        (le_add_of_nonneg_right (Nat.cast_nonneg _)).trans (h.cut_growth false n).1
    apply (scaled_log q s).trans
    unfold bound
    linarith only [i,e,bt,ht]

private theorem shifted (r : Regular p) (h : Root p a) (l : Growth p.receiver C) (n : ℕ) :
        |switch (step p a n) - alpha| ≤ budget C * decay n := by
    have d := gap_pos h n
    have v : 1 ≤ (step p a n).D * decay n := (width h n).trans
        (mul_le_mul_of_nonneg_left (pow_le_of_le_one (decay_bounds n).1.le
            (decay_bounds n).2 (by decide)) d.le)
    unfold switch
    rw [div_sub' d.ne',abs_div,abs_of_pos d,mul_comm _ alpha]
    apply (div_le_iff₀ d).mpr
    linarith only [(offsets r h n l).1,mul_le_mul_of_nonneg_left v (budget_pos l).le]

/-! The previous cut enters the odds equation with a smaller coefficient
than the present cut. This strict contraction also controls the accumulated
change of scale. -/

private theorem prev_range (q : Zone j) : previous j ∈ Icc (0.5:ℝ) 1 := by
    have d : 0 < j.T := by linarith only [q.level]
    have a := q.here.step
    refine ⟨(le_div_iff₀ d).mpr ?_,(div_le_iff₀ d).mpr ?_⟩ <;>
        linarith only [a.1,a.2,q.here.distance.1,q.here.distance.2]

private theorem alpha_unit : alpha ∈ Icc (0:ℝ) 1 :=
    ⟨by linarith only [alpha_spec.2.1],by linarith only [alpha_spec.2.2]⟩

private theorem unit_mul (t : ℝ) (h : x ∈ Icc (0:ℝ) 1) : |t*x| ≤ |t| := by
    rw [abs_mul,abs_of_nonneg h.1]
    exact mul_le_of_le_one_right (abs_nonneg _) h.2

private def residual (s x y : ℝ) := s*(1+alpha*y) - (1-(1-alpha)*x)

private theorem residual_bound {k : Triple} (q : Zone j) (w : Zone k)
        (s : k.T = j.S) (b : k.b = j.B) :
        |residual (previous j) (ratio j) (ratio k)| ≤
            |switch k - alpha| + |switch j - alpha| := by
    have e := relation q w s b
    have v : previous j ∈ Icc (0:ℝ) 1 :=
        ⟨by linarith only [(prev_range q).1],(prev_range q).2⟩
    have t {x : Triple} (a : Zone x) : ratio x ∈ Icc (0:ℝ) 1 :=
        ⟨by linarith only [(ratio_range a).1], by linarith only [(ratio_range a).2]⟩
    have u : residual (previous j) (ratio j) (ratio k) =
            (switch j - alpha)*ratio j - (switch k - alpha)*ratio k*previous j := by
        unfold residual
        linarith only [e]
    rw [u, add_comm]
    exact (abs_sub _ _).trans (add_le_add (unit_mul _ (t q))
        ((unit_mul _ v).trans (unit_mul _ (t w))))

private theorem rule_bound (q : Zone j) (hy : y ∈ window) :
        |rule (ratio j) y| ≤ 4 * |balance j| +
            4 * |residual (previous j) (ratio j) y| := by
    have a := prev_range q
    have b := ratio_range q
    have c : 0 ≤ alpha := alpha_unit.1
    have d : 0 ≤ 1-alpha := sub_nonneg.mpr alpha_unit.2
    have e : 1 + alpha*y ∈ Icc (0:ℝ) 2 := by
        have pos : 0 ≤ y := by linarith only [hy.1]
        refine ⟨by positivity,?_⟩
        linarith only [mul_le_of_le_one_left pos alpha_unit.2,hy.2]
    have i : 0 ≤ previous j := by linarith only [a.1]
    have m : 0 ≤ ratio j := by linarith only [b.1]
    let w := previous j*(1+alpha*y) + (1-(1-alpha)*ratio j)
    have u : |w| ≤ 4 := by
        have v := mul_nonneg i e.1
        have t := mul_le_of_le_one_left e.1 a.2
        have l := mul_le_of_le_one_left m (show 1-alpha ≤ 1 by linarith only [c])
        unfold w
        exact abs_le.mpr ⟨by linarith only [v,l,b.2],
            by linarith only [t,e.2,mul_nonneg d m]⟩
    have o : rule (ratio j) y =
            balance j*(1+alpha*y)^2 + residual (previous j) (ratio j) y*w := by
        unfold balance residual rule w
        ring
    have t : |(1+alpha*y)^2| ≤ 4 := by
        rw [abs_of_nonneg (sq_nonneg _)]
        exact (pow_le_pow_left₀ e.1 e.2 2).trans (by norm_num)
    rw [o]
    apply (abs_add_le _ _).trans
    rw [abs_mul,abs_mul]
    linarith only [mul_le_mul_of_nonneg_left u (abs_nonneg
        (residual (previous j) (ratio j) y)),mul_le_mul_of_nonneg_left t (abs_nonneg (balance j))]

private theorem stable {m : ℝ} (q : closeTo m) (v : rule m m = 0)
        (hx : x ∈ window) (hy : y ∈ window) :
        2 * |x-m| ≤ |y-m| + |rule x y| := by
    have hm := within q
    have a : 0.49 ≤ alpha := by linarith only [alpha_spec.2.1]
    have b : alpha ≤ 0.50 := by linarith only [alpha_spec.2.2]
    have k : 0 ≤ alpha := by linarith only [a]
    have z : 0 ≤ y := by linarith only [hy.1]
    have n : 0 ≤ m := by linarith only [hm.1]
    let left := 25*(x+m)*(1+alpha*y)^2 + (1-alpha)^2*(x+m)-2*(1-alpha)
    let right := alpha*(2+alpha*(y+m))*(1-25*m^2)
    have l : 2.3 ≤ left := by
        have r : 0 ≤ x+m := by linarith only [hx.1,hm.1]
        have i : 1 ≤ (1+alpha*y)^2 :=
            one_le_pow₀ (le_add_of_nonneg_right (mul_nonneg k z))
        have t := le_mul_of_one_le_right r i
        unfold left
        linarith only [t,hx.1,hm.1,a,mul_nonneg (sq_nonneg (1-alpha)) r]
    have r : |right| ≤ 1.15 := by
        have s : 0 ≤ 1-25*m^2 := by nlinarith only [q.1,q.2]
        have h : alpha*(y+m) ≤ 0.25 :=
            (mul_le_mul b (show y+m ≤ 0.5 by linarith only [hy.2,hm.2])
                (by positivity) (by norm_num)).trans (by norm_num)
        have t : alpha*(2+alpha*(y+m)) ≤ 1.15 :=
            (mul_le_mul b (show 2+alpha*(y+m) ≤ 2.25 by linarith only [h])
                (by positivity) (by norm_num)).trans (by norm_num)
        unfold right
        rw [abs_of_nonneg (by positivity)]
        exact (mul_le_of_le_one_right (by positivity) (by nlinarith only [sq_nonneg m])).trans t
    have e : (x-m)*left = (y-m)*right - rule x y := by
        unfold left right
        unfold rule at v ⊢
        linarith only [v]
    have g := (congrArg (fun t : ℝ => |t|) e).trans_le (abs_sub _ _)
    rw [abs_mul,abs_mul,abs_of_pos (show 0 < left by linarith only [l])] at g
    linarith only [g,mul_le_mul_of_nonneg_left l (abs_nonneg (x-m)),
        mul_le_mul_of_nonneg_left r (abs_nonneg (y-m)),abs_nonneg (rule x y)]

private theorem normalized (r : Regular p) (h : Root p a) {C m : ℝ} (l : Growth p.receiver C)
        (q : closeTo m) (v : rule m m = 0) (n : ℕ) :
        |ratio (step p a n) - m| ≤ 10 * bound C * decay n := by
    induction n with
    | zero =>
        have e := ratio_range (index_zone h 0)
        have b := large_bound l
        unfold bound decay
        rw [pow_zero,mul_one]
        exact abs_le.mpr ⟨by linarith only [q.2,e.1,b],by linarith only [q.1,e.2,b]⟩
    | succ n ih =>
        have j := index_zone h (n+1)
        have k := index_zone h n
        have f := stable q v (ratio_range j) (ratio_range k)
        have b := rule_bound j (ratio_range k)
        have a := residual_bound j k rfl rfl
        have d := odds r h l (n+1)
        have i := shifted r h l (n+1)
        have y := shifted r h l n
        rw [decay_succ] at d i ⊢
        unfold bound at d ih ⊢
        linarith only [f,b,a,d,i,y,ih,mul_pos (budget_pos l) (decay_bounds n).1]

/-! Relative errors are summable even for the cut locations. -/

/-- Ratio of consecutive limiting cut locations. -/
private def stretch (m : ℝ) := (1+alpha*m)/(1-(1-alpha)*m)

/-- Limiting jump height in units of the switching input. -/
private def fraction (m : ℝ) := (25+alpha)*m/26

private theorem slopes {m : ℝ} (q : closeTo m) :
        stretch m ∈ Ioo (1.077293389681:ℝ) 1.077293389682 ∧
        fraction m ∈ Ioo (0.072945654842:ℝ) 0.072945654843 := by
    have h : 0 ≤ m := by linarith only [q.1]
    have k := mul_le_mul alpha_spec.2.1.le q.1 (by norm_num) alpha_unit.1
    have l := mul_le_mul alpha_spec.2.2.le q.2 h (by norm_num)
    have d : 0 < 1-(1-alpha)*m := by linarith only [q.2,k]
    unfold stretch fraction
    refine ⟨⟨(lt_div_iff₀ d).mpr ?_,(div_lt_iff₀ d).mpr ?_⟩,?_,?_⟩ <;>
        linarith only [k,l,q.1,q.2]

private theorem positive_stretch {m : ℝ} (q : closeTo m) : 0 < stretch m := by
    linarith only [(slopes q).1.1]

private theorem scale_id {m : ℝ} (q : closeTo m) :
        (stretch m)⁻¹*(1+alpha*m) = 1-(1-alpha)*m := by
    have p : 0 ≤ m := by linarith only [q.1]
    have k := alpha_unit.1
    unfold stretch
    rw [inv_div,div_mul_cancel₀ _ (show 1+alpha*m ≠ 0 by positivity)]

private theorem perturbed {s m : ℝ} (hs : s ∈ Icc (0.5:ℝ) 1) (q : closeTo m) (x y : ℝ) :
        |s - (stretch m)⁻¹| ≤ |residual s x y| + |x-m| + |y-m| := by
    have h : 1 ≤ 1+alpha*m :=
        le_add_of_nonneg_right (mul_nonneg alpha_unit.1 (by linarith only [q.1]))
    have e : (s - (stretch m)⁻¹)*(1+alpha*m) =
            residual s x y - (x-m)*(1-alpha) - (y-m)*alpha*s := by
        unfold residual
        linarith only [scale_id q]
    have t := le_mul_of_one_le_right (abs_nonneg (s - (stretch m)⁻¹)) h
    have i : 1-alpha ∈ Icc (0:ℝ) 1 :=
        ⟨sub_nonneg.mpr alpha_unit.2,by linarith only [alpha_unit.1]⟩
    have j : s ∈ Icc (0:ℝ) 1 := ⟨by linarith only [hs.1],hs.2⟩
    apply t.trans
    conv_lhs => rhs; rw [← abs_of_pos (zero_lt_one.trans_le h)]
    rw [← abs_mul,e]
    apply (abs_sub _ _).trans
    exact add_le_add ((abs_sub _ _).trans
        (add_le_add le_rfl (unit_mul _ i))) ((unit_mul _ j).trans (unit_mul _ alpha_unit))

private theorem successive (r : Regular p) (h : Root p a) {C m : ℝ} (l : Growth p.receiver C)
        (q : closeTo m) (v : rule m m = 0) (n : ℕ) :
        |previous (step p a (n+1)) - (stretch m)⁻¹| ≤ 21 * bound C * decay n := by
    have j := index_zone h (n+1)
    have k := index_zone h n
    have g := perturbed (prev_range j) q (ratio (step p a (n+1))) (ratio (step p a n))
    have i := normalized r h l q v (n+1)
    have z := normalized r h l q v n
    have a := residual_bound j k rfl rfl
    have t := shifted r h l (n+1)
    have u := shifted r h l n
    rw [decay_succ] at i t
    unfold bound at i z ⊢
    linarith only [i,a,t,u,g,z,mul_pos (budget_pos l) (decay_bounds n).1]

private theorem log_lip (hx : 0.5 ≤ x) (hy : 0.5 ≤ y) :
        |Real.log x - Real.log y| ≤ 2 * |x-y| := by
    have upper {a b : ℝ} (ha : 0.5 ≤ a) (hb : 0.5 ≤ b) :
            Real.log a - Real.log b ≤ 2 * |a-b| := by
        have i : 0 < a := by linarith only [ha]
        have j : 0 < b := by linarith only [hb]
        rw [← Real.log_div i.ne' j.ne']
        apply (Real.log_le_sub_one_of_pos (div_pos i j)).trans
        apply sub_le_iff_le_add.mpr
        apply (div_le_iff₀ j).mpr
        linarith only [le_abs_self (a-b),mul_le_mul_of_nonneg_left hb (abs_nonneg (a-b))]
    have t := upper hy hx
    rw [abs_sub_comm y x] at t
    exact abs_le.mpr ⟨by linarith only [t],upper hx hy⟩

private theorem asymptotic (r : Regular p) (h : Root p a)
        {m : ℝ} (q : closeTo m) (v : rule m m = 0) :
        ∃ c : ℝ, 0 < c ∧
            Tendsto (fun n => (step p a n).T / stretch m ^ n) atTop (𝓝 c) := by
    obtain ⟨C,l⟩ := growth_bound h.equations
    have d := positive_stretch q
    have e : 0.5 ≤ (stretch m)⁻¹ := by
        rw [← one_div]
        exact (le_div_iff₀ d).mpr (by linarith only [(slopes q).1.2])
    let t (n : ℕ) := (step p a n).T
    have pos (n : ℕ) : 0 < t n := by
        unfold t
        linarith only [(index_zone h n).level]
    let f (n : ℕ) := Real.log (t n / stretch m ^ n)
    have seq : CauchySeq f := by
        apply cauchySeq_of_le_geometric 0.99 (42 * bound C) (by norm_num)
        intro n
        have lip := log_lip (prev_range (index_zone h (n+1))).1 e
        have id : f n - f (n+1) =
                Real.log (previous (step p a (n+1))) - Real.log (stretch m)⁻¹ := by
            change Real.log (t n / stretch m ^ n) - Real.log (t (n+1) / stretch m ^ (n+1)) =
                Real.log (t n / t (n+1)) - _
            rw [Real.log_div (pos n).ne' (pow_ne_zero _ d.ne'),
                Real.log_div (pos (n+1)).ne' (pow_ne_zero _ d.ne'),
                Real.log_div (pos n).ne' (pos (n+1)).ne',Real.log_inv,
                Real.log_pow,Real.log_pow]
            push_cast
            ring
        rw [Real.dist_eq,id]
        apply lip.trans
        change _ ≤ 42 * bound C * decay n
        linarith only [successive r h l q v n]
    obtain ⟨c,hc⟩ := cauchySeq_tendsto_of_complete seq
    refine ⟨Real.exp c,Real.exp_pos _,?_⟩
    apply hc.rexp.congr'
    filter_upwards with n
    exact Real.exp_log (div_pos (pos n) (pow_pos d n))

/-! Limiting spacing and jump height. -/

private theorem of_decay {s : ℕ → ℝ} {C m : ℝ} (h : ∀ n, |s n - m| ≤ C * decay n) :
        Tendsto s atTop (𝓝 m) := by
    have t := (tendsto_pow_atTop_nhds_zero_of_lt_one
        (show (0:ℝ) ≤ 0.99 by norm_num) (by norm_num)).const_mul C
    rw [mul_zero] at t
    exact tendsto_iff_dist_tendsto_zero.mpr
        (tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds t
            (fun _ => dist_nonneg) (fun n => by rw [Real.dist_eq]; exact h n))

private theorem outgoing (r : Regular p) (h : Root p a) :
        Tendsto (fun n => (step p a n).h / (step p a n).D) atTop (𝓝 alpha) := by
    obtain ⟨C,l⟩ := growth_bound h.equations
    exact of_decay (shifted r h l)

private theorem increasing_gap (h : Root p a) :
        Tendsto (fun n => (step p a n).D) atTop atTop := by
    refine tendsto_atTop.2 fun w => ?_
    filter_upwards [tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop (15*w))]
        with n hn
    have q : Zone (step p a n) := root_zone h false (n+1)
    have k : 40 + ((n+1:ℕ):ℝ) ≤ (step p a n).T := (h.cut_growth false (n+1)).1
    push_cast at k
    linarith only [hn,k,q.here.scale.2]

private theorem rise (r : Regular p) (h : Root p a) :
        Tendsto (fun n => ((step p a n).a - (step p a n).B) / (step p a n).D)
            atTop (𝓝 ((1-alpha)/26)) := by
    obtain ⟨C,l⟩ := growth_bound h.equations
    let v (n : ℕ) := 26*((step p a n).a-(step p a n).B) -
        ((step p a n).D-(step p a n).h)
    have b : Tendsto (fun n => v n / (step p a n).D) atTop (𝓝 0) := by
        apply tendsto_iff_dist_tendsto_zero.mpr
        have a₁ := ((increasing_gap h).const_div_atTop (2*budget C)).sqrt
        rw [Real.sqrt_zero] at a₁
        refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds a₁
            (fun _ => dist_nonneg) (fun n => ?_)
        have d := gap_pos h n
        dsimp only
        rw [Real.dist_eq,sub_zero]
        apply (Real.le_sqrt (abs_nonneg _) (div_nonneg
            (mul_pos (by norm_num) (budget_pos l)).le d.le)).mpr
        rw [sq_abs, div_pow, sq (step p a n).D, div_le_div_iff₀ (mul_pos d d) d]
        have t : (v n)^2 ≤ 2*budget C*(step p a n).D := (offsets r h n l).2
        linarith only [mul_le_mul_of_nonneg_right t d.le]
    have e := ((b.add (tendsto_const_nhds (x := 1))).sub (outgoing r h)).div_const 26
    rw [zero_add] at e
    apply e.congr'
    filter_upwards with n
    dsimp [v]
    have d := gap_pos h n
    field_simp
    ring

private theorem height (r : Regular p) (h : Root p a)
        {m : ℝ} (q : closeTo m) (v : rule m m = 0) :
        Tendsto (fun n => ((step p a n).b - (step p a n).a) / (step p a n).T)
            atTop (𝓝 (fraction m)) := by
    obtain ⟨C,l⟩ := growth_bound h.equations
    have t : Tendsto (fun n => ratio (step p a n)) atTop (𝓝 m) :=
        of_decay (normalized r h l q v)
    have e : fraction m = (1 - (1-alpha)/26)*m := by unfold fraction; ring
    rw [e]
    apply (((tendsto_const_nhds (x := (1:ℝ))).sub (rise r h)).mul t).congr'
    filter_upwards with n
    have b := gap_pos h n
    have k : 0 < (step p a n).T := by linarith only [(index_zone h n).level]
    dsimp only [ratio]
    field_simp
    unfold Triple.D
    ring

private theorem cubic {m : ℝ} (q : closeTo m) (v : rule m m = 0) :
        let ρ := stretch m
        25*ρ^2*(ρ-1) = (ρ+1)*((1-alpha)*ρ+alpha)^2 := by
    let ρ := stretch m
    have d : 0 < ρ := positive_stretch q
    have f : ρ⁻¹*(1+alpha*m) = 1-(1-alpha)*m := scale_id q
    have g : ρ*(1-(1-alpha)*m) = 1+alpha*m := by
        rw [← f,← mul_assoc,mul_inv_cancel₀ d.ne',one_mul]
    have e : m*((1-alpha)*ρ+alpha) = ρ-1 := by linarith only [g]
    have u : (1-25*m^2)*ρ^2 = 1 := by
        have pos : 0 < 1-(1-alpha)*m := by
            have k := mul_le_of_le_one_left (show 0 ≤ m by linarith only [q.1])
                (show 1-alpha ≤ 1 by linarith only [alpha_unit.1])
            linarith only [k,q.2]
        apply mul_right_cancel₀ (pow_ne_zero 2 pos.ne' : (1-(1-alpha)*m)^2 ≠ 0)
        rw [mul_assoc,← mul_pow,g,one_mul]
        exact sub_eq_zero.mp v
    have t : ρ - 1 ≠ 0 := sub_ne_zero.mpr (by
        unfold ρ
        linarith only [(slopes q).1.1])
    apply mul_right_cancel₀ t
    calc
        25*ρ^2*(ρ-1)*(ρ-1) = 25*ρ^2*(m*((1-alpha)*ρ+alpha))^2 := by
            rw [e]; ring
        _ = (ρ+1)*((1-alpha)*ρ+alpha)^2*(ρ-1) := by
            linarith only [congrArg (fun x : ℝ => x*((1-alpha)*ρ+alpha)^2) u]

/-! The two limits apply to the full sequence, including the finitely many
initial switches outside the tail regime. -/

/-- The constants governing the distant jumps. The ratio solves a cubic and
the height is measured relative to the input at the jump. -/
def Spacing (T : ℕ → ℝ) (ρ θ : ℝ) : Prop :=
    ρ ∈ Ioo (1.077293389681:ℝ) 1.077293389682 ∧
    θ ∈ Ioo (0.072945654842:ℝ) 0.072945654843 ∧
    25*ρ^2*(ρ-1) = (ρ+1)*((1-alpha)*ρ+alpha)^2 ∧
    θ = (25+alpha)/26 * ((ρ-1)/((1-alpha)*ρ+alpha)) ∧
    (∃ c : ℝ, 0 < c ∧ Tendsto (fun n => T n / ρ^n) atTop (𝓝 c)) ∧
    Tendsto (fun n => T (n+1) / T n) atTop (𝓝 ρ)

private theorem amplitude {m : ℝ} (q : closeTo m) :
        fraction m = (25+alpha)/26 * ((stretch m-1)/((1-alpha)*stretch m+alpha)) := by
    have e := scale_id q
    have p := positive_stretch q
    have z : 0 < (1-alpha)*stretch m+alpha :=
        add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr alpha_unit.2) p.le)
            (by linarith only [alpha_spec.2.1])
    have h := congrArg (fun b : ℝ => stretch m*b) e
    dsimp only at h
    rw [← mul_assoc,mul_inv_cancel₀ p.ne',one_mul] at h
    have t : (stretch m-1)/((1-alpha)*stretch m+alpha) = m :=
        (div_eq_iff z.ne').mpr (by linarith only [h])
    rw [t]
    unfold fraction
    ring

private theorem quotient {T : ℕ → ℝ} {ρ c : ℝ} (hp : 0 < ρ) (hc : 0 < c)
        (h : Tendsto (fun n => T n / ρ^n) atTop (𝓝 c)) :
        Tendsto (fun n => T (n+1) / T n) atTop (𝓝 ρ) := by
    have e := ((h.comp (tendsto_add_atTop_nat 1)).div h hc.ne').mul_const ρ
    rw [div_self hc.ne',one_mul] at e
    apply e.congr'
    filter_upwards [h.eventually (lt_mem_nhds hc)] with n hn
    have v : 0 < T n := by simpa using (lt_div_iff₀ (pow_pos hp n)).mp hn
    change T (n+1) / ρ^(n+1) / (T n / ρ^n) * ρ = _
    rw [pow_succ]
    field_simp

/-- Asymptotic law derived only from stationarity, optimal actions at ties
and membership in the tail region. -/
theorem spacing (r : Regular p) (h : Root p a)
        (T : ℕ → ℝ) (tail : ∀ n, T (n+6) = a.cut false (n+1)) :
        ∃ ρ θ, Spacing T ρ θ ∧
            Tendsto (fun n => (Function.rightLim p.signal (T n) -
                Function.leftLim p.signal (T n)) / T n) atTop (𝓝 θ) := by
    obtain ⟨m,q,v⟩ := fixed
    obtain ⟨c,hc,t⟩ := asymptotic r h q v
    have hp := positive_stretch q
    have s : Tendsto (fun n => T n / stretch m ^ n) atTop (𝓝 (c / stretch m ^ 6)) := by
        apply (tendsto_add_atTop_iff_nat 6).mp
        apply (t.div_const (stretch m ^ 6)).congr'
        filter_upwards with n
        rw [tail,pow_add]
        change (step p a n).T / stretch m ^ n / stretch m ^ 6 =
            (step p a n).T / (stretch m ^ n * stretch m ^ 6)
        field_simp
    have k := div_pos hc (pow_pos hp 6)
    refine ⟨stretch m,fraction m,
        ⟨(slopes q).1,(slopes q).2,cubic q v,amplitude q,⟨_,k,s⟩,quotient hp k s⟩,?_⟩
    apply (tendsto_add_atTop_iff_nat 6).mp
    apply (height r h q v).congr'
    filter_upwards with n
    rw [tail]
    rfl

end
end Witsenhausen.Anchor.Discharge.Asymptotic

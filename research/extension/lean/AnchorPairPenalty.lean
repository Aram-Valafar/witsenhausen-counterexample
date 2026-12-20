import AnchorBudget

/-! Likelihood transfer from the density test and the separation of
two single-action posterior means. All numeric tests involve one or
two scalar actions at a time. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Past

variable {P : Past} {a b u v y : ℝ}

def K (r : ℝ) := 0.37*r^2*Real.exp (-(r^2)/8) / Real.sqrt (1+r^2/4)
def Q (r : ℝ) := 0.61*r^2*Real.exp (-(r^2)/4)

theorem K_even (r : ℝ) : K (-r) = K r := by simp only [K,neg_sq]
theorem Q_even (r : ℝ) : Q (-r) = Q r := by simp only [Q,neg_sq]

theorem K_nn (r : ℝ) : 0 ≤ K r := by unfold K; positivity
theorem Q_nn (r : ℝ) : 0 ≤ Q r := by unfold Q; positivity

def rate (r w : ℝ) : ℝ := if w < r/2-1 then 0 else if w < r/2 then 0.94 else 0.99991

def solo (r w : ℝ) := phi w*phi (w-r)/(phi w+phi (w-r))*(r*rate r w)^2
def both (r w : ℝ) := phi w*phi (w-r)/phi 0*(r*rate r w)^2

/-- Relative to the earlier density at u-1.8. Here w = y-u and
x is the displacement of a test action between the two endpoints. -/
structure Sensitivity (r w x : ℝ) : Prop where
    limits : ∃ k v : ℝ, 0 ≤ k ∧ 0 ≤ v ∧ k ≤ 1 ∧
        0 ≤ 1-v*max (x-w) 0 ∧ rate r w ≤ (1-k)*(1-v*max (x-w) 0) ∧
        ∀ d : ℝ, 6 ≤ d →
            phi 1.8*phi (w+d) ≤ k*phi (w-x)*phi (d-1.8) ∧
            phi 1.8*((x+d)*phi (w+d)) ≤ v*phi (w-x)*phi (d-1.8)

structure PenaltyCells : Prop where
    bounds : ∀ r w x : ℝ, 0 ≤ r → r/2-1 ≤ w → x ∈ Icc 0 r → Sensitivity r w x
    solo : ∀ r : ℝ, 0 ≤ r → ENNReal.ofReal (K r) ≤
        ∫⁻ w, ENNReal.ofReal (Past.solo r w)
    both : ∀ r : ℝ, 0 ≤ r → ENNReal.ofReal (Q r) ≤
        ∫⁻ w, ENNReal.ofReal (Past.both r w)

theorem Clear.transfer (c : P.Clear u) (j : P.Behind a) {f : ℝ → ℝ} {v : ℝ}
        (i : Integrable f P.old.μ) (p : 0 ≤ v)
        (h : ∀ x ≤ a, phi 1.8*f x ≤ v*phi (u-1.8-x)) :
        (∫ x, f x ∂P.old.μ) ≤ P.mass*v := by
    have y := integral_mono_ae (i.const_mul (phi 1.8)) ((P.old.den_int (u-1.8)).const_mul v)
        (Eventually.mono j h)
    rw [integral_const_mul,integral_const_mul] at y
    apply le_of_mul_le_mul_left _ (phi_pos 1.8)
    exact y.trans ((mul_le_mul_of_nonneg_left c p).trans_eq (by ring))

theorem Ready.sensitivity (j : P.Ready a b) (l : b ≤ u) (k : PenaltyCells)
        (r : u ≤ v) (w : (v-u)/2-1 ≤ y-u) {x : ℝ} (e : x ∈ Icc u v) :
        rate (v-u) (y-u) ≤ (1-P.share x y)*(1+(x-P.pred x y)*(y-x)) := by
    have q := j.behind.extend j.gap j.clear l
    obtain ⟨m,n,hm,hn,small,d,c,t⟩ := (k.bounds _ _ (x-u) (sub_nonneg.mpr r) w
        ⟨sub_nonneg.mpr e.1,sub_le_sub_right e.2 _⟩).limits
    have h (z : ℝ) (hz : z ≤ a) := t (u-z) (by linarith only [hz,j.gap,l])
    simp only [sub_sub_sub_cancel_right,sub_add_sub_cancel,
        show ∀ z : ℝ, u-z-1.8 = u-1.8-z by intro z;ring] at h
    have md := q.transfer j.behind (P.old.den_int y)
        (mul_nonneg hm (phi_pos (y-x)).le) (fun z hz => (h z hz).1)
    have i : Integrable (fun z => x*phi (y-z) - z*phi (y-z)) P.old.μ :=
        ((P.old.den_int y).const_mul _).sub (P.old.num_int y)
    have nd := q.transfer j.behind i (mul_nonneg hn (phi_pos (y-x)).le)
        (fun z hz => by rw [← sub_mul];exact (h z hz).2)
    rw [integral_sub ((P.old.den_int _).const_mul _) (P.old.num_int _),integral_const_mul] at nd
    change P.old.den y ≤ _ at md
    change x*P.old.den y-P.old.num y ≤ _ at nd
    rw [← P.old.den_mul] at nd
    have cap : P.mass*phi (y-x) ≤ P.combined x y :=
        le_add_of_nonneg_left (P.old.den_pos _).le
    have p : P.share x y ≤ m := by
        rw [share,div_le_iff₀ (P.positive _ _)]
        exact md.trans ((by ring : P.mass*(m*phi (y-x)) = m*(P.mass*phi (y-x))).le.trans
            (mul_le_mul_of_nonneg_left cap hm))
    have z : x-P.pred x y ∈ Icc 0 n := by
        have t₀ := P.old.predict_le j.behind y
        rw [pred,sub_sub_cancel]
        refine ⟨mul_nonneg (P.share_bounds _ _).1.le
            (by linarith only [l,t₀,j.gap,e.1]),?_⟩
        apply le_of_mul_le_mul_left _ (P.positive x y)
        rw [← mul_assoc,P.weight]
        linarith only [nd,mul_le_mul_of_nonneg_right cap hn]
    rw [sub_sub_sub_cancel_right] at c d
    apply c.trans
    refine mul_le_mul (sub_le_sub_left p _) ?_ d (sub_nonneg.mpr (P.share_bounds _ _).2.le)
    have j₀ := mul_le_mul (le_max_left (x-y) 0) z.2 z.1 (le_max_right _ _)
    linarith only [j₀]

theorem Ready.separate (j : P.Ready a b) (l : b ≤ u) (k : PenaltyCells)
        (r : u ≤ v) (y : ℝ) :
        ((v-u)*rate (v-u) (y-u))^2 ≤ (P.pred v y-P.pred u y)^2 := by
    by_cases w : (v-u)/2-1 ≤ y-u
    · have e (x : ℝ) := P.pred_deriv x y
      have t : rate (v-u) (y-u)*(v-u) ≤ P.pred v y-P.pred u y := by
          apply (convex_Icc u v).mul_sub_le_image_sub_of_le_deriv
              (fun x _ => (e x).continuousAt.continuousWithinAt)
              (fun x _ => (e x).differentiableAt.differentiableWithinAt)
              _ u (left_mem_Icc.mpr r) v (right_mem_Icc.mpr r) r
          intro x hx
          rw [(e x).deriv]
          exact j.sensitivity l k r w (interior_subset hx)
      rw [mul_comm]
      exact pow_le_pow_left₀ (mul_nonneg (by unfold rate; split_ifs <;> norm_num)
          (sub_nonneg.mpr r)) t 2
    · rw [rate,if_pos (lt_of_not_ge w),mul_zero,zero_pow (by decide)]
      exact sq_nonneg _

theorem harmonic {p q x y r : ℝ} (a : 0 < p) (b : 0 < q) :
        p*q/(p+q)*(y-x)^2 ≤ p*(r-x)^2+q*(r-y)^2 := by
    rw [div_mul_eq_mul_div, div_le_iff₀ (add_pos a b)]
    linarith only [sq_nonneg (p*(r-x)+q*(r-y))]

theorem residual_floor (P : Past) (g : ℝ → ℝ) (u y : ℝ) :
        phi (y-u)*(g y-P.pred u y)^2 ≤ P.residual g u y := by
    unfold residual
    rw [intensity_eq]
    exact mul_le_mul_of_nonneg_right (le_add_of_nonneg_left
        (div_pos (P.old.den_pos _) P.pos).le) (sq_nonneg _)

theorem Ready.local_cost (j : P.Ready a b) (l : b ≤ u) (r : u ≤ v) (k : PenaltyCells)
        {g : ℝ → ℝ} (m : Moderate g) (i : Integrable (P.retained g) volume) :
        K (v-u) ≤ P.R g u+P.R g v := by
    rw [R,R,← integral_add (P.residual_int m i u) (P.residual_int m i v)]
    have n (x : ℝ) := add_nonneg (P.residual_nn g u x) (P.residual_nn g v x)
    apply (ENNReal.ofReal_le_ofReal_iff (integral_nonneg n)).mp
    rw [ofReal_integral_eq_lintegral_ofReal
        (show Integrable (fun y => P.residual g u y+P.residual g v y) volume from
            (P.residual_int m i u).add (P.residual_int m i v)) (.of_forall n)]
    apply (k.solo _ (sub_nonneg.mpr r)).trans
    rw [← lintegral_sub_right_eq_self (fun w => ENNReal.ofReal (solo (v-u) w)) u]
    apply lintegral_mono
    intro y
    apply ENNReal.ofReal_le_ofReal
    unfold solo
    rw [sub_sub_sub_cancel_right]
    exact (mul_le_mul_of_nonneg_left (j.separate l k r y)
        (div_pos (mul_pos (phi_pos _) (phi_pos _)) (add_pos (phi_pos _) (phi_pos _))).le).trans
        ((harmonic (phi_pos _) (phi_pos _)).trans
            (add_le_add (P.residual_floor g u y) (P.residual_floor g v y)))

theorem Ready.local_pair (j : P.Ready a b) (l : b ≤ u) (e : b ≤ v) (k : PenaltyCells)
        {g : ℝ → ℝ} (m : Moderate g) (i : Integrable (P.retained g) volume) :
        K (u-v) ≤ P.R g u+P.R g v := by
    rcases le_total v u with r|r
    · rw [add_comm]
      exact j.local_cost e r k m i
    rw [← K_even,neg_sub]
    exact j.local_cost l r k m i

def pairLoss (P : Past) (u v y : ℝ) :=
    phi (y-u)*phi (y-v)/phi 0*(P.pred v y-P.pred u y)^2

theorem pairLoss_nn (P : Past) (u v y : ℝ) : 0 ≤ P.pairLoss u v y :=
    mul_nonneg (div_pos (mul_pos (phi_pos _) (phi_pos _)) (phi_pos _)).le (sq_nonneg _)

theorem Ready.ordered_pair (j : P.Ready a b) (l : b ≤ u) (r : u ≤ v) (k : PenaltyCells) :
        ENNReal.ofReal (Q (v-u)) ≤ ∫⁻ y, ENNReal.ofReal (P.pairLoss u v y) := by
    apply (k.both _ (sub_nonneg.mpr r)).trans
    rw [← lintegral_sub_right_eq_self (fun w => ENNReal.ofReal (both (v-u) w)) u]
    apply lintegral_mono
    intro y
    apply ENNReal.ofReal_le_ofReal
    unfold both pairLoss
    rw [sub_sub_sub_cancel_right]
    exact mul_le_mul_of_nonneg_left (j.separate l k r y)
        (div_pos (mul_pos (phi_pos _) (phi_pos _)) (phi_pos _)).le

theorem Ready.pairs (j : P.Ready a b) (l : b ≤ u) (e : b ≤ v) (k : PenaltyCells) :
        ENNReal.ofReal (Q (u-v)) ≤ ∫⁻ y, ENNReal.ofReal (P.pairLoss u v y) := by
    rcases le_total v u with r|r
    · refine (j.ordered_pair e r k).trans_eq (lintegral_congr fun y => ?_)
      rw [pairLoss,pairLoss,mul_comm (phi _),sub_sq_comm]
    rw [← Q_even,neg_sub]
    exact j.ordered_pair l r k

end Past

end

end Witsenhausen.Anchor

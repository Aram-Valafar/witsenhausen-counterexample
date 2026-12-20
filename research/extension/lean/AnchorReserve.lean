import AnchorHinges

/-! The curvature bound and grid interpolation for the variance reserve. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

def logCost (r : ℝ) := Real.log (Real.cosh (r/4))

theorem logCost_nn (r : ℝ) : 0 ≤ logCost r := Real.log_nonneg (Real.one_le_cosh _)

theorem logCost_abs (r : ℝ) : logCost |r| = logCost r := by
    rcases le_total 0 r with h|h
    · rw [abs_of_nonneg h]
    simp only [abs_of_nonpos h,logCost,neg_div,Real.cosh_neg]

theorem fixed_distance (x y : ℝ) :
        4*logCost (x-y) ≤ Past.remainder x + Past.remainder y := by
    have h := Real.add_one_le_exp (logCost (x-y)-(x+y)/4)
    rw [sub_eq_add_neg,Real.exp_add,logCost,Real.exp_log (Real.cosh_pos _),
        Real.cosh_eq,div_mul_eq_mul_div,add_mul,← Real.exp_add,← Real.exp_add,
        show (x-y)/4+ -((x+y)/4) = -y/2 by ring,
        show -((x-y)/4)+ -((x+y)/4) = -x/2 by ring] at h
    unfold Past.remainder logCost
    rw [Real.cosh_eq]
    linarith only [h]

def debit (η r : ℝ) := (0.04-η)*r^2+Past.Q r+0.8*logCost r
def bend (η r : ℝ) := 2*r^2-debit η r
def logSlope (r : ℝ) := Real.sinh (r/4)/Real.cosh (r/4)
def bendSlope (η r : ℝ) := 2*(1.96+η)*r -
    0.61*(2*r-r^3/2)*Real.exp (-(r^2)/4) - 0.2*logSlope r
def bendRate (η r : ℝ) := 2*(1.96+η) -
    0.61*(2-10*(r^2/4)+4*(r^2/4)^2)*Real.exp (-(r^2)/4) -
    0.05/(Real.cosh (r/4))^2

theorem deriv_bend (η r : ℝ) : HasDerivAt (bend η) (bendSlope η r) r := by
    have a := hasDerivAt_id' r
    have s := a.pow 2
    have m := ((s.neg.div_const 4).exp)
    have c := (a.div_const 4).cosh.log (Real.cosh_pos _).ne'
    apply ((s.const_mul 2).sub (((s.const_mul (0.04-η)).add
        ((s.const_mul 0.61).mul m)).add (c.const_mul 0.8))).congr_deriv
    simp only [bendSlope,logSlope, Pi.pow_apply,Pi.neg_apply]
    ring

theorem deriv_bendSlope (η r : ℝ) : HasDerivAt (bendSlope η) (bendRate η r) r := by
    have a := hasDerivAt_id' r
    have m := (((a.pow 2).neg.div_const 4).exp)
    have d := a.div_const 4
    have w : HasDerivAt logSlope (1/4/(Real.cosh (r/4))^2) r := by
        apply (d.sinh.div d.cosh (Real.cosh_pos _).ne').congr_deriv
        congr 1
        linarith only [Real.cosh_sq_sub_sinh_sq (r/4)]
    have p := ((a.const_mul 2).sub ((a.pow 3).div_const 2)).const_mul 0.61
    apply (((a.const_mul (2*(1.96+η))).sub (p.mul m)).sub (w.const_mul 0.2)).congr_deriv
    simp only [bendRate, Pi.pow_apply,Pi.neg_apply,Pi.sub_apply]
    ring

theorem bendRate_nn {η : ℝ} (p : 0 ≤ η) (r : ℝ) : 0 ≤ bendRate η r := by
    let q := r^2/4
    have nn : 0 ≤ q := by unfold q; positivity
    have t := Real.sum_le_exp_of_nonneg nn 4
    norm_num [Finset.sum_range_succ,Nat.factorial] at t
    have a : (2-10*q+4*q^2)*Real.exp (-q) ≤ 4 := by
        rw [Real.exp_neg,← div_eq_mul_inv,div_le_iff₀ (Real.exp_pos _)]
        linarith only [t,nn,sq_nonneg q,mul_nonneg nn (sq_nonneg (q-2))]
    have b : 0.05/(Real.cosh (r/4))^2 ≤ 0.05 := by
        apply div_le_self (by norm_num)
        exact one_le_pow₀ (Real.one_le_cosh _)
    rw [show -q = -(r^2)/4 by unfold q; ring] at a
    unfold q at a
    unfold bendRate
    linarith only [a,b,p]

theorem convex_bend {η : ℝ} (p : 0 ≤ η) : ConvexOn ℝ univ (bend η) := by
    have e : deriv (bend η) = bendSlope η :=
        funext fun x => (deriv_bend η x).deriv
    apply convexOn_of_deriv2_nonneg' convex_univ
        (fun x _ => (deriv_bend _ x).differentiableAt.differentiableWithinAt)
    · rw [e]
      exact fun x _ => (deriv_bendSlope _ x).differentiableAt.differentiableWithinAt
    · intro x _
      change 0 ≤ deriv (deriv (bend η)) x
      rw [e,(deriv_bendSlope _ x).deriv]
      exact bendRate_nn p _

def allowance : ℝ := 4/(8*128^2)

theorem interpolate {η z c : ℝ} (p : 0 ≤ η)
        (node : ∀ i : Fin 4097, 0.08*z*((i.val:ℝ)/128)-debit η (i.val/128) ≤ c)
        {r : ℝ} (u : 0 ≤ r) (v : r ≤ 32) :
        0.08*z*r-debit η r ≤ c+allowance := by
    rcases v.eq_or_lt with e|h
    · subst r
      have m := node ⟨4096,by decide⟩
      have m : 0.08*z*32-debit η 32 ≤ c := by convert m using 1; norm_num
      exact m.trans (le_add_of_nonneg_right (by unfold allowance; positivity))
    let i := ⌊128*r⌋₊
    have a : i < 4096 := (Nat.floor_lt (by positivity)).mpr (by norm_num; linarith)
    let x := (i:ℝ)/128
    let y := ((i:ℝ)+1)/128
    have l : x ≤ r := by unfold x; linarith [Nat.floor_le (by positivity : 0 ≤ 128*r)]
    have w : r < y := by unfold y; linarith [Nat.lt_floor_add_one (128*r)]
    have j : 0.08*z*x-debit η x ≤ c := node ⟨i,by omega⟩
    have k : 0.08*z*y-debit η y ≤ c := by
        simpa only [y,Nat.cast_add,Nat.cast_one] using node ⟨i+1,by omega⟩
    rcases l.eq_or_lt with e|g
    · rw [← e]
      exact j.trans (le_add_of_nonneg_right (by unfold allowance; positivity))
    have b := (convex_bend p).secant_mono_aux1 (mem_univ _) (mem_univ _) g w
    simp only [bend] at b
    have S : 2*(r-x)*(y-r) ≤ allowance := by
        unfold allowance x y
        linarith only [sq_nonneg (2*r-2*((i:ℝ)/128)-1/128)]
    apply le_of_mul_le_mul_left _ (sub_pos.mpr (g.trans w))
    linarith only [b,mul_le_mul_of_nonneg_left j (sub_nonneg.mpr w.le),
        mul_le_mul_of_nonneg_left k (sub_nonneg.mpr g.le),
        mul_le_mul_of_nonneg_left S (sub_nonneg.mpr (g.trans w).le)]

def threshold (η : ℝ) := (0.04-η)*32*12.5
def surcharge (η z : ℝ) := 0.0016/(0.04-η)*rare (threshold η) z

theorem rare_nn (h z : ℝ) : 0 ≤ rare h z := indicator_nonneg (fun _ _ => sq_nonneg _) _

theorem distant {η z r : ℝ} (h : η < 0.04) (v : 32 < r) :
        0.08*z*r-debit η r ≤ surcharge η z := by
    have p := sub_pos.mpr h
    have nn : 0 ≤ r := by linarith
    have e : 0.08*z*r-debit η r ≤ 0.08*z*r-(0.04-η)*r^2 := by
        unfold debit
        linarith only [Past.Q_nn r,logCost_nn r]
    apply e.trans
    unfold surcharge rare
    by_cases a : threshold η < z
    · rw [indicator_of_mem (mem_Ioi.mpr a),div_mul_eq_mul_div,le_div_iff₀ p]
      linarith only [sq_nonneg ((0.04-η)*r-0.04*z)]
    · rw [indicator_of_notMem (mt mem_Ioi.mp a),mul_zero]
      unfold threshold at a
      push Not at a
      linarith only [mul_le_mul_of_nonneg_right a nn,
          mul_le_mul_of_nonneg_left v.le (mul_nonneg p.le nn)]

end Excess

end

end Witsenhausen.Anchor

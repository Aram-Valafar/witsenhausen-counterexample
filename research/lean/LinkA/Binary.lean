import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic

namespace Witsenhausen

noncomputable def likelihood (t z : ℝ) := Real.exp (t*z - t^2/2)
noncomputable def K (t z : ℝ) := if t = 0 then z else (likelihood t z - 1)/t
noncomputable def H (t z : ℝ) :=
  if t = 0 then (z^2-1)/2 else (likelihood t z - 1 - t*z)/t^2

private theorem log_quadratic {x : ℝ} (hx : x ≤ 5/16) :
    0 ≤ Real.log (1-x) + x + 8/11*x^2 := by
  let f := fun y : ℝ => Real.log (1-y) + y + 8/11*y^2
  have df (y : ℝ) (hy : y ≤ 5/16) :
      HasDerivAt f (y*(16/11 - 1/(1-y))) y := by
    have h : 1-y ≠ 0 := by linarith
    have hd := ((((hasDerivAt_id y).const_sub 1).log h).add (hasDerivAt_id y)).add
      ((hasDerivAt_pow 2 y).const_mul (8/11 : ℝ))
    convert hd using 1
    dsimp [f]
    field_simp
    ring
  have pos (y : ℝ) (hy : y ≤ 5/16) : 0 ≤ 16/11 - 1/(1-y) := by
    have hp : 0 < 1-y := by linarith
    apply sub_nonneg.mpr
    apply (div_le_iff₀ hp).mpr
    linarith
  have f0 : f 0 = 0 := by simp [f]
  change 0 ≤ f x
  rw [← f0]
  by_cases h : 0 ≤ x
  · have m : MonotoneOn f (Set.Icc 0 x) := by
      apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
      · exact fun y hy => (df y (hy.2.trans hx)).continuousAt.continuousWithinAt
      · exact fun y hy => (df y ((interior_subset hy).2.trans hx)).differentiableAt.differentiableWithinAt
      · intro y hy
        have hh : y ∈ Set.Icc 0 x := interior_subset hy
        rw [(df y (hh.2.trans hx)).deriv]
        exact mul_nonneg hh.1 (pos y (hh.2.trans hx))
    exact m ⟨le_rfl,h⟩ ⟨h,le_rfl⟩ h
  · have h0 : x ≤ 0 := le_of_not_ge h
    have m : AntitoneOn f (Set.Icc x 0) := by
      apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
      · exact fun y hy => (df y (by linarith [hy.2])).continuousAt.continuousWithinAt
      · intro y hy
        have hh : y ∈ Set.Icc x 0 := interior_subset hy
        exact (df y (by linarith [hh.2])).differentiableAt.differentiableWithinAt
      · intro y hy
        have hh : y ∈ Set.Icc x 0 := interior_subset hy
        have hy' : y ≤ 5/16 := by linarith [hh.2]
        rw [(df y hy').deriv]
        exact mul_nonpos_of_nonpos_of_nonneg hh.2 (pos y hy')
    exact m ⟨le_rfl,h0⟩ ⟨h0,le_rfl⟩ h0

theorem H_floor (t z : ℝ) : -(1/2 : ℝ) ≤ H t z := by
  by_cases ht : t = 0
  · simp [ht, H]; nlinarith [sq_nonneg z]
  · rw [H, if_neg ht, le_div_iff₀ (sq_pos_of_ne_zero ht)]
    dsimp [likelihood]
    linarith [Real.add_one_le_exp (t*z-t^2/2)]

/-- The analytic slope guard holds over the whole continuous parameter cell. -/
theorem clipping_margin {t z d β : ℝ} (hd : 4 ≤ d) (ht : |t| ≤ 5/4) (hb : 1 ≤ β) :
    (5/11 : ℝ) ≤ H t z + β - K t z / d := by
  have dp : 0 < d := by linarith
  have d2 : 16 ≤ d^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hd) (show 0 ≤ d+4 by linarith)]
  by_cases h : t = 0
  · subst t
    simp [H, K]
    have hi : ((z^2-1)/2 + β - z/d - 5/11)*d^2 =
        (d*z-1)^2/2 + (β-1)*d^2 + d^2/22 - 1/2 := by
      field_simp
      ring
    have p : 0 ≤ ((z^2-1)/2 + β - z/d - 5/11)*d^2 := by
      rw [hi]
      nlinarith [sq_nonneg (d*z-1), mul_nonneg (sub_nonneg.mpr hb) (sq_nonneg d)]
    linarith [nonneg_of_mul_nonneg_left p (sq_pos_of_pos dp)]
  · have hx : t/d ≤ 5/16 := (div_le_iff₀ dp).mpr (by linarith [(abs_le.mp ht).2])
    have hp : 0 < 1-t/d := by linarith
    have eg := Real.log_le_sub_one_of_pos (mul_pos hp (Real.exp_pos (t*z-t^2/2)))
    rw [Real.log_mul (ne_of_gt hp) (Real.exp_ne_zero _), Real.log_exp] at eg
    have lg := log_quadratic hx
    have hbig : 8/11*(t/d)^2 ≤ t^2/22 := by
      rw [div_pow]
      field_simp [ne_of_gt dp]
      nlinarith [mul_nonneg (sq_nonneg t) (sub_nonneg.mpr d2)]
    have ht2 := sq_pos_of_ne_zero h
    have hi : (H t z + β - K t z/d)*t^2 =
        (1-t/d)*Real.exp (t*z-t^2/2)-1-t*z+t/d+β*t^2 := by
      rw [H, K, if_neg h, if_neg h]
      dsimp [likelihood]
      field_simp
      ring
    apply le_of_mul_le_mul_right (a := t^2) _ ht2
    rw [hi]
    linarith only [eg, lg, hbig, mul_nonneg (sub_nonneg.mpr hb) ht2.le]

noncomputable def penalized (t z d ρ β a : ℝ) : ℝ :=
  H t z * (max a 0)^2 - 2*K t z*max a 0 +
    β*((max a 0)^2 + ρ*(max (d-a) 0)^2 - d^2*ρ/(1+ρ))

theorem clip_output {t z d ρ β : ℝ} (hd : 4 ≤ d) (ht : |t| ≤ 5/4)
    (hb : 1 ≤ β) (hr : 0 ≤ ρ) (a : ℝ) :
    penalized t z d ρ β (min d (max a 0)) ≤ penalized t z d ρ β a := by
  have dp : 0 ≤ d := by linarith
  by_cases hn : a ≤ 0
  · simp [penalized, max_eq_right hn, min_eq_right dp, max_eq_left dp,
      max_eq_left (show 0 ≤ d-a by linarith)]
    nlinarith [mul_nonneg (mul_nonneg (show 0 ≤ β by linarith) hr)
      (show 0 ≤ (d-a)^2-d^2 by nlinarith [mul_nonneg dp (neg_nonneg.mpr hn),sq_nonneg a])]
  · have ha : 0 ≤ a := le_of_not_ge hn
    rw [max_eq_left ha]
    by_cases hm : a ≤ d
    · rw [min_eq_right hm]
    · have he : d ≤ a := le_of_not_ge hm
      rw [min_eq_left he]
      simp only [penalized, max_eq_left dp, max_eq_left ha, sub_self, max_self,
        max_eq_right (sub_nonpos.mpr he), ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
        zero_pow, mul_zero, add_zero]
      have hcoeff : 0 ≤ H t z + β := by linarith [H_floor t z]
      have hder := clipping_margin (z := z) hd ht hb
      have hkd : 0 ≤ (H t z + β)*d-K t z := by
        have dp' : 0 < d := by linarith
        have hkd' : K t z / d ≤ H t z + β := by linarith
        linarith [(div_le_iff₀ dp').mp hkd']
      nlinarith [mul_nonneg (sq_nonneg (a-d)) hcoeff,
        mul_nonneg (sub_nonneg.mpr he) hkd]

/-- The two partial moment charges use disjoint weighted squares. -/
theorem binary_residual (u v d ρ q : ℝ) (hq : q = ρ*(d-q)) :
    u^2+ρ*v^2-d*q =
      (u-q)^2+ρ*(v-(d-q))^2+2*q*(u+v-d) := by
  linear_combination -(2*v-d+q)*hq

/-- A lower price on a panel applies to every real output of the common decoder. -/
theorem curvature_panel {t z d ρ β h k w : ℝ} (hd : 4 ≤ d) (ht : |t| ≤ 5/4)
    (hb : 1 ≤ β) (hr : 0 ≤ ρ) (hh : h ≤ H t z) (hk : K t z ≤ k)
    (hw : w ≤ β*(1+ρ)) (hp : 0 < h+w) (a : ℝ) :
    let q := d*ρ/(1+ρ)
    w*q^2 - (max (w*q+k) 0)^2/(w+h) ≤ penalized t z d ρ β a := by
  let q := d*ρ/(1+ρ)
  change w*q^2 - _ ≤ _
  let e := min d (max a 0)
  have he : 0 ≤ e := le_min (by linarith) (le_max_right _ _)
  have he' : e ≤ d := min_le_left _ _
  have hq : q*(1+ρ) = d*ρ := div_mul_cancel₀ _ (by linarith)
  have hid : e^2 + ρ*(d-e)^2 - d^2*ρ/(1+ρ) = (1+ρ)*(e-q)^2 := by
    have hbase : d^2*ρ/(1+ρ) = d*q := by dsimp [q]; ring
    rw [hbase]
    linear_combination (2*e-d-q)*hq
  have hclip := clip_output (z := z) hd ht hb hr a
  apply le_trans _ hclip
  change _ ≤ penalized t z d ρ β e
  simp only [penalized, max_eq_left he, max_eq_left (sub_nonneg.mpr he'), hid]
  have hterm : h*e^2-2*k*e+w*(e-q)^2 ≤
      H t z*e^2-2*K t z*e+β*((1+ρ)*(e-q)^2) := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hh) (sq_nonneg e),
      mul_nonneg (sub_nonneg.mpr hk) he, mul_nonneg (sub_nonneg.mpr hw) (sq_nonneg (e-q))]
  apply le_trans _ hterm
  have hp' : 0 < w+h := by linarith
  suffices hm : (w*q^2-(h*e^2-2*k*e+w*(e-q)^2))*(w+h) ≤ (max (w*q+k) 0)^2 by
    have := (le_div_iff₀ hp').mpr hm
    linarith
  by_cases hn : w*q+k ≤ 0
  · rw [max_eq_right hn]
    nlinarith only [sq_nonneg ((w+h)*e),
      mul_nonpos_of_nonpos_of_nonneg hn (mul_nonneg he hp'.le)]
  · rw [max_eq_left (le_of_not_ge hn)]
    nlinarith only [sq_nonneg ((w+h)*e-(w*q+k))]


/-- The relaxed lower-panel quadratic attains its minimum on the nonnegative
ray. The pointwise clipping bound uses only the lower-bound half. -/
theorem panel_minimum {h w k q : ℝ} (positive : 0 < h+w) :
    let f := fun e : ℝ ↦ h*e^2-2*k*e+w*(e-q)^2
    let best := max (w*q+k) 0/(h+w)
    0 ≤ best ∧ f best = w*q^2-(max (w*q+k) 0)^2/(h+w) ∧
      ∀ e, 0 ≤ e → f best ≤ f e := by
  dsimp only
  have denom := positive.ne'
  constructor
  · exact div_nonneg (le_max_right _ _) positive.le
  constructor
  · by_cases s : 0 ≤ w*q+k
    · rw [max_eq_left s]
      field_simp
      ring
    · simp [max_eq_right (le_of_not_ge s)]
  · intro e he
    by_cases s : 0 ≤ w*q+k
    · rw [max_eq_left s]
      have hd : (h+w)*(h+w) > 0 := mul_pos positive positive
      field_simp
      nlinarith only [mul_nonneg positive.le (sq_nonneg ((h+w)*e-(w*q+k)))]
    · rw [max_eq_right (le_of_not_ge s),zero_div]
      nlinarith only [mul_nonneg positive.le (sq_nonneg e),
        mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge s) he]

end Witsenhausen

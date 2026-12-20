import AnchorPenaltySlope

/-! Cost of exceptional displacement, including the full join at 16. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

def rebate (η d : ℝ) := max (η-0.61*Real.exp (-(d^2)/4)) 0*d^2
def correction (η h d : ℝ) := rebate η (h+max d 0)
def join (η h : ℝ) := η*(16+h)^2-rebate η (h+16)
def beyond (h t : ℝ) := 2*(16+h)*t/0.48+t^2/0.48^2
def spill (h T : ℝ) :=
    (Ioi (T+7.68)).indicator (fun x => beyond h (x-(T+7.68)))
def extraCost (h : ℝ) :=
    2*Real.exp (-0.48*39*16/25)*((16+h)/(0.48*39/25)+1/(0.48*39/25)^2)
def chance (z : ℝ) := if 0 < z then Real.exp (-0.96-39*z/25-z^2/50) else 1
def reached (z t : ℝ) : ℝ := if 0 < t then (Ioi t).indicator (fun _ => 1) z else 1

variable {h η t u T z d v r : ℝ}

theorem rebate_nn (η d : ℝ) : 0 ≤ rebate η d :=
    mul_nonneg (le_max_right _ 0) (sq_nonneg _)

theorem rebate_le (p : 0 ≤ η) (d : ℝ) : rebate η d ≤ η*d^2 :=
    mul_le_mul_of_nonneg_right (max_le (sub_le_self _ (by positivity)) p) (sq_nonneg _)

theorem rebate_mono (η : ℝ) (a : 0 ≤ t) (b : t ≤ u) : rebate η t ≤ rebate η u := by
    unfold rebate
    have l := pow_le_pow_left₀ a b 2
    exact mul_le_mul (max_le_max (sub_le_sub_left (mul_le_mul_of_nonneg_left
        (Real.exp_le_exp.mpr (by linarith)) (by norm_num)) _) le_rfl)
        l (sq_nonneg _) (le_max_right _ _)

theorem join_nn (p : 0 ≤ η) (h : ℝ) : 0 ≤ join η h := by
    unfold join
    rw [add_comm h]
    exact sub_nonneg.mpr (rebate_le p _)

theorem two_draws (η : ℝ) (a : -h ≤ t) (b : -h ≤ u) :
        η*(t-u)^2 ≤ Past.Q (t-u)+correction η h t+correction η h u := by
    have l : η*(t-u)^2-Past.Q (t-u) ≤ rebate η |t-u| := by
        unfold Past.Q rebate
        rw [sq_abs]
        refine le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_left _ 0) (sq_nonneg _))
        exact le_of_eq (by ring)
    rcases le_total t u with k|k
    · rw [abs_of_nonpos (sub_nonpos.mpr k)] at l
      have e := rebate_mono η (neg_nonneg.mpr (sub_nonpos.mpr k))
          (show -(t-u) ≤ h+max u 0 by linarith [le_max_left u 0])
      unfold correction
      linarith only [l,e,rebate_nn η (h+max t 0)]
    · rw [abs_of_nonneg (sub_nonneg.mpr k)] at l
      have e := rebate_mono η (sub_nonneg.mpr k)
          (show t-u ≤ h+max t 0 by linarith [le_max_left t 0])
      unfold correction
      linarith only [l,e,rebate_nn η (h+max u 0)]

theorem spill_bound (a : 39 < T) (p : 0 ≤ h) :
        Integrable (spill h T) (law T) ∧ (∫ x, spill h T x ∂law T) ≤ extraCost h := by
    let y := T+7.68
    have t : 39 < y := by unfold y; linarith
    have m : Moderate (fun x => beyond h (x-y)) := by unfold beyond; fun_prop
    refine ⟨(moderate T m).indicator measurableSet_Ioi,?_⟩
    unfold spill
    rw [integral_indicator measurableSet_Ioi,farther (by linarith)]
    have e : (∫ x, beyond h (x-y) ∂law y) ≤ 2*((16+h)/(0.48*39/25)+1/(0.48*39/25)^2) := by
        have k : Integrable (fun x => x-y) (law y) := moderate _ (by fun_prop)
        have i : Integrable (fun x => (x-y)^2) (law y) := moderate _ (by fun_prop)
        unfold beyond
        rw [integral_add ((k.const_mul _).div_const _) (i.div_const _),
            integral_div,integral_div,integral_const_mul,average]
        obtain ⟨l,b⟩ := moment_cap t
        unfold raw at b
        have f := mul_le_mul_of_nonneg_left l (by positivity : 0 ≤ 16+h)
        norm_num at b f ⊢
        linarith only [b,f]
    have b : (law T).real (Ioi y) ≤ Real.exp (-0.48*39*16/25) :=
        (decay_bound a (by norm_num : (0:ℝ) ≤ 7.68)).trans
            (Real.exp_le_exp.mpr (by norm_num))
    refine (mul_le_mul_of_nonneg_left e (measureReal_nonneg (μ := law T) (s := Ioi y))).trans ?_
    unfold extraCost
    linarith only [mul_le_mul_of_nonneg_right b
        (show 0 ≤ (16+h)/(0.48*39/25)+1/(0.48*39/25)^2 by positivity)]

theorem chance_bound (a : 39 < T) (t : ℝ) :
        Integrable (fun x => reached (x-mean T) t) (law T) ∧
        (∫ x, reached (x-mean T) t ∂law T) ≤ chance t := by
    by_cases p : 0 < t
    · have e : (fun x => reached (x-mean T) t) =
              (Ioi (mean T+t)).indicator (fun _ => (1:ℝ)) := by
          funext x
          simp [reached,p,indicator,lt_sub_iff_add_lt',add_comm]
      rw [e,chance,if_pos p,integral_indicator measurableSet_Ioi,setIntegral_const,
          smul_eq_mul,mul_one]
      refine ⟨(integrable_const _).indicator measurableSet_Ioi,?_⟩
      have w := mean_ge T
      rw [show mean T+t = T+(mean T-T+t) by ring]
      apply (survival_le (by linarith : 0 ≤ mean T-T+t) T).trans
      apply Real.exp_le_exp.mpr
      linarith only [small a,sq_nonneg (mean T-T),mul_nonneg (sub_nonneg.mpr w) p.le,
          mul_nonneg (sub_nonneg.mpr a.le) p.le]
    simp [reached,chance,p]

theorem far_displacement (a : affordable r z d v) (b : budgetAt r < 0.07) (p : |v| < 0.173)
        (q : 16 ≤ |d|) (l : -(25/39) ≤ z) : 16 ≤ d ∧ 0.48*d < z := by
    have s : 0.08*0.48*d^2 < 0.08*z*d := by
        unfold affordable Past.J at a
        have e : (|d|-0.173)^2 ≤ (d+v)^2 := by
            have y := abs_sub_abs_le_abs_sub d (-v)
            rw [abs_neg,sub_neg_eq_add] at y
            rw [← sq_abs (d+v)]
            exact pow_le_pow_left₀ (by linarith) (by linarith) 2
        linarith only [e,q,sq_nonneg (|d|-16),sq_abs d,a,b,
            Past.remainder_nn (d+v),Past.K_nn d]
    rcases le_total 0 d with h|h
    · rw [abs_of_nonneg h] at q
      exact ⟨q,lt_of_mul_lt_mul_right (by linarith : 0.48*d*d < z*d) h⟩
    · rw [abs_of_nonpos h] at q
      linarith only [s,mul_le_mul_of_nonpos_right l h,q,sq_nonneg (d+16)]

theorem spill_nn (p : 0 ≤ h) (T x : ℝ) : 0 ≤ spill h T x := by
    apply indicator_nonneg
    intro y t
    have w := sub_pos.mpr (mem_Ioi.mp t)
    unfold beyond
    positivity

theorem clipped {x : ℝ} (p : 0 ≤ h) (q : 0 ≤ η)
        (e : 16 ≤ d → 0.48*d < x-mean T) :
        correction η h d ≤ rebate η (h+min (max d 0) 16)+join η h+η*spill h T x := by
    rcases le_total d 16 with v|v
    · rw [min_eq_left (max_le v (by norm_num))]
      exact (le_add_of_nonneg_right (join_nn q h)).trans
          (le_add_of_nonneg_right (mul_nonneg q (spill_nn p _ _)))
    have m : T+7.68 < x := by linarith [mean_ge T,e v]
    have l : h+d ≤ 16+h+(x-(T+7.68))/0.48 := by
        have b := e v
        norm_num at b ⊢
        linarith [mean_ge T]
    unfold correction join spill beyond
    rw [max_eq_left (by linarith : 0 ≤ d),min_eq_right v,indicator_of_mem (mem_Ioi.mpr m)]
    refine (rebate_le q _).trans ?_
    apply (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by linarith) l 2) q).trans_eq
    ring

def increment (η h : ℝ) (i : ℕ) :=
    rebate η (h+((i:ℝ)+1)/128)-rebate η (h+i/128)

theorem increment_nn (p : 0 ≤ h) (η : ℝ) (i : ℕ) : 0 ≤ increment η h i := by
    apply sub_nonneg.mpr
    exact rebate_mono η (by positivity) (by linarith)

theorem reached_nn (z t : ℝ) : 0 ≤ reached z t := by
    by_cases p : 0 < t
    · simp only [reached,if_pos p]
      exact indicator_nonneg (fun _ _ => zero_le_one) _
    simp [reached,p]

theorem reached_of (e : 0 < t → t < z) : reached z t = 1 := by
    by_cases p : 0 < t
    · simp [reached,p,e p]
    simp [reached,p]

def ladder (η h : ℝ) (table : Fin 2048 → ℝ) (z : ℝ) :=
    ∑ i, increment η h i.val * reached z (table i)

def correctionCap (η h : ℝ) (table : Fin 2048 → ℝ) :=
    rebate η h + (∑ i, increment η h i.val * chance (table i)) + join η h + η*extraCost h

structure Ranges (r h : ℝ) (table : Fin 2048 → ℝ) : Prop where
    below : ∀ z d v : ℝ, -(25/39) ≤ z → d ∈ Icc (-16) 0 → |v| < 0.173 →
        affordable r z d v → -h ≤ d
    above : ∀ i : Fin 2048, 0 < table i → ∀ z d v : ℝ, i.val/128 ≤ d → d ≤ 16 →
        |v| < 0.173 → affordable r z d v → table i < z
    last : ∀ i, table i ≤ 7.5

set_option maxRecDepth 4096 in
theorem ladder_bound (p : 0 ≤ h) (d : ℝ) (η : ℝ) (table : Fin 2048 → ℝ)
        (b : ∀ i : Fin 2048, i.val/128 < d → reached z (table i) = 1) :
        rebate η (h+min (max d 0) 16) ≤ rebate η h+ladder η h table z := by
    let f (i : ℕ) := rebate η (h+min (max d 0) ((i:ℝ)/128))
    have lower : f 0 = rebate η h := by
        simp [f]
    have upper : f 2048 = rebate η (h+min (max d 0) 16) := by norm_num [f]
    have eq : (∑ i : Fin 2048, (f (i.val+1)-f i.val)) = f 2048 - f 0 :=
        (Fin.sum_univ_eq_sum_range (fun i => f (i+1)-f i) _).trans (Finset.sum_range_sub _ _)
    rw [← upper,← lower,add_comm,← sub_le_iff_le_add,← eq]
    apply Finset.sum_le_sum
    intro i _
    unfold f
    rw [Nat.cast_add,Nat.cast_one]
    rcases lt_or_ge (i.val/128:ℝ) d with u|u
    · rw [b i u,mul_one, min_eq_right (le_max_of_le_left u.le)]
      exact sub_le_sub (rebate_mono η (by positivity)
          (add_le_add le_rfl (min_le_right _ _))) le_rfl
    · have t := max_le u (by positivity)
      rw [min_eq_left t,min_eq_left (t.trans (show (i.val:ℝ)/128 ≤ (i.val+1)/128 by
          linarith)),sub_self]
      exact mul_nonneg (increment_nn p _ _) (reached_nn _ _)

end Excess

end

end Witsenhausen.Anchor

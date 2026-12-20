import AnchorSigned

/-! From the exact source integral to the odd grid in center_chain.py.
The comparison with the two surrounding nodes is valid even beyond the retained grid. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {p : Policy} {s g : ℝ → ℝ}

def envelope (s g : ℝ → ℝ) (x : ℝ) := conditional g x (s x)

theorem envelope_nn (s g : ℝ → ℝ) (x : ℝ) : 0 ≤ envelope s g x :=
    conditional_nonneg _ _ _

theorem Regular.moderate (h : Regular p) : Moderate p.receiver :=
    h.growth.moderate p.measurable_receiver

theorem Regular.response (h : Regular p) : Response p.signal p.receiver :=
    fun x => h.best _ _ (Or.inr (h.right x))

theorem cost_real {s g : ℝ → ℝ} (hs : Measurable s) (h : Moderate g)
        (fin : gaussianCost s g ≠ ⊤) :
        Integrable (envelope s g) source ∧
        (∫ x, envelope s g x ∂source) = (gaussianCost s g).toReal := by
    have e : gaussianCost s g = ∫⁻ x, ENNReal.ofReal (envelope s g x) ∂source :=
        lintegral_congr fun x => loss_eq h s x
    have m : Measurable (envelope s g) :=
        (conditional_continuous h).measurable.comp (measurable_id.prodMk hs)
    have i : Integrable (envelope s g) source := ⟨m.aestronglyMeasurable,
        (hasFiniteIntegral_iff_ofReal (.of_forall (envelope_nn s g))).mpr
            (e ▸ lt_top_iff_ne_top.mpr fin)⟩
    refine ⟨i,?_⟩
    rw [e, ← ofReal_integral_eq_lintegral_ofReal i (.of_forall (envelope_nn _ _)),
        ENNReal.toReal_ofReal (integral_nonneg (envelope_nn _ _))]

theorem Regular.finite_cost (h : Regular p) : cost p ≠ ⊤ :=
    h.minimum.eq_value.symm ▸ value_finite

theorem Regular.cost_integral (h : Regular p) :
        (∫ x, envelope p.signal p.receiver x ∂source) = (cost p).toReal :=
    (cost_real p.measurable_signal h.moderate h.finite_cost).2

namespace Mesh

def sites := Finset.Icc (-1344:ℤ) 1343
def x (j : ℤ) : ℝ := (2*(j:ℝ)+1)/128
def hat (j : ℤ) (u : ℝ) := max (1 - 64*|u-x j|) 0

def sourceDebit : ℝ := 1/(100*64^2)
def centerDebit : ℝ := 1/(100*32^2)

theorem x_range {j : ℤ} (h : j ∈ sites) : x j ∈ Ioo (-21:ℝ) 21 := by
    obtain ⟨l,r⟩ := Finset.mem_Icc.mp h
    have l' : (-1344:ℝ) ≤ j := by exact_mod_cast l
    have r' : (j:ℝ) ≤ 1343 := by exact_mod_cast r
    unfold x
    constructor <;> linarith

theorem x_next (j : ℤ) : x (j+1) = x j + 1/64 := by
    unfold x
    push_cast
    ring

theorem hat_integrable (j : ℤ) : Integrable (hat j) source := by
    refine (integrable_const (1:ℝ)).mono' (by unfold hat; fun_prop) (.of_forall fun u => ?_)
    rw [Real.norm_eq_abs, hat, abs_of_nonneg (le_max_right _ _)]
    exact max_le (by linarith [abs_nonneg (u-x j)]) zero_le_one

theorem hat_support (u : ℝ) (i j : ℤ) (l : x i ≤ u) (r : u ≤ x (i+1))
        (n : j ∉ ({i,i+1} : Finset ℤ)) : hat j u = 0 := by
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at n
    rw [hat, max_eq_right]
    rw [x_next] at r
    have e : j+1 ≤ i ∨ i+2 ≤ j := by omega
    rcases e with e|e
    · have t : (j:ℝ)+1 ≤ i := by exact_mod_cast e
      unfold x at *
      linarith [le_abs_self (u - (2*(j:ℝ)+1)/128)]
    · have t : (i:ℝ)+2 ≤ j := by exact_mod_cast e
      unfold x at *
      linarith [neg_le_abs (u - (2*(j:ℝ)+1)/128)]

theorem hat_pair (u : ℝ) (i : ℤ) (l : x i ≤ u) (r : u ≤ x (i+1))
        (b : Response s g) :
        hat i u * envelope s g (x i) + hat (i+1) u * envelope s g (x (i+1)) ≤
            envelope s g u + sourceDebit := by
    have h1 := mul_le_mul_of_nonneg_left (b (x i) (s u)) (le_max_right (1-64*|u-x i|) 0)
    have h2 := mul_le_mul_of_nonneg_left (b (x (i+1)) (s u))
        (le_max_right (1-64*|u-x (i+1)|) 0)
    refine (add_le_add h1 h2).trans ?_
    rw [abs_of_nonneg (sub_nonneg.mpr l), abs_of_nonpos (sub_nonpos.mpr r), x_next]
    rw [x_next] at r
    rw [max_eq_left (by linarith : 0 ≤ 1-64*(u-x i)),
        max_eq_left (by linarith : 0 ≤ 1-64* -(u-(x i+1/64)))]
    unfold envelope conditional sourceDebit
    linarith [sq_nonneg (u-x i-1/128)]

theorem hat_sum (u : ℝ) (b : Response s g) :
        (∑ j ∈ sites, hat j u * envelope s g (x j)) ≤ envelope s g u + sourceDebit := by
    let i := ⌊64*u-1/2⌋
    have l : x i ≤ u := by unfold x i; linarith [Int.floor_le (64*u-1/2)]
    have r : u ≤ x (i+1) := by
        rw [x_next]
        unfold x i
        linarith [Int.lt_floor_add_one (64*u-1/2)]
    let p := ({i,i+1} : Finset ℤ)
    let f (j : ℤ) := hat j u * envelope s g (x j)
    have e : ∑ j ∈ p, f j = ∑ j ∈ sites ∪ p, f j := by
        apply Finset.sum_subset Finset.subset_union_right
        intro j _ hn
        unfold f
        rw [hat_support u i j l r hn, zero_mul]
    have le : ∑ j ∈ sites, f j ≤ ∑ j ∈ sites ∪ p, f j :=
        Finset.sum_le_sum_of_subset_of_nonneg Finset.subset_union_left
            (fun _ _ _ => mul_nonneg (le_max_right _ _) (envelope_nn _ _ _))
    rw [← e, Finset.sum_pair (show i ≠ i+1 by omega)] at le
    exact le.trans (hat_pair _ _ l r b)

def weight (w : ℤ → ℕ) (j : ℤ) := (w j : ℝ) / 2^29
def price (w : ℤ → ℕ) (f : ℝ → ℝ) := ∑ j ∈ sites, weight w j * f (x j)

structure Verified (w : ℤ → ℕ) : Prop where
    hats : ∀ j ∈ sites, weight w j ≤ ∫ u, hat j u ∂source
    mass : ∑ j ∈ sites, weight w j ≤ 1
    base : baseline ≤ 0.305*(∑ j ∈ sites, weight w j) - centerDebit - sourceDebit

variable {w : ℤ → ℕ}

theorem weight_nonneg (w : ℤ → ℕ) (j : ℤ) : 0 ≤ weight w j := by
    unfold weight
    positivity

theorem price_mono {f k : ℝ → ℝ} (h : ∀ u ∈ Ioo (-21:ℝ) 21, f u ≤ k u) :
        price w f ≤ price w k :=
    Finset.sum_le_sum fun j hj => mul_le_mul_of_nonneg_left (h (x j) (x_range hj))
        (weight_nonneg _ _)

theorem price_add (w : ℤ → ℕ) (f k : ℝ → ℝ) :
        price w (fun u => f u + k u) = price w f + price w k := by
    simp only [price, mul_add, Finset.sum_add_distrib]

theorem price_sub (w : ℤ → ℕ) (f k : ℝ → ℝ) :
        price w (fun u => f u - k u) = price w f - price w k := by
    simp only [price, mul_sub, Finset.sum_sub_distrib]

theorem price_const (w : ℤ → ℕ) (c : ℝ) :
        price w (fun _ => c) = (∑ j ∈ sites, weight w j) * c :=
    (Finset.sum_mul _ _ _).symm

theorem Verified.lower (n : Verified w) (hs : Measurable s) (h : Moderate g)
        (b : Response s g) (fin : gaussianCost s g ≠ ⊤) :
        price w (envelope s g) ≤ (gaussianCost s g).toReal + sourceDebit := by
    obtain ⟨int,e⟩ := cost_real hs h fin
    let f (j : ℤ) (u : ℝ) := hat j u * envelope s g (x j)
    have hi (j : ℤ) (_ : j ∈ sites) : Integrable (f j) source :=
        (hat_integrable j).mul_const _
    have y := integral_mono (integrable_finset_sum sites hi)
        (int.add (integrable_const sourceDebit)) (fun u => hat_sum u b)
    rw [integral_finset_sum sites hi, Pi.add_def, integral_add int (integrable_const _),
        integral_const, measureReal_univ_eq_one, one_smul, e] at y
    refine le_trans ?_ y
    apply Finset.sum_le_sum
    intro j hj
    unfold f
    rw [integral_mul_const]
    exact mul_le_mul_of_nonneg_right (n.hats j hj) (envelope_nn _ _ _)

def adjusted (s g : ℝ → ℝ) (u : ℝ) := envelope s g u - 0.305 + centerDebit

theorem Verified.adjusted_lower (n : Verified w) (p : Policy) (h : Regular p) :
        baseline + price w (adjusted p.signal p.receiver) ≤ (cost p).toReal := by
    have v := n.lower p.measurable_signal h.moderate h.response h.finite_cost
    have e : 0 ≤ centerDebit := by norm_num [centerDebit]
    unfold adjusted
    rw [price_add, price_sub, price_const, price_const]
    unfold cost
    linarith [n.base,mul_le_mul_of_nonneg_right n.mass e]

end Mesh

end

end Witsenhausen.Anchor

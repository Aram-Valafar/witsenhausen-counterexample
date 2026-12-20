import AnchorVariation

/-! Physical masses at a one-atom insertion. The observation coordinate
is y = u - z. All logarithms and denominators are strictly defined. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

structure Past where
    old : Cloud
    mass : ℝ
    pos : 0 < mass

def Facing.past {s g : ℝ → ℝ} (w : Facing s g) (T : ℝ) : Past :=
    ⟨leftPop w.measurable T, survival T, source_Ioi T⟩

namespace Past

variable (P : Past) {u v a b z t k : ℝ}

def combined (u y : ℝ) := P.old.den y + P.mass*phi (y-u)
def share (u y : ℝ) := P.old.den y / P.combined u y
def h (u z : ℝ) := P.share u (u-z)
def d (u z : ℝ) := u - P.old.predict (u-z)
def L (u z : ℝ) := Real.log (P.old.den (u-z)) - Real.log (P.mass*phi z)
def pred (u y : ℝ) := u - P.share u y * (u-P.old.predict y)

theorem positive (u y : ℝ) : 0 < P.combined u y :=
    add_pos (P.old.den_pos y) (mul_pos P.pos (phi_pos _))

theorem share_bounds (u y : ℝ) : P.share u y ∈ Ioo (0:ℝ) 1 :=
    ⟨div_pos (P.old.den_pos _) (P.positive _ _),
        (div_lt_one (P.positive _ _)).mpr
            (lt_add_of_pos_right _ (mul_pos P.pos (phi_pos _)))⟩

theorem weight (u y : ℝ) : P.combined u y * P.share u y = P.old.den y :=
    mul_div_cancel₀ _ (P.positive _ _).ne'

theorem shift (u z : ℝ) : P.combined u (u-z) = P.old.den (u-z) + P.mass*phi z := by
    rw [combined,sub_right_comm,sub_self,zero_sub,phi_even]

theorem bounds (u z : ℝ) : P.h u z ∈ Ioo (0:ℝ) 1 := P.share_bounds _ _

theorem h_eq (u z : ℝ) : P.h u z =
        P.old.den (u-z) / (P.old.den (u-z) + P.mass*phi z) := by
    rw [h,share,shift]

theorem h_balance (u z : ℝ) :
        P.old.den (u-z)*(1-P.h u z) = P.mass*phi z*P.h u z := by
    have e : (P.old.den (u-z) + P.mass*phi z)*P.h u z = P.old.den (u-z) :=
        P.shift _ _ ▸ P.weight u (u-z)
    linarith

theorem h_half (u z : ℝ) : 1/2 ≤ P.h u z ↔ P.mass*phi z ≤ P.old.den (u-z) := by
    rw [h_eq,le_div_iff₀ (add_pos (P.old.den_pos _) (mul_pos P.pos (phi_pos _)))]
    constructor <;> intro e <;> linarith

theorem h_le_half (u z : ℝ) : P.h u z ≤ 1/2 ↔ P.old.den (u-z) ≤ P.mass*phi z := by
    rw [h_eq,div_le_iff₀ (add_pos (P.old.den_pos _) (mul_pos P.pos (phi_pos _)))]
    constructor <;> intro e <;> linarith

theorem exp_L (u z : ℝ) : Real.exp (P.L u z) = P.h u z/(1-P.h u z) := by
    rw [L,Real.exp_sub,Real.exp_log (P.old.den_pos _),Real.exp_log (mul_pos P.pos (phi_pos _))]
    exact (div_eq_div_iff (mul_pos P.pos (phi_pos _)).ne'
        (sub_pos.mpr (P.bounds u z).2).ne').mpr ((P.h_balance u z).trans (mul_comm _ _))

theorem L_deriv (u z : ℝ) : HasDerivAt (P.L u) (P.d u z) z := by
    have i := P.old.den_deriv (u-z)
    have j := (hasDerivAt_id' z).const_sub u
    have n := ((phi_deriv z).const_mul P.mass).log (mul_pos P.pos (phi_pos _)).ne'
    apply ((((i.comp z j).log (P.old.den_pos _).ne').sub n)).congr_deriv
    simp only [comp_apply,d]
    have := (P.old.den_pos (u-z)).ne'
    have := (phi_pos z).ne'
    have := P.pos.ne'
    field_simp
    ring

theorem h_deriv (u z : ℝ) : HasDerivAt (P.h u)
        (P.d u z * P.h u z * (1-P.h u z)) z := by
    have e : P.h u = fun x => Real.exp (P.L u x) / (1+Real.exp (P.L u x)) := by
        funext x
        rw [P.exp_L]
        have := sub_pos.mpr (P.bounds u x).2
        field_simp
        ring
    have m := (P.L_deriv u z).exp
    rw [show HasDerivAt (P.h u) = HasDerivAt
        (fun x => Real.exp (P.L u x) / (1+Real.exp (P.L u x))) by rw [e]]
    apply (m.div (m.const_add 1) (by positivity)).congr_deriv
    rw [P.exp_L]
    have := sub_pos.mpr (P.bounds u z).2
    field_simp
    ring

@[fun_prop] theorem h_cont (u : ℝ) : Continuous (P.h u) :=
    continuous_iff_continuousAt.mpr fun z => (P.h_deriv u z).continuousAt

theorem d_deriv (u z : ℝ) : HasDerivAt (P.d u) (P.old.spread (u-z)) z := by
    apply (((P.old.predict_deriv (u-z)).comp z
        ((hasDerivAt_id' z).const_sub u)).const_sub u).congr_deriv
    simp

@[fun_prop] theorem d_cont (u : ℝ) : Continuous (P.d u) :=
    continuous_iff_continuousAt.mpr fun z => (P.d_deriv u z).continuousAt

theorem d_mono (u : ℝ) : Monotone (P.d u) :=
    fun _ _ h => sub_le_sub_left (P.old.predict_mono (sub_le_sub_left h _)) _

def Behind (a : ℝ) := ∀ᵐ x ∂P.old.μ, x ≤ a

variable {P}

theorem Behind.lower (h : P.Behind a) (u z : ℝ) : u-a ≤ P.d u z :=
    sub_le_sub_left (P.old.predict_le h _) _

theorem Behind.increase (h : P.Behind a) (u : ℝ) (x : z ≤ t) :
        (u-a)*(t-z) ≤ P.L u t-P.L u z := by
    apply (convex_Icc z t).mul_sub_le_image_sub_of_le_deriv
        (fun i _ => (P.L_deriv u i).continuousAt.continuousWithinAt)
        (fun i _ => (P.L_deriv u i).differentiableAt.differentiableWithinAt)
        _ z (left_mem_Icc.mpr x) t (right_mem_Icc.mpr x) x
    intro y _
    rw [(P.L_deriv u y).deriv]
    exact h.lower _ _

theorem Behind.mono (h : P.Behind a) (j : a ≤ u) : Monotone (P.h u) := by
    apply monotone_of_deriv_nonneg (fun z => (P.h_deriv u z).differentiableAt)
    intro z
    rw [(P.h_deriv u z).deriv]
    exact mul_nonneg (mul_nonneg ((sub_nonneg.mpr j).trans (h.lower _ _))
        (P.bounds u z).1.le) (sub_nonneg.mpr (P.bounds u z).2.le)

end Past

def Past.Clear (P : Past) (b : ℝ) : Prop := P.old.den (b-1.8) ≤ P.mass*phi 1.8

structure Edge (s g : ℝ → ℝ) (T a b : ℝ) : Prop where
    facing : Facing s g
    left : a = leftLim s T
    right : b = rightLim s T
    gap : 6 ≤ b-a

namespace Edge

variable {s g : ℝ → ℝ} {T a b z : ℝ} (j : Edge s g T a b)

abbrev past := j.facing.past T

include j

theorem behind : j.past.Behind a :=
    j.left.symm ▸ pop_behind j.facing.response.monotone T

theorem lower (z : ℝ) : 6 ≤ j.past.d b z := j.gap.trans (j.behind.lower _ _)

theorem next {x : ℝ} (h : T < x) : b ≤ s x :=
    j.right.le.trans (j.facing.response.monotone.rightLim_le h)

theorem density_le (y : ℝ) (hy : y ≤ b) :
        density s y ≤ j.past.combined b y := by
    have i := kernel_integrable j.facing.measurable y
    have h (x : ℝ) (hx : x ∈ Ioi T) : phi (y-s x) ≤ phi (y-b) := by
        apply phi_mono
        rw [abs_of_nonpos (sub_nonpos.mpr hy),abs_of_nonpos (sub_nonpos.mpr (hy.trans (j.next hx)))]
        linarith only [j.next hx]
    have t := setIntegral_mono_on i.integrableOn (integrable_const _).integrableOn
        measurableSet_Ioi h
    rw [setIntegral_const,smul_eq_mul] at t
    unfold density
    rw [← source_split T,integral_add_measure i.integrableOn i.integrableOn]
    exact add_le_add (population_den j.facing.measurable (source_Iio T) _).symm.le t

theorem shortfall (p : 1 ≤ z) (q : 1/6 ≤ j.past.h b z) :
        j.past.d b z*j.past.h b z ≤ b-g (b-z) := by
    let v := j.past.d b z*j.past.h b z
    have pv : 1 ≤ v := (by norm_num : (1:ℝ) ≤ 6*(1/6)).trans
        (mul_le_mul (j.lower z) q (by norm_num) (by linarith only [j.lower z]))
    have t : 1 ≤ -(-z)*v := by rw [neg_neg]; exact one_le_mul_of_one_le_of_one_le p pv
    let f := influence s (b-z) (b-v)
    have i : Integrable f source := influence_int j.facing.measurable _ _
    have h (x : ℝ) (hx : x ∈ Ioi T) : f x ≤ v*phi z := by
        have c := Location.later (zero_lt_one.trans_le pv) t (sub_nonneg.mpr (j.next hx))
        rw [phi_even,show -z-(s x-b) = b-z-s x by ring,
            show v+(s x-b) = s x-(b-v) by ring] at c
        exact c
    have k := setIntegral_mono_on i.integrableOn (integrable_const _).integrableOn
        measurableSet_Ioi h
    rw [setIntegral_const,smul_eq_mul] at k
    have old : (∫ x in Iio T, f x ∂source) =
            j.past.old.den (b-z) * (v - j.past.d b z) := by
        simp only [f,influence,sub_mul _ (b-v)]
        rw [integral_sub (numerator_integrable j.facing.measurable _).restrict
            ((kernel_integrable j.facing.measurable _).const_mul _).restrict,integral_const_mul,
            ← population_num j.facing.measurable (source_Iio T),
            ← population_den j.facing.measurable (source_Iio T),← Cloud.den_mul]
        change j.past.old.den _ * j.past.old.predict _ - _ * j.past.old.den _ = _
        unfold Past.d
        ring
    have sum := add_le_add old.le k
    rw [← integral_add_measure i.integrableOn i.integrableOn,source_split] at sum
    have e := congrArg (fun x => x*j.past.d b z) (j.past.h_balance b z)
    have r : (∫ x, f x ∂source) ≤ 0 := by
        apply sum.trans
        change _ + j.past.mass*(v*phi z) ≤ 0
        dsimp only [v] at e ⊢
        linarith only [e]
    rw [show f = influence s (b-z) (b-v) by rfl, j.facing.influence_eq] at r
    have u := nonpos_of_mul_nonpos_right r (density_pos j.facing.measurable _)
    change v ≤ _
    linarith

end Edge

end

end Witsenhausen.Anchor

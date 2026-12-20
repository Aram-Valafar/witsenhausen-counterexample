import AnchorSpill

/-! Two finite correction tables sharpen the conditional second moment.
Their entries compare scalar costs and the only integral is against the source. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {s g : ℝ → ℝ} {T a b ξ x u r h η v d z target : ℝ}
    {table : Fin 2048 → ℝ}

def penalty (η h : ℝ) (table : Fin 2048 → ℝ) (T x : ℝ) :=
    rebate η h+ladder η h table (x-mean T)+join η h+η*spill h T x

structure Pass (r h η target : ℝ) (table : Fin 2048 → ℝ) : Prop extends Ranges r h table where
    price : correctionCap η h table < (0.04+η)*target^2-0.08*(25/39)*target

theorem Ranges.pay (f : Ranges r h table) (p : 0 ≤ h) (q : 0 ≤ η) (w : budgetAt r < 0.07)
        (a : affordable r (x-mean T) d v) (b : |v| < 0.173) (l : -(25/39) ≤ x-mean T) :
        -h ≤ d ∧ correction η h d ≤ penalty η h table T x := by
    have y (e : 16 ≤ |d|) := far_displacement a w b e l
    have e (t : 16 ≤ d) := (y (t.trans (le_abs_self _))).2
    constructor
    · rcases le_total d 0 with t|t
      · rcases le_total (-16) d with j|j
        · exact f.below _ _ _ l ⟨j,t⟩ b a
        · linarith [(y (by rw [abs_of_nonpos t]; linarith)).1]
      · linarith
    apply (clipped p q e).trans
    refine add_le_add (add_le_add (ladder_bound p d η table ?_) le_rfl) le_rfl
    intro i m
    apply reached_of
    intro k
    rcases le_total d 16 with j|j
    · exact f.above i k _ _ _ m.le j b a
    linarith [f.last i,e j]

theorem price_bound (t : 39 < T) (p : 0 ≤ h) (q : 0 ≤ η) (table : Fin 2048 → ℝ) :
        Integrable (penalty η h table T) (law T) ∧
        (∫ x, penalty η h table T x ∂law T) ≤ correctionCap η h table := by
    have b (i : Fin 2048) (_ : i ∈ Finset.univ) :
            Integrable (fun x => increment η h i.val * reached (x-mean T) (table i)) (law T) :=
        (chance_bound t (table i)).1.const_mul _
    have m : Integrable (fun x => ladder η h table (x-mean T)) (law T) :=
        integrable_finset_sum _ b
    have i : Integrable (fun x => rebate η h+ladder η h table (x-mean T)) (law T) :=
        (integrable_const _).add m
    have j : Integrable (fun x => rebate η h+ladder η h table (x-mean T)+join η h) (law T) :=
        i.add (integrable_const _)
    obtain ⟨l,c⟩ := spill_bound t p
    refine ⟨j.add (l.const_mul η),?_⟩
    unfold penalty correctionCap
    rw [integral_add j (l.const_mul η),integral_add i (integrable_const _),
        integral_add (integrable_const _) m,Moments.constant,Moments.constant,
        integral_const_mul]
    refine add_le_add (add_le_add (add_le_add le_rfl ?_) le_rfl)
        (mul_le_mul_of_nonneg_left c q)
    unfold ladder
    rw [integral_finset_sum _ b]
    refine Finset.sum_le_sum fun i _ => ?_
    rw [integral_const_mul]
    exact mul_le_mul_of_nonneg_left (chance_bound t (table i)).2 (increment_nn p _ _)

structure Bounds (s g : ℝ → ℝ) (T a b ξ r : ℝ) : Prop extends Current s g T a b ξ where
    offset : |center s T-ξ| < 0.173
    sigma : stdev s T ≤ r

namespace Bounds

variable (j : Bounds s g T a b ξ r)
include j

theorem expense (k : Past.AtomCells) (d : Past.PenaltyCells) (c : Past.SlopeCells)
        (e : r ≤ 25/39) (w : budgetAt r < 0.07) (f : Ranges r h table)
        (p : 0 ≤ h) (q : 0 ≤ η) (x : ℝ) (m : T < x) :
        -h ≤ s x-center s T ∧
        correction η h (s x-center s T) ≤ penalty η h table T x := by
    apply f.pay p q w (j.price k d c (j.next m) (j.facing.response x) j.sigma e) j.offset
    linarith only [m,(moment_cap j.start).1]

theorem refine_sigma (k : Past.AtomCells) (d : Past.PenaltyCells) (c : Past.SlopeCells)
        (e : r ≤ 25/39) (w : budgetAt r < 0.07) (f : Pass r h η target table)
        (p : 0 ≤ h) (q : 0 ≤ η) (u : 0.08*(25/39) ≤ 2*(0.04+η)*target) :
        stdev s T < target := by
    obtain ⟨i,v⟩ := j.pair_bound k d
    obtain ⟨m,y⟩ := price_bound j.start p q table
    have A := ((squared j.facing T).scale η).compare
        ((Accounts.known i).add (Accounts.known m).twice) (by
            filter_upwards [both_above T] with z a
            obtain ⟨l,r⟩ := j.expense k d c e w f.toRanges p q _ a.1
            obtain ⟨t,b⟩ := j.expense k d c e w f.toRanges p q _ a.2
            have B := two_draws η l t
            rw [sub_sub_sub_cancel_right] at B
            linarith only [B,r,b])
    have H : (0.04+η)*stdev s T^2-0.08*(25/39)*stdev s T <
            (0.04+η)*target^2-0.08*(25/39)*target := by
        linarith only [A,v,y,f.price,j.movement k,delta_le j.facing j.start,
            sq_nonneg (center s T-ξ)]
    by_contra! g
    linarith only [H,mul_nonneg (by positivity : 0 ≤ 0.04+η)
        (sq_nonneg (stdev s T-target)), mul_le_mul_of_nonneg_right u (sub_nonneg.mpr g)]

end Bounds
structure ConcentrationCells : Prop where
    atom : Past.AtomCells
    pair : Past.PenaltyCells
    slope : Past.SlopeCells
    zero : ∃ f : Hull 3582, f.Check 0 (0.08*0.173^2)
    reserve : ∃ f : Hull 3545, f.Check 0.0175 (0.035*0.365^2)
    first : ∃ t, Pass 0.365 0.4765625 0.44 0.225 t
    second : ∃ t, Pass 0.225 0.375 0.48 0.203 t
    left : ∀ d v z : ℝ, d ∈ Icc (-16) 0 → |v| < 0.173 → -(25/39) ≤ z →
        affordable 0.203 z d v → -0.375 < d
    right : ∀ d v z : ℝ, d ∈ Icc 1 16 → |v| < 0.173 →
        affordable 0.203 z d v → 3.96 < z
    low : chance 3.96 < 0.0007

structure Concentrated (s g : ℝ → ℝ) (T a b ξ : ℝ) : Prop extends Current s g T a b ξ where
    offset : |center s T-ξ| < 0.173
    sigma : stdev s T < 0.203
    shortfall : center s T-b < 0.375
    exceptional : ∀ x u, T ≤ x → b ≤ u → Best g x u → center s T+1 ≤ u → 3.96 < x-mean T
    rare : (law T).real {x | center s T+1 ≤ s x} < 0.0007

theorem Current.concentrated (j : Current s g T a b ξ) (c : ConcentrationCells) :
        Concentrated s g T a b ξ := by
    obtain ⟨_,l⟩ := c.zero
    obtain ⟨_,u⟩ := c.reserve
    obtain ⟨a₁,a₂⟩ := j.preliminary c.atom c.pair l u
    have A : Bounds s g T a b ξ 0.365 := ⟨j,a₁,a₂.le⟩
    obtain ⟨_,d⟩ := c.first
    have w := A.refine_sigma c.atom c.pair c.slope (by norm_num) (by norm_num [budgetAt])
        d (by norm_num) (by norm_num) (by norm_num)
    have B : Bounds s g T a b ξ 0.225 := ⟨j,a₁,w.le⟩
    obtain ⟨_,e⟩ := c.second
    have t := B.refine_sigma c.atom c.pair c.slope (by norm_num) (by norm_num [budgetAt])
        e (by norm_num) (by norm_num) (by norm_num)
    have w := j.price c.atom c.pair c.slope (x := T) (u := b) le_rfl
        (j.right ▸ j.facing.response.right j.facing.moderate T) t.le (by norm_num)
    have v : -(25/39) ≤ T-mean T := by linarith [(moment_cap j.start).1]
    have left : center s T-b < 0.375 := by
        rcases le_total (-16) (b-center s T) with h|h
        · have l := c.left _ _ _ ⟨h,sub_nonpos.mpr (center_ge j.toEdge)⟩ a₁ v w
          linarith
        · have l := (far_displacement w (by norm_num [budgetAt]) a₁
              (by linarith [neg_le_abs (b-center s T)]) v).1
          linarith
    have right (x u : ℝ) (p : T ≤ x) (q : b ≤ u) (i : Best g x u) (m : center s T+1 ≤ u) :
            3.96 < x-mean T := by
        have w := j.price c.atom c.pair c.slope q i t.le (by norm_num)
        rcases le_total (u-center s T) 16 with h|h
        · exact c.right _ _ _ ⟨by linarith,h⟩ a₁ w
        · have l := (far_displacement w (by norm_num [budgetAt]) a₁
              (h.trans (le_abs_self _)) (by linarith)).2
          linarith
    refine ⟨j,a₁,t,left,right,?_⟩
    have m : MeasurableSet {x | center s T+1 ≤ s x} :=
        measurableSet_le measurable_const j.facing.measurable
    have f := chance_bound j.start 3.96
    have e := integral_mono_ae ((integrable_const (1:ℝ)).indicator m) f.1 (by
        filter_upwards [above T] with x hx
        by_cases y : x ∈ {v | center s T+1 ≤ s v}
        · rw [indicator_of_mem y,reached_of (fun _ => right x _ hx.le (j.next hx)
              (j.facing.response _) y)]
        · rw [indicator_of_notMem y]
          exact reached_nn _ _)
    rw [integral_indicator m,setIntegral_const,smul_eq_mul,mul_one] at e
    exact (e.trans f.2).trans_lt c.low

end Excess

end

end Witsenhausen.Anchor

import AnchorCalTransfer

/-! The extra endpoint movement is priced in mixed physical and
probability units. Subtract the moving primitive before applying the mean
value theorem. This avoids evaluating a singular estimate at the smaller
of the endpoint densities. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

def ExtraTest (i : Bool) (a b c e K : ℝ) : Prop :=
    (if i then b = e else a = c) ∧ 0 ≤ K ∧
    ∀ t x y, Segment a b c e t x y → x < y → 0 < span i x y ∧
        mass c e * 50 ≤ K*mass x y*span i x y

def distance (i : Bool) (a b c e : ℝ) := edge i c e - edge i a b
def portion (i : Bool) (a b c e : ℝ) := dq (edge i a b) (edge i c e)

variable {i : Bool} {x y m K : ℝ}

theorem outer_second (h : x < y) (j : 0 < span i x y) (g : 0 < m) (q : ℝ)
        (k : m*50 ≤ K*mass x y*span i x y) :
        m * (q/mass x y * sd (sensitivity i x y))^2 ≤ K*q*(q/sourcePDF (edge i x y)) := by
    have b := small_cont (sens_cont h i)
    have a := small_cont (speed_cont h)
    have w : sd (sensitivity i x y)^2 ≤
            mass x y*50/(span i x y*sourcePDF (edge i x y)) := by
        rw [sd_sq b,variance]
        refine ((sub_le_self _ (sq_nonneg _)).trans ?_).trans (inverse_second h i j)
        apply integral_mono_ae (b.pow 2).int (a.pow 2).int
        filter_upwards [uniform_ae] with t ht
        exact pow_le_pow_left₀ (sens_bounds h i ht).1.1 (sens_bounds h i ht).2 _
    have l : 0 < mass x y := source_Ioo h
    rw [mul_pow]
    refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left w (sq_nonneg _)) g.le).trans ?_
    have d := sourcePDF_pos (edge i x y)
    field_simp
    linarith only [mul_le_mul_of_nonneg_right k (sq_nonneg q)]

theorem outer_pair {u : ℝ → ℝ} (h : x < y) (j : 0 < span i x y) (g : 0 < m)
        (k : m*50 ≤ K*mass x y*span i x y) (e : Small u) (q : ℝ) :
        2*m*(q/mass x y * cross (center u) (sensitivity i x y)) -
            K*q*(q/sourcePDF (edge i x y)) ≤ m * variance u := by
    let r := q/mass x y
    have p := centered_bound e (small_cont (sens_cont h i))
    have l : r * cross (center u) (sensitivity i x y) ≤
            |r| * (sd u * sd (sensitivity i x y)) := by
        apply (le_abs_self _).trans
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left p (abs_nonneg _)
    have t := mul_nonneg g.le (sq_nonneg (sd u-|r| * sd (sensitivity i x y)))
    rw [sub_sq,mul_pow,sq_abs,sd_sq e] at t
    unfold r at *
    linarith only [mul_le_mul_of_nonneg_left l g.le,t,outer_second h j g q k]

namespace Path

variable (P : Path) {u : ℝ → ℝ}

def point (i : Bool) := if i then (0:ℝ) else 1

theorem point_mem (i : Bool) : point i ∈ Icc (0:ℝ) 1 := by cases i <;> simp [point]

theorem endpoint_rate (i : Bool) (t : ℝ) :
        P.rate t (point i) =
        portion i P.a P.b P.c P.e / sourcePDF (edge i (P.X t 0) (P.X t 1)) := by
    cases i <;> simp [point,rate,slope,line,edge,portion]

theorem pairing_one (h : Small u) (w : if i then P.b = P.e else P.a = P.c)
        {t : ℝ} (p : t ∈ Ioo (0:ℝ) 1) :
        let x := P.X t 0
        let y := P.X t 1
        cross u (P.rate t) = portion i P.a P.b P.c P.e / mass x y *
            cross u (sensitivity i x y) := by
    rw [P.pairing_rate (Ioo_subset_Icc_self p) h]
    cases i <;> simp only [if_true,Bool.false_eq_true,if_false] at w <;>
        simp [portion,edge,dq,w]

theorem section_cont {f : ℝ → ℝ → ℝ} (h : Continuous (uncurry f)) (s : ℝ) :
        Continuous (fun t => f t s) := h.comp (continuous_id.prodMk continuous_const)

theorem extra_bound (test : ExtraTest i P.a P.b P.c P.e K) :
        mass P.c P.e * variance P.move ≤
            K * |portion i P.a P.b P.c P.e| * |distance i P.a P.b P.c P.e| := by
    let m := mass P.c P.e
    let q := portion i P.a P.b P.c P.e
    let u := center P.move
    let f (t : ℝ) := 2*m*cross u (P.X t) - K*q*P.X t (point i)
    let d (t : ℝ) := 2*m*cross u (P.rate t) - K*q*P.rate t (point i)
    have g : 0 < m := source_Ioo P.after
    have s := P.small_move.centered
    have cf : Continuous f := (continuous_const.mul (P.cross_cont s)).sub
        (continuous_const.mul (section_cont P.cont (point i)))
    have der (t : ℝ) (p : t ∈ Ioo (0:ℝ) 1) : HasDerivAt f (d t) t :=
        ((P.cross_rate s p).const_mul _).sub
            ((P.deriv (Ioo_subset_Icc_self p) (point_mem i)).const_mul _)
    obtain ⟨t,p,v⟩ := exists_hasDerivAt_eq_slope f d zero_lt_one cf.continuousOn der
    have w := Ioo_subset_Icc_self p
    have j := P.increasing w
    obtain ⟨o,h⟩ := test.2.2 _ _ _ ⟨w,P.endpoints w⟩ j
    have l := outer_pair j o g h P.small_move q
    have r : d t ≤ m*variance P.move := by
        unfold d u
        rw [P.pairing_one s test.1 p,P.endpoint_rate]
        exact l
    rw [v,sub_zero,div_one] at r
    have cs : cross u (P.X 1)-cross u (P.X 0) = variance P.move :=
        (P.pairing s).trans (centered_sq P.small_move)
    have z : P.X 1 (point i)-P.X 0 (point i) = distance i P.a P.b P.c P.e := by
        cases i <;> simp [point,distance,edge,P.ends.1,P.ends.2.1,P.ends.2.2.1,P.ends.2.2.2]
    unfold f at r
    have j' := mul_le_mul_of_nonneg_left (le_abs_self
        (q*distance i P.a P.b P.c P.e)) test.2.1
    rw [abs_mul] at j'
    change m * _ ≤ K * |q| * _
    linarith only [j',r,congrArg (fun x => K*q*x) z,congrArg (fun x => m*x) cs]

end Path

end Cal

end

end Witsenhausen.Anchor

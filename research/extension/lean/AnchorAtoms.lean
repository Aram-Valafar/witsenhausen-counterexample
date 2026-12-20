import AnchorPortion

/-! One- and two-atom comparisons. The two atoms may coincide. All
observation charges below are computed at a single real observation. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Cloud

/-- Unnormalized likelihood and its barycenter at a single observation. -/
structure Point where
    p : ℝ
    m : ℝ

def Cloud.point (A : Cloud) (y : ℝ) : Point := ⟨A.den y, A.predict y⟩

namespace Point

def add (a b : Point) : Point :=
    ⟨a.p+b.p,(a.p*a.m + b.p*b.m)/(a.p+b.p)⟩

def square (a : Point) (v : ℝ) := a.p * (v-a.m)^2

def pair (a b : Point) := inward a.p b.p (b.m-a.m)

theorem pair_le (a b : Point) (p : 0 < a.p) (q : 0 ≤ b.p) (x : ℝ) :
        a.pair b ≤ a.square x + b.square x := by
    rw [pair,inward,div_le_iff₀ (by linarith : 0 < a.p+b.p)]
    unfold square
    nlinarith only [sq_nonneg (a.p*(x-a.m)+b.p*(x-b.m))]

theorem pair_nn (a b : Point) (p : 0 < a.p) (q : 0 ≤ b.p) : 0 ≤ a.pair b := by
    unfold pair inward
    positivity

end Point

structure Insertion where
    cut : ℝ
    first : ℝ
    last : ℝ

namespace Insertion

variable (i : Insertion) {s g : ℝ → ℝ}

def send (x : ℝ) := if x < i.cut+7 then i.first else i.last

def replace (s : ℝ → ℝ) (x : ℝ) := if x < i.cut then s x else i.send x

def near (y : ℝ) : Point :=
    ⟨source.real (Ioo i.cut (i.cut+7)) * phi (y-i.first),i.first⟩

def far (y : ℝ) : Point :=
    ⟨source.real (Ioi (i.cut+7)) * phi (y-i.last),i.last⟩

def average (y : ℝ) (a : Point) := ((a.add (i.near y)).add (i.far y)).m

def fee (y : ℝ) (a : Point) :=
    let x := i.average y a
    a.square x + (i.near y).square x + (i.far y).square x

def estimate (A : Cloud) (y : ℝ) := i.average y (A.point y)

theorem measurable (hs : Measurable s) : Measurable (i.replace s) := by
    unfold replace send
    exact Measurable.ite measurableSet_Iio hs
        (Measurable.ite measurableSet_Iio measurable_const measurable_const)

theorem measurable_estimate (A : Cloud) : Measurable (i.estimate A) := by
    have h := A.predict_continuous.measurable
    have k : Measurable A.den := (continuous_iff_continuousAt.mpr
        (fun y => (A.den_deriv y).continuousAt)).measurable
    unfold estimate average Cloud.point Point.add near far
    dsimp
    fun_prop

theorem square (hs : Measurable s) (sq : Integrable (fun x => s x ^ 2) source) :
        Integrable (fun x => i.replace s x ^ 2) source := by
    apply (sq.add (integrable_const (i.first^2+i.last^2))).mono'
        ((i.measurable hs).pow_const 2).aestronglyMeasurable
    refine .of_forall fun x => ?_
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
    simp only [Pi.add_apply, replace, send]
    split_ifs <;> nlinarith only [sq_nonneg (s x),sq_nonneg i.first,sq_nonneg i.last]

theorem travel_eq (s : ℝ → ℝ) : travel (Ioi i.cut) (i.replace s) = travel (Ioi i.cut) i.send := by
    apply lintegral_congr_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    rw [replace,if_neg (mem_Ioi.mp hx).not_gt]

theorem fee_nn (y : ℝ) (a : Point) (h : 0 < a.p) : 0 ≤ i.fee y a := by
    have j := source_Ioo (show i.cut < i.cut+7 by linarith)
    have k := source_Ioi (i.cut+7)
    have := phi_pos (y-i.first)
    have := phi_pos (y-i.last)
    unfold fee Point.square near far
    dsimp
    positivity

end Insertion

variable {s g : ℝ → ℝ}

theorem point_square (hs : Measurable s) (b y v : ℝ) :
        (∫ x in Iio b, likelihoodLoss s y v x ∂source) =
            (leftPop hs b).den y * (leftPop hs b).spread y +
            ((leftPop hs b).point y).square v := by
    have e := (leftPop hs b).raw_square y v
    unfold Cloud.raw at e
    rw [population_integral _ _ (by fun_prop)] at e
    unfold Point.square Cloud.point
    dsimp
    rw [← sub_sq_comm,← mul_add,← e]
    apply setIntegral_congr_fun measurableSet_Iio
    intro x _
    unfold likelihoodLoss
    ring

theorem Insertion.inserted (i : Insertion) (hs : Measurable s)
        (sq : Integrable (fun x => s x^2) source) (y : ℝ) :
        let A := leftPop hs i.cut
        (∫ x, likelihoodLoss (i.replace s) y (i.estimate A y) x ∂source) =
            A.den y * A.spread y + i.fee y (A.point y) := by
    intro A
    let v := i.estimate A y
    let f := likelihoodLoss (i.replace s) y v
    have ig : Integrable f source :=
        likelihoodLoss_integrable (i.measurable hs) (i.square hs sq) y v
    have a : (∫ x in Iio i.cut, f x ∂source) =
            A.den y * A.spread y + (A.point y).square v := by
        rw [← point_square hs]
        apply setIntegral_congr_fun measurableSet_Iio
        intro x hx
        simp [f,likelihoodLoss, Insertion.replace, mem_Iio.mp hx]
    have b : (∫ x in Ioo i.cut (i.cut+7), f x ∂source) = (i.near y).square v := by
        have t (x : ℝ) (hx : x ∈ Ioo i.cut (i.cut+7)) :
                f x = phi (y-i.first) * (v-i.first)^2 := by
            simp [f,likelihoodLoss, Insertion.replace,Insertion.send,hx.1.not_gt,hx.2]
        rw [setIntegral_congr_fun measurableSet_Ioo t,setIntegral_const,smul_eq_mul]
        exact (mul_assoc _ _ _).symm
    have c : (∫ x in Ioi (i.cut+7), f x ∂source) = (i.far y).square v := by
        have t (x : ℝ) (hx : x ∈ Ioi (i.cut+7)) :
                f x = phi (y-i.last) * (v-i.last)^2 := by
            have e := mem_Ioi.mp hx
            simp [f,likelihoodLoss, Insertion.replace,Insertion.send,e.not_gt,
                (show ¬x < i.cut by linarith)]
        rw [setIntegral_congr_fun measurableSet_Ioi t,setIntegral_const,smul_eq_mul]
        exact (mul_assoc _ _ _).symm
    have h := source_parts (show i.cut ≤ i.cut+7 by linarith)
    have d := ig.restrict (s := Ioo i.cut (i.cut+7))
    have j := ig.restrict (s := Ioi (i.cut+7))
    change (∫ x, f x ∂source) = _
    conv_lhs => rw [← h, integral_add_measure (d.add_measure j) ig.restrict,
        integral_add_measure d j,a,b,c]
    change _ = _ + ((A.point y).square v + (i.near y).square v + (i.far y).square v)
    ring

/-- Scalar extremization is local to a single observation. The pair being
varied contains only the likelihood and the first conditional moment. -/
def surcharge (i : Insertion) (S : ℝ → Point → Prop) (y : ℝ) :=
    ⨆ a : {a // S y a}, ENNReal.ofReal (i.fee y a)

def credit (u β : ℝ) (S : ℝ → Point → Prop) (y : ℝ) :=
    ⨅ a : {a // S y a}, ENNReal.ofReal (a.val.pair ⟨β*phi (y-u), u⟩)

theorem Insertion.balance (i : Insertion) (f : Facing s g) (u : ℝ) {β : ℝ}
        (hp : 0 ≤ β) (S : ℝ → Point → Prop) (y : ℝ)
        (j : S y ((leftPop f.measurable i.cut).point y)) :
        portion univ (i.replace s) (i.estimate (leftPop f.measurable i.cut)) y +
            credit u β S y ≤ portion (Iio i.cut) s g y +
                testCharge g u β y + surcharge i S y := by
    let A := leftPop f.measurable i.cut
    let a := A.point y
    let t : {a // S y a} := ⟨a,j⟩
    let b : Point := ⟨β*phi (y-u),u⟩
    have pos : 0 < a.p := A.den_pos y
    have q : 0 ≤ b.p := mul_nonneg hp (phi_pos _).le
    refine (add_le_add le_rfl (iInf_le _ t)).trans ?_
    refine le_trans ?_ (add_le_add le_rfl (le_iSup _ t))
    rw [portion_eq (i.measurable f.measurable) (i.square f.measurable f.square),
        Measure.restrict_univ,i.inserted f.measurable f.square,
        portion_eq f.measurable f.square, point_square f.measurable, testCharge,
        ← ENNReal.ofReal_mul hp,← mul_assoc]
    let c := A.den y * A.spread y
    have hc : 0 ≤ c := mul_nonneg (A.den_pos y).le (A.spread_nn y)
    change ENNReal.ofReal (c + i.fee y a) + ENNReal.ofReal (a.pair b) ≤
        ENNReal.ofReal (c + a.square (g y)) + ENNReal.ofReal (b.square (g y)) +
            ENNReal.ofReal (i.fee y a)
    have ha : 0 ≤ a.square (g y) := mul_nonneg pos.le (sq_nonneg _)
    have hb : 0 ≤ b.square (g y) := mul_nonneg q (sq_nonneg _)
    rw [ENNReal.ofReal_add hc (i.fee_nn y a pos),ENNReal.ofReal_add hc ha, add_right_comm]
    have w := ENNReal.ofReal_le_ofReal (a.pair_le b pos q (g y))
    rw [ENNReal.ofReal_add ha hb] at w
    simpa only [add_assoc] using
        add_le_add_right (add_le_add_left w (ENNReal.ofReal c)) (ENNReal.ofReal (i.fee y a))

theorem Insertion.compare (i : Insertion) (f : Facing s g) (u : ℝ) {β : ℝ}
        (hp : 0 ≤ β) (S : ℝ → Point → Prop)
        (j : ∀ y, S y ((leftPop f.measurable i.cut).point y)) :
        (∫⁻ x in Ioi i.cut, lossAt s g x ∂source) + (∫⁻ y, credit u β S y) ≤
            travel (Ioi i.cut) i.send + ENNReal.ofReal β * ENNReal.ofReal (risk g u) +
                ∫⁻ y, surcharge i S y := by
    rw [← i.travel_eq s]
    exact f.test (i.measurable f.measurable) (i.measurable_estimate _)
        (fun x h => if_pos h) (fun y => i.balance f u hp S y (j y))

end

end Witsenhausen.Anchor

import AnchorPoisson
import AnchorValue

/-! Completing the observation square before any averaging. Its exact
minimum is the real-axis expression in the strip estimate. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

def square (y g t : ℝ) := phi (y-t)*(g-t)^2
def payment (A : Cloud) (y g : ℝ) := ∫ t, square y g t ∂A.μ
def defect (A : Cloud) (y g : ℝ) := A.num y-g*A.den y

theorem expansion (A : Cloud) (y g : ℝ) :
        payment A y g = valueAt A y + (defect A y g)^2/A.den y := by
    have r : payment A y g = A.raw (fun t => t^2) y - 2*g*A.num y + g^2*A.den y := by
        unfold payment Cloud.raw Cloud.num Cloud.den
        rw [← integral_const_mul,← integral_const_mul,← integral_sub
            (A.raw_int (moderate_pow 2) y) ((A.num_int y).const_mul _),
            ← integral_add (by exact
                (A.raw_int (moderate_pow 2) y).sub ((A.num_int y).const_mul _))
                ((A.den_int y).const_mul _)]
        refine integral_congr_ae (ae_of_all _ fun t => ?_)
        unfold square
        ring
    rw [r,valueAt,defect]
    have := A.den_pos y
    field_simp
    ring

theorem at_best (A : Cloud) (y : ℝ) :
        payment A y (A.predict y) = valueAt A y := by
    rw [expansion,defect,mul_comm (A.predict _),A.den_mul,sub_self]
    simp

theorem best (A : Cloud) (y u : ℝ) :
        valueAt A y ≤ payment A y u := by
    rw [expansion]
    exact le_add_of_nonneg_right (div_nonneg (sq_nonneg _) (A.den_pos _).le)

theorem nonneg (A : Cloud) (y : ℝ) : 0 ≤ valueAt A y := by
    rw [← at_best]
    exact integral_nonneg (fun _ => mul_nonneg (phi_pos _).le (sq_nonneg _))

theorem Bounded.value_int (d : Bounded A B) : Integrable (valueAt A) := by
    have m : Continuous (valueAt A) := by
        have r : Continuous (A.raw fun t => t^2) :=
            continuous_iff_continuousAt.mpr fun y =>
                (A.raw_deriv (moderate_pow 2) y).continuousAt
        exact r.sub (((continuous_iff_continuousAt.mpr fun y =>
            (A.num_deriv y).continuousAt).pow 2).div (continuous_iff_continuousAt.mpr fun y =>
                (A.den_deriv y).continuousAt) (fun y => (A.den_pos _).ne'))
    refine ((marginal A).const_mul (B^2)).mono' m.aestronglyMeasurable ?_
    filter_upwards with y
    rw [Real.norm_eq_abs,abs_of_nonneg (nonneg A y)]
    apply le_trans (best A y 0)
    rw [Cloud.den,← integral_const_mul]
    refine integral_mono_ae (d.integral (by unfold square; fun_prop))
        ((A.den_int y).const_mul _) (d.support.mono ?_)
    intro t k
    rw [square,zero_sub,neg_sq,mul_comm]
    exact mul_le_mul_of_nonneg_right (sq_le_sq.mpr (k.trans (le_abs_self _))) (phi_pos _).le

theorem retained (hs : Measurable s) (live : 0 < source.real S)
        (b : 0 < B) (k : ∀ᵐ x ∂source.restrict S, |s x| ≤ B) :
        Bounded (population hs live) B := by
    refine ⟨b,?_,?_⟩
    · rw [population_mass]
      exact (measureReal_mono (subset_univ S)).trans_eq (by simp)
    exact (ae_map_iff hs.aemeasurable (measurableSet_le
        (by fun_prop : Measurable fun x : ℝ => |x|) measurable_const)).mpr k

theorem payment_eq (hs : Measurable s) (live : 0 < source.real S) (y u : ℝ) :
        payment (population hs live) y u = ∫ x in S, likelihoodLoss s y u x ∂source :=
    population_integral hs live (f := square y u) (by unfold square; fun_prop)

/-! Restrict both losses in the extended nonnegative cost. In the other
direction a Borel receiver attains the full real-axis integral. -/

def move (x t : ℝ) := (t-x)^2/25

def expense (s : ℝ → ℝ) (S : Set ℝ) := ∫ x in S, move x (s x) ∂source

theorem move_int (hs : Measurable s) (k : Integrable (fun x => s x ^ 2) source) :
        Integrable (fun x => move x (s x)) source := by
    have i := (memLp_two_iff_integrable_sq hs.aestronglyMeasurable).mpr k
    have j : MemLp id 2 source := memLp_id_gaussianReal' _ (by norm_num)
    exact ((i.sub j).integrable_sq).div_const 25

theorem expense_pos (s : ℝ → ℝ) (S : Set ℝ) : 0 ≤ expense s S :=
    integral_nonneg fun _ => div_nonneg (sq_nonneg _) (by norm_num)

theorem movement_eq (hs : Measurable s) (k : Integrable (fun x => s x ^ 2) source) :
        movement s = ENNReal.ofReal (expense s univ) := by
    have i := (memLp_two_iff_integrable_sq hs.aestronglyMeasurable).mpr k
    have j : MemLp id 2 source := memLp_id_gaussianReal' _ (by norm_num)
    have t : Integrable (fun x => (s x-x)^2) source := (i.sub j).integrable_sq
    rw [movement,← ofReal_integral_eq_lintegral_ofReal t
        (ae_of_all _ fun _ => sq_nonneg _),expense,Measure.restrict_univ]
    simp only [move,integral_div]
    simp only [div_eq_inv_mul,ENNReal.ofReal_mul
        (show (0:ℝ) ≤ (25:ℝ)⁻¹ by norm_num)]
    rw [ENNReal.ofReal_inv_of_pos (by norm_num)]
    norm_num

theorem floor (k : Regular p) (live : 0 < source.real S) (y : ℝ) :
        ENNReal.ofReal (valueAt (population p.measurable_signal live) y) ≤
            observed p.signal p.receiver y := by
    refine (ENNReal.ofReal_le_ofReal (best _ _ (p.receiver y))).trans ?_
    rw [payment_eq,ofReal_integral_eq_lintegral_ofReal
        (likelihoodLoss_integrable p.measurable_signal k.square _ _).integrableOn
        (ae_of_all _ (likelihoodLoss_nonneg _ _ _))]
    exact setLIntegral_le_lintegral _ _

theorem lower (k : Regular p) (live : 0 < source.real S)
        (d : Bounded (population p.measurable_signal live) B)
        (q : GridTest m h B a η) :
        expense p.signal S + grid m h (valueAt (population p.measurable_signal live)) ≤
            (cost p).toReal + η := by
    let A := population p.measurable_signal live
    have e : expense p.signal S ≤ expense p.signal univ := by
        rw [expense,expense,Measure.restrict_univ]
        exact setIntegral_le_integral (move_int p.measurable_signal k.square)
            (ae_of_all _ fun _ => div_nonneg (sq_nonneg _) (by norm_num))
    have z : expense p.signal S + (∫ y, valueAt A y) ≤ (cost p).toReal := by
        apply (ENNReal.ofReal_le_iff_le_toReal k.finite_cost).mp
        rw [observed_cost,movement_eq p.measurable_signal k.square,
            ENNReal.ofReal_add (expense_pos _ _) (integral_nonneg (nonneg A)),
            ofReal_integral_eq_lintegral_ofReal d.value_int (ae_of_all _ (nonneg A))]
        exact add_le_add (ENNReal.ofReal_le_ofReal e) (lintegral_mono (floor k live))
    linarith only [z,(abs_le.mp (q.exact_bound d)).1]

theorem all_live : 0 < source.real univ := by simp

def full (hs : Measurable s) := population hs all_live

def witness (hs : Measurable s) : Policy :=
    ⟨s,(full hs).predict,hs,(continuous_iff_continuousAt.mpr fun x =>
        ((full hs).predict_deriv x).continuousAt).measurable⟩

theorem achieved (hs : Measurable s) (k : Integrable (fun x => s x^2) source) (y : ℝ) :
        observed s (full hs).predict y = ENNReal.ofReal (valueAt (full hs) y) := by
    rw [← at_best,full,payment_eq,Measure.restrict_univ,
        ofReal_integral_eq_lintegral_ofReal (likelihoodLoss_integrable hs k _ _)
            (ae_of_all _ (likelihoodLoss_nonneg _ _ _))]
    rfl

theorem full_cost (hs : Measurable s) (k : Integrable (fun x => s x^2) source)
        (d : Bounded (full hs) B) :
        cost (witness hs) =
        ENNReal.ofReal (expense s univ + ∫ y, valueAt (full hs) y) := by
    rw [observed_cost,ENNReal.ofReal_add (expense_pos _ _) (integral_nonneg (nonneg _)),
        ofReal_integral_eq_lintegral_ofReal d.value_int (ae_of_all _ (nonneg _))]
    exact congrArg₂ (· + ·) (movement_eq hs k) (lintegral_congr (achieved hs k))

end Frozen

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

variable {U : Set ℝ}

/-! Half-line reduction using almost-everywhere symmetry. Neither the
value at the origin nor the representatives at the cuts affect the identity. -/

structure Mirrors (s : ℝ → ℝ) (S U : Set ℝ) : Prop where
    measurable : Measurable s
    odd : s =ᵐ[source] reflect s
    full : (-·) ⁻¹' S = S
    left : source.restrict (((-·) ⁻¹' U)) + source.restrict U = source.restrict S

namespace Mirrors

theorem inner (hs : Measurable s) (o : s =ᵐ[source] reflect s) (p : 0 < R) :
        Mirrors s (Ioo (-R) R) (Ioo 0 R) := by
    refine ⟨hs,o,?_,?_⟩
    · ext x
      simp [and_comm]
    have a : (-·) ⁻¹' (Ioo (0:ℝ) R) = Ioo (-R) 0 := by
        ext x
        simp
    rw [a,source_inside,source_inside,source_inside,← Measure.restrict_union
        (by exact disjoint_left.mpr fun _ h k => k.1.not_ge h.2) measurableSet_Ioc,
        Ioc_union_Ioc_eq_Ioc (neg_nonpos.mpr p.le) p.le]

theorem whole (hs : Measurable s) (o : s =ᵐ[source] reflect s) :
        Mirrors s univ (Ioi 0) := by
    refine ⟨hs,o,preimage_univ,?_⟩
    rw [show (-·) ⁻¹' (Ioi (0:ℝ)) = Iio 0 by ext; simp,source_split,Measure.restrict_univ]

variable (d : Mirrors s S U)

include d

theorem turn (Y : Set ℝ) {f : ℝ → ℝ → ℝ} (m : Measurable (uncurry f)) :
        (∫ x in Y, f x (s x) ∂source) =
        ∫ x in ((-·) ⁻¹' Y), f (-x) (-s x) ∂source := by
    have t : Measurable (fun x => f x (s x)) := m.comp (measurable_id.prodMk d.measurable)
    rw [Cal.neg_source,integral_map measurable_neg.aemeasurable t.aestronglyMeasurable]
    refine integral_congr_ae ?_
    filter_upwards [ae_restrict_of_ae d.odd] with x e
    rw [e,reflect,neg_neg]

theorem split {f : ℝ → ℝ → ℝ} (m : Measurable (uncurry f))
        (k : Integrable (fun x => f x (s x)) source) :
        (∫ x in S, f x (s x) ∂source) =
        (∫ x in U, f x (s x) ∂source) + ∫ x in U, f (-x) (-s x) ∂source := by
    rw [← d.left,integral_add_measure k.integrableOn k.integrableOn,add_comm,
        d.turn ((-·) ⁻¹' U) m,preimage_preimage,show (fun x : ℝ => - -x) = id by ext; simp,
        preimage_id]

theorem half {f : ℝ → ℝ → ℝ} (m : Measurable (uncurry f))
        (k : Integrable (fun x => f x (s x)) source)
        (e : ∀ x v, f (-x) (-v) = f x v) :
        (∫ x in S, f x (s x) ∂source) = 2*∫ x in U, f x (s x) ∂source := by
    rw [d.split m k,two_mul]
    simp only [e]

theorem den (live : 0 < source.real S) (y : ℝ) :
        (population d.measurable live).den (-y) = (population d.measurable live).den y := by
    rw [population_den,population_den,
        d.turn S (f := fun _ t => phi (-y-t)) (by unfold uncurry; fun_prop),d.full]
    simp only [neg_sub_neg,← neg_sub y,phi_even]

theorem num (live : 0 < source.real S) (y : ℝ) :
        (population d.measurable live).num (-y) = -(population d.measurable live).num y := by
    rw [population_num,population_num,d.turn S (f := fun _ t => t*phi (-y-t))
        (by unfold uncurry; fun_prop),d.full,← integral_neg]
    simp only [neg_sub_neg,← neg_sub y,phi_even,neg_mul]

end Mirrors

end Frozen

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

variable {g : Fin m → ℝ} {U : Set ℝ}

/-! The frozen price is even. Its excess over the reoptimized grid
is twice the sum of squared gains on strictly positive sites. -/

def price (h : ℝ) (g : Fin m → ℝ) (x t : ℝ) :=
    move x t + h*(square 0 0 t +
        ∑ j, (square (site h j) (g j) t + square (-site h j) (-g j) t))

def paid (h : ℝ) (g : Fin m → ℝ) (A : Cloud) :=
    h*(payment A 0 0 + ∑ j,
        (payment A (site h j) (g j) + payment A (-site h j) (-g j)))

def normGain (A : Cloud) (h y : ℝ) := Real.sqrt (h/A.den y)
def gain (A : Cloud) (h : ℝ) (g : Fin m → ℝ) (j : Fin m) :=
    normGain A h (site h j) * defect A (site h j) (g j)

theorem price_cont (h : ℝ) (g : Fin m → ℝ) : Continuous (uncurry (price h g)) := by
    unfold uncurry price move square
    fun_prop

theorem price_even (h : ℝ) (g : Fin m → ℝ) (x v : ℝ) :
        price h g (-x) (-v) = price h g x v := by
    have e (y t : ℝ) : square (-y) (-t) (-v) = square y t v := by
        unfold square
        rw [neg_sub_neg,neg_sub_neg,← neg_sub y v,phi_even,sub_sq_comm]
    have f (y t : ℝ) : square y t (-v) = square (-y) (-t) v := by
        simpa only [neg_neg] using e (-y) (-t)
    have a : square 0 0 (-v) = square 0 0 v := by simpa using e 0 0
    unfold price move
    rw [a,neg_sub_neg,sub_sq_comm]
    congr 3
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [e,f,add_comm]

theorem price_int (hs : Measurable s) (k : Integrable (fun x => s x^2) source)
        (h : ℝ) (g : Fin m → ℝ) :
        Integrable (fun x => price h g x (s x)) source :=
    (move_int hs k).add (((likelihoodLoss_integrable hs k 0 0).add (integrable_finset_sum _
        (fun j _ => (likelihoodLoss_integrable hs k (site h j) (g j)).add
            (likelihoodLoss_integrable hs k (-site h j) (-g j))))).const_mul h)

theorem total (hs : Measurable s) (k : Integrable (fun x => s x^2) source)
        (live : 0 < source.real S) (h : ℝ) (g : Fin m → ℝ) :
        (∫ x in S, price h g x (s x) ∂source) =
        expense s S + paid h g (population hs live) := by
    have q (y v : ℝ) : Integrable (fun x => square y v (s x)) (source.restrict S) :=
        (likelihoodLoss_integrable hs k y v).integrableOn
    have r (j : Fin m) (_ : j ∈ Finset.univ) : Integrable
            (fun x => square (site h j) (g j) (s x) + square (-site h j) (-g j) (s x))
            (source.restrict S) := (q _ _).add (q _ _)
    unfold price paid expense
    rw [integral_add (move_int hs k).integrableOn
            (by exact ((q 0 0).add (integrable_finset_sum _ r)).const_mul h),
        integral_const_mul,integral_add (q 0 0) (integrable_finset_sum _ r),integral_finset_sum _ r]
    simp only [integral_add (q _ _) (q _ _),payment_eq]
    rfl

theorem gain_eq (A : Cloud) (p : 0 < h) (g : Fin m → ℝ) (j : Fin m) :
        (gain A h g j)^2 = h * ((defect A (site h j) (g j))^2 / A.den (site h j)) := by
    rw [gain,normGain,mul_pow,Real.sq_sqrt (div_nonneg p.le (A.den_pos _).le)]
    ring

theorem Mirrors.expand (d : Mirrors s S U) (live : 0 < source.real S)
        (p : 0 < h) (g : Fin m → ℝ) :
        let A := population d.measurable live
        paid h g A = grid m h (valueAt A) + 2 * ∑ j, (gain A h g j)^2 := by
    intro A
    have z : A.num 0 = 0 := by
        have i := d.num live 0
        rw [neg_zero] at i
        exact eq_zero_of_neg_eq i.symm
    have a : payment A 0 0 = valueAt A 0 := by rw [expansion,defect,z]; simp
    have b (x t : ℝ) : defect A (-x) (-t) = -defect A x t := by
        have e : A.num (-x) = -A.num x := d.num live x
        have f : A.den (-x) = A.den x := d.den live x
        rw [defect,defect,e,f]
        ring
    rw [paid,grid,a,mul_add,mul_add h,add_assoc,add_right_inj,Finset.mul_sum,Finset.mul_sum,
        Finset.mul_sum,← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [expansion,expansion,b,neg_sq,gain_eq A p,show A.den (-site h j) = _ from d.den live _]
    ring

/-! The lower and upper half-line identities. Both signs of every
residual enter the same normalized posterior square. -/

def both (y t : ℝ) := phi (y-t)+phi (y+t)

def residual (y u t : ℝ) := Panel.term y u t + Panel.term y u (-t)

namespace Mirrors

variable (d : Mirrors s S U) (l : 0 < source.real S)

include d l

theorem signal (y : ℝ) :
        (population d.measurable l).den y = ∫ x in U, both y (s x) ∂source := by
    have a := kernel_integrable d.measurable y
    have b := kernel_integrable d.measurable.neg y
    rw [population_den,d.split (f := fun _ t => phi (y-t)) (by unfold uncurry; fun_prop) a,
        ← integral_add a.integrableOn b.integrableOn]
    simp only [both,sub_neg_eq_add]

theorem centered (y u : ℝ) :
        defect (population d.measurable l) y u = ∫ x in U, residual y u (s x) ∂source := by
    have a := Panel.term_int d.measurable y u
    have b := Panel.term_int d.measurable.neg y u
    unfold residual
    rw [integral_add a.integrableOn b.integrableOn,
        ← d.split (f := fun _ t => Panel.term y u t) (by unfold uncurry Panel.term; fun_prop) a]
    simp only [Panel.term,sub_mul,integral_sub (numerator_integrable d.measurable y).integrableOn
        ((kernel_integrable d.measurable y).integrableOn.const_mul _),integral_const_mul,
        defect,population_num,population_den]

theorem half_cost (k : Integrable (fun x => s x^2) source) (w : 0 < h) (g : Fin m → ℝ) :
        let A := population d.measurable l
        2*(∫ x in U, price h g x (s x) ∂source) =
            expense s S + grid m h (valueAt A) + 2*∑ j, (gain A h g j)^2 := by
    intro A
    rw [← d.half (price_cont h g).measurable (price_int d.measurable k h g) (price_even h g),
        total d.measurable k l,d.expand l w,add_assoc]

end Mirrors

theorem savings (k : Regular p) (o : OddCanonical p) (live : 0 < R)
        (d : Bounded (population p.measurable_signal (source_Ioo (neg_lt_self live))) B)
        (q : GridTest m h B a η) (g : Fin m → ℝ) :
        let A := population p.measurable_signal (source_Ioo (neg_lt_self live))
        (∫ x in Ioo 0 R, price h g x (p.signal x) ∂source) -
            ∑ j, (gain A h g j)^2 ≤ ((cost p).toReal + η)/2 := by
    have i := Mirrors.inner p.measurable_signal o.1 live
    intro A
    exact (sub_le_iff_le_add.mpr (by
        linarith! only [i.half_cost (source_Ioo (neg_lt_self live)) k.square q.pitch g,
            lower k _ d q]))

theorem possible (hs : Measurable s) (o : s =ᵐ[source] reflect s)
        (k : Integrable (fun x => s x^2) source) (d : Bounded (full hs) B)
        (q : GridTest m h B a η) (g : Fin m → ℝ) :
        cost (witness hs) ≤ ENNReal.ofReal
            (2*(∫ x in Ioi 0, price h g x (s x) ∂source) + η) := by
    have i := Mirrors.whole hs o
    rw [full_cost hs k d]
    apply ENNReal.ofReal_le_ofReal
    have r : 0 ≤ ∑ j, (gain (full hs) h g j)^2 := Finset.sum_nonneg (fun _ _ => sq_nonneg _)
    linarith! only [i.half_cost all_live k q.pitch g,(abs_le.mp (q.exact_bound d)).2,r]

end Frozen

end

end Witsenhausen.Anchor

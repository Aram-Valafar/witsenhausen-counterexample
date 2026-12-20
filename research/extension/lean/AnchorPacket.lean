import AnchorAtoms

/-! Scalar outer bounds on the retained likelihood and its first
moment. Two unbounded populations may be pooled for a remote charge.
The nearest population keeps its ordinary mean and variance. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Cloud

variable {s : ℝ → ℝ} {a b c d y l r : ℝ} {A : Cloud}

theorem add_point (hs : Measurable s) (e : a < b) (y : ℝ) :
        ((leftPop hs a).point y).add ((middlePop hs e).point y) =
            (leftPop hs b).point y := by
    have sum {f : ℝ → ℝ} (i : Integrable f source) :
            (∫ x in Iio a, f x ∂source) + (∫ x in Ioo a b, f x ∂source) =
                ∫ x in Iio b, f x ∂source := by
        rw [← integral_add_measure i.integrableOn i.integrableOn,source_cut e.le]
    unfold Point.add Cloud.point
    dsimp
    rw [Cloud.den_mul,Cloud.den_mul]
    unfold Cloud.predict
    simp only [leftPop,middlePop,population_den,population_num]
    rw [sum (kernel_integrable hs y),sum (numerator_integrable hs y)]

structure Point.Remote (m r y : ℝ) (x : Point) : Prop where
    pos : 0 < x.p
    end_le : x.m ≤ r
    density : x.p ≤ m * phi (y-x.m)

theorem Cloud.remote (A : Cloud) (y : ℝ) (h : ∀ᵐ x ∂A.μ, x ≤ r) :
        Point.Remote A.mass r y (A.point y) :=
    ⟨A.den_pos _,A.predict_le h _,A.den_upper _⟩

theorem remote_left (m : Monotone s) (h : leftLim s a ≤ r) (y : ℝ) :
        Point.Remote (source.real (Iio a)) r y ((leftPop m.measurable a).point y) := by
    rw [← population_mass m.measurable (source_Iio a)]
    exact Cloud.remote _ _ ((pop_behind m a).mono fun _ j => j.trans h)

theorem remote_middle (m : Monotone s) (h : leftLim s b ≤ r) (e : a < b) (y : ℝ) :
        Point.Remote (source.real (Ioo a b)) r y ((middlePop m.measurable e).point y) := by
    rw [← population_mass m.measurable (source_Ioo e)]
    exact Cloud.remote _ _ ((pop_support m e).bound.mono fun _ j => j.2.trans h)

/-- A quadratic majorant on the signal interval can test either moment
or a linear combination of the two. All five coefficients are scalars. -/
def Point.Moments (m l r c v y : ℝ) (x : Point) :=
    ∀ i j u w k : ℝ, (∀ t ∈ Icc l r,
        i * phi (y-t) + j * (t * phi (y-t)) ≤ u + w * t + k * (t-c)^2) →
        i * x.p + j * (x.p * x.m) ≤ m * (u + w*c + k*v)

theorem Cloud.Within.moments (h : A.Within l r) (y : ℝ) :
        Point.Moments A.mass l r A.center A.variance y (A.point y) := by
    intro i j u w k t
    have a := (A.den_int y).const_mul i
    have b := (A.num_int y).const_mul j
    have c := h.int.const_mul w
    have f : Integrable (fun x => (x-A.center)^2) A.μ := h.integrable (by fun_prop)
    have g : Integrable (fun x => u + w*x) A.μ := (integrable_const _).add c
    have z := integral_mono_ae (a.add b)
        (((integrable_const u).add c).add (f.const_mul k)) (h.bound.mono t)
    simp only [Pi.add_apply] at z
    rw [integral_add a b, integral_add g (f.const_mul k),
        integral_add (integrable_const _) c, integral_const_mass, integral_const_mul,
        integral_const_mul, integral_const_mul, integral_const_mul,
        ← A.mass_mul_center, ← A.mass_mul_variance] at z
    change i*A.den y + j*(A.den y*A.predict y) ≤ _
    rw [A.den_mul]
    exact z.trans_eq (by ring)

structure Point.Local (m l r c v y : ℝ) (x : Point) extends Point.Remote m r y x where
    left : l ≤ x.m
    lower : m * (phi (y-c) * Real.exp (-(v/2))) ≤ x.p
    moments : Point.Moments m l r c v y x

theorem Cloud.Within.local_point (h : A.Within l r) (y : ℝ) :
        Point.Local A.mass l r A.center A.variance y (A.point y) :=
    ⟨A.remote _ (h.bound.mono fun _ j => j.2),(h.predict y).1,h.den_lower y,h.moments y⟩

theorem Cloud.Within.enlarge (h : A.Within l r) (j : a ≤ l) (k : r ≤ b) :
        A.Within a b :=
    ⟨j.trans (h.lt.trans k), h.bound.mono fun _ z => ⟨j.trans z.1,z.2.trans k⟩⟩

/-- A level bound alone, or a level bound with a preceding gap. -/
def pooled (b r : ℝ) := Point.Remote (source.real (Iio b)) r

def divided (a b d l r y : ℝ) (x : Point) :=
    pooled b r y x ∧ ∃ u v : Point, pooled a d y u ∧
        Point.Remote (source.real (Ioo a b)) r y v ∧ l ≤ v.m ∧ u.add v = x

theorem divided_ok (m : Monotone s) (h : a < b)
        (hd : leftLim s a ≤ d) (hl : l ≤ rightLim s a) (hr : leftLim s b ≤ r)
        (y : ℝ) : divided a b d l r y ((leftPop m.measurable b).point y) :=
    ⟨remote_left m hr y,_,_,remote_left m hd y,remote_middle m hr h y,
        hl.trans ((pop_support m h).predict y).1,add_point m.measurable h y⟩

/-- Ordinary scalar data about the retained source. The optional extra cut
is used only for the distant part of the third exterior comparison. -/
structure History where
    fromCut : ℝ
    toCut : ℝ
    earlierMax : ℝ
    low : ℝ
    high : ℝ
    mean : ℝ
    variance : ℝ
    extra : Option (ℝ × ℝ) := none

namespace History

variable (h : History)

def back (y : ℝ) (x : Point) :=
    pooled h.fromCut h.earlierMax y x ∧
        ∀ a d, h.extra = some (a,d) → ∃ u v : Point,
            pooled a d y u ∧ Point.Remote (source.real (Ioo a h.fromCut))
                h.earlierMax y v ∧ u.add v = x

def range (y : ℝ) (x : Point) :=
    pooled h.toCut h.high y x ∧ ∃ u v : Point, h.back y u ∧
        Point.Local (source.real (Ioo h.fromCut h.toCut))
            h.low h.high h.mean h.variance y v ∧ u.add v = x

structure Tracks (s : ℝ → ℝ) (m : Monotone s) : Prop where
    lt : h.fromCut < h.toCut
    behind : leftLim s h.fromCut ≤ h.earlierMax
    low_le : h.low ≤ rightLim s h.fromCut
    high_ge : leftLim s h.toCut ≤ h.high
    average : h.mean = (middlePop m.measurable lt).center
    spread : h.variance = (middlePop m.measurable lt).variance
    prior : ∀ a d, h.extra = some (a,d) → a < h.fromCut ∧ leftLim s a ≤ d

theorem included {m : Monotone s} (t : h.Tracks s m) (y : ℝ) :
        h.range y ((leftPop m.measurable h.toCut).point y) := by
    have w := (pop_support m t.lt).enlarge t.low_le t.high_ge
    refine ⟨remote_left m t.high_ge y, _,_,⟨remote_left m t.behind y,?_⟩,?_,
        add_point m.measurable t.lt y⟩
    · intro a d k
      obtain ⟨p,q⟩ := t.prior a d k
      exact ⟨_,_,remote_left m q y,remote_middle m t.behind p y,add_point m.measurable p y⟩
    · rw [t.average,t.spread,← population_mass m.measurable (source_Ioo t.lt)]
      exact w.local_point y

end History

end

end Witsenhausen.Anchor

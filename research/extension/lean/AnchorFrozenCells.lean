import AnchorFrozenModel

/-! Finite scalar tests on real cut and outgoing-action boxes. The two
quadrature tests use pointwise bounds, with no unknown function as input. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

variable {T : Cuts n} {P : Model n m}

open scoped Interval

structure Windows (n : ℕ) where
    cuts : Fin n → ℝ × ℝ
    starts : Slot n → ℝ × ℝ

structure Layout (n : ℕ) where
    cuts : Cuts n
    outgoing : Slot n → ℝ

def Windows.accepts (W : Windows n) (X : Layout n) :=
    (∀ k, X.cuts k ∈ Icc (W.cuts k).1 (W.cuts k).2) ∧
    (∀ i, X.outgoing i ∈ Icc (W.starts i).1 (W.starts i).2)

def Layout.box (X : Layout n) (R : ℝ) (i : Slot n) (x t : ℝ) :=
    if b : i.val < 6 then
        let k : Reference.Index := ⟨i.val,b⟩
        let v := stop X.cuts R i
        let u := if i.val = 0 then -v else start X.cuts i
        let z := nominal k u v x
        |t - Reference.signal k 0 z| ≤ profileRadius k z
    else
        t ∈ Icc (X.outgoing i) (X.outgoing i + (x-start X.cuts i)/23)

/-- Uniform upper bounds for half-gradients, the associated mass-scaled
charges and half-ties, and lower bounds for cut curvature in probability. -/
structure Fees (n : ℕ) where
    G : Slot n → ℝ
    H : Fin n → ℝ
    c : Fin n → ℝ
    debit : Slot n → ℝ

def Model.score (P : Model n m) (r : Fees n) (i : Slot n) (x t : ℝ) :=
    P.priceDiff i x t + 2*r.G i*|t-P.curve i x|

structure PriceTests (P : Model n m) (X : Layout n) (r : Fees n) (B : ℝ) : Prop where
    width : ∀ i x, x ∈ part X.cuts P.R i → ∀ u, X.box P.R i x u → |u| ≤ B
    gradient : ∀ i, 0 ≤ r.G i
    quadratic : ∀ i x, x ∈ part X.cuts P.R i → ∀ u, X.box P.R i x u →
        (u-P.curve i x)^2 ≤ P.score r i x u
    charge : ∀ i, r.G i * Real.sqrt (source.real (part X.cuts P.R i)) ≤ r.debit i
    slopes : ∀ k, 0 < r.c k
    ties : ∀ k, |P.fee k (P.cuts k)| ≤ 2*r.H k
    steep : ∀ k z, z ∈ [[P.cuts k,X.cuts k]] →
        2*r.c k*sourcePDF z ≤ deriv (P.fee k) z

/-- The unnormalized column bounds for one positive grid site. -/
structure Column (n : ℕ) where
    lower : Slot n → ℝ
    profile : Slot n → ℝ
    sweep : Fin n → ℝ

def Column.den (c : Column n) := ∑ i, c.lower i

def floorMass (S : Set ℝ) (box : ℝ → ℝ → Prop) (y : ℝ) :=
    ∫⁻ x in S, ⨅ u : {t // box x t}, ENNReal.ofReal (both y u.val) ∂source

structure ColumnTests (P : Model n m) (X : Layout n) (r : Fees n)
        (j : Fin m) (c : Column n) : Prop where
    density : 0 < c.den
    panel : ∀ i, ENNReal.ofReal (c.lower i) ≤
        floorMass (part X.cuts P.R i) (X.box P.R i) (P.siteAt j)
    signs : ∀ i, 0 ≤ c.profile i
    integral : ∀ i, coefficient (part X.cuts P.R i) (X.box P.R i) (P.score r i)
        (P.change j i) ≤ ENNReal.ofReal (c.profile i ^ 2)
    positive : ∀ k, 0 ≤ c.sweep k
    chord : ∀ k x, x ∈ [[P.cuts k,X.cuts k]] → |P.swap j k x| ≤ c.sweep k

def vector (f : Slot n → ℝ) (g : Fin n → ℝ) (i : Fin (n+1+n)) :=
    Sum.elim f g (finSumFinEquiv.symm i)

def Fees.linear (r : Fees n) :=
    vector r.debit (fun k => r.H k / Real.sqrt (r.c k))

def Column.Z (c : Column n) (r : Fees n) (h : ℝ) (i : Fin (n+1+n)) :=
    Real.sqrt (h/c.den) * vector c.profile (fun k => c.sweep k / Real.sqrt (r.c k)) i

end Frozen

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

variable {T : Cuts n} {P : Model n m}

variable {X : Layout n} {r : Fees n} {c : Column n} {i : Slot n} {j : Fin m}
variable {W : Windows n}

/-! The optimizer enters the pointwise envelopes on every open piece.
The finite cut set may be omitted for the support estimate. -/

structure Inside (P : Model n m) (X : Layout n) (s : ℝ → ℝ) : Prop where
    pieces : valid X.cuts P.R
    in_box : ∀ i x, x ∈ part X.cuts P.R i → X.box P.R i x (s x)

theorem cover_parts (p : 0 < x) (k : x < R) (e : ∀ i, x ≠ T i) :
        ∃ i : Slot n, x ∈ part T R i := by
    suffices h : ∀ j, x < stop T R j → ∃ i : Slot n, x ∈ part T R i by
        exact h (Fin.last n) (by simpa [stop] using k)
    intro j
    induction j using Fin.induction with
    | zero =>
        intro b
        exact ⟨0,by simpa [start] using p,b⟩
    | succ i h =>
        intro b
        rcases lt_or_gt_of_ne (e i) with w|w
        · exact h (by simpa [stop] using w)
        exact ⟨i.succ,by simpa [start] using w,b⟩

theorem avoid (T : Cuts n) :
        ∀ᵐ x ∂source, x ≠ 0 ∧ (∀ i, x ≠ T i) ∧ ∀ i, -x ≠ T i := by
    haveI := no_atoms
    have k (y : ℝ) : ∀ᵐ x ∂source, x ≠ y := by rw [ae_iff]; simp
    have a := ae_all_iff.mpr fun i => k (T i)
    have b := ae_all_iff.mpr fun i => k (-T i)
    filter_upwards [k 0,a,b] with x q m e
    exact ⟨q,m,fun i h => e i (by linarith)⟩

theorem Inside.keep (d : Inside P X s) (k : PriceTests P X r B) (p : 0 < P.R)
        (e : 0 < B) (hs : Measurable s) (o : s =ᵐ[source] reflect s) :
        Bounded (population hs (source_Ioo (neg_lt_self p))) B := by
    refine retained hs _ e ?_
    filter_upwards [ae_restrict_of_ae o,ae_restrict_of_ae (avoid X.cuts),
        ae_restrict_mem measurableSet_Ioo] with x m a b
    rcases lt_or_gt_of_ne a.1 with w|w
    · obtain ⟨i,v⟩ := cover_parts (neg_pos.mpr w) (neg_lt.mp b.1) a.2.2
      rw [m,reflect,abs_neg]
      exact k.width i _ v _ (d.in_box i _ v)
    obtain ⟨i,v⟩ := cover_parts w b.2 a.2.1
    exact k.width i _ v _ (d.in_box i _ v)

theorem Inside.den (d : Inside P X s) (h : Mirrors s (Ioo (-P.R) P.R) (Ioo 0 P.R))
        (p : 0 < P.R) (w : ColumnTests P X r j c) :
        c.den ≤ (population h.measurable (source_Ioo (neg_lt_self p))).den (P.siteAt j) := by
    have l := both_int h.measurable (P.siteAt j)
    rw [h.signal,cut_up p d.pieces l]
    refine Finset.sum_le_sum fun i _ => ?_
    have b (x : ℝ) := (both_pos (P.siteAt j) (s x)).le
    apply (ENNReal.ofReal_le_ofReal_iff (integral_nonneg b)).mp
    rw [ofReal_integral_eq_lintegral_ofReal l.integrableOn (ae_of_all _ b)]
    refine (w.panel i).trans (lintegral_mono_ae ?_)
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x a
    exact iInf_le (fun u : {t // X.box P.R i x t} =>
        ENNReal.ofReal (both (P.siteAt j) u.val)) ⟨s x,d.in_box i x a⟩

/-! A common squared action coordinate controls both loss and likelihood.
The same estimate on a subinterval recovers the outgoing trace later. -/

def profile (P : Model n m) (X : Layout n) (r : Fees n) (s : ℝ → ℝ) (i : Slot n) :=
    Real.sqrt (∫ x in part X.cuts P.R i, P.score r i x (s x) ∂source)

def slip (P : Model n m) (X : Layout n) (r : Fees n) (k : Fin n) :=
    Real.sqrt (r.c k) * |Cal.dq (P.cuts k) (X.cuts k)|

def coordinates (P : Model n m) (X : Layout n) (r : Fees n) (s : ℝ → ℝ) :=
    vector (profile P X r s) (slip P X r)

def debit (L V : ℝ) := V^2-2*L*V

namespace Inside

variable (d : Inside P X p.signal) (q : PriceTests P X r B) (k : Regular p)

theorem abs_int (k : Regular p) (P : Model n m) (T : Cuts n) (i : Slot n) :
        IntegrableOn (fun x => |p.signal x-P.curve i x|) (part T P.R i) source := by
    have a := ((memLp_two_iff_integrable_sq
        p.measurable_signal.aestronglyMeasurable).mpr k.square).integrable (by norm_num)
    exact (a.integrableOn.sub (local_int (P.cont i) _ _ _)).abs

theorem score_int (k : Regular p) (P : Model n m) (X : Layout n) (r : Fees n)
        (i : Slot n) :
        IntegrableOn (fun x => P.score r i x (p.signal x)) (part X.cuts P.R i) source :=
    (P.price_int i p.measurable_signal k.square _).add
        ((abs_int k P _ i).const_mul _)

include d q

theorem square (i : Slot n) :
        ∀ᵐ x ∂source.restrict (part X.cuts P.R i),
            |p.signal x-P.curve i x|^2 ≤ P.score r i x (p.signal x) := by
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x w
    rw [sq_abs]
    exact q.quadratic i x w _ (d.in_box i x w)

theorem positive (i : Slot n) :
        ∀ᵐ x ∂source.restrict (part X.cuts P.R i), 0 ≤ P.score r i x (p.signal x) :=
    (d.square q i).mono fun _ e => (sq_nonneg _).trans e

theorem profile_sq (i : Slot n) :
        profile P X r p.signal i^2 =
        ∫ x in part X.cuts P.R i, P.score r i x (p.signal x) ∂source :=
    Real.sq_sqrt (integral_nonneg_of_ae (d.positive q i))

include k

theorem average (i : Slot n) {S : Set ℝ} (u : S ⊆ part X.cuts P.R i) :
        (∫ x in S, |p.signal x-P.curve i x| ∂source) ≤
            Real.sqrt (source.real S)*profile P X r p.signal i := by
    have m := score_int k P X r i
    exact (le_abs_self _).trans (square_average (m.mono_set u)
        ((abs_int k P _ i).mono_set u)
        (ae_restrict_of_ae_restrict_of_subset u (d.square q i))
        (integral_mono_measure (Measure.restrict_mono u le_rfl) (d.positive q i) m))

theorem price (i : Slot n) :
        debit (r.debit i) (profile P X r p.signal i) ≤
        ∫ x in part X.cuts P.R i, P.priceDiff i x (p.signal x) ∂source := by
    have b := mul_le_mul_of_nonneg_left (d.average q k i Subset.rfl) (q.gradient i)
    have a := mul_le_mul_of_nonneg_right (q.charge i)
        (show 0 ≤ profile P X r p.signal i from Real.sqrt_nonneg _)
    rw [debit,d.profile_sq q]
    unfold Model.score
    rw [integral_add (P.price_int i p.measurable_signal k.square _)
        ((abs_int k P _ i).const_mul _),integral_const_mul]
    linarith only [a,b]

theorem response (f : ColumnTests P X r j c) (i : Slot n) :
        |∫ x in part X.cuts P.R i, P.change j i x (p.signal x) ∂source| ≤
            c.profile i * profile P X r p.signal i := by
    refine column (s := p.signal) (score_int k P X r i)
        (P.change_int j i p.measurable_signal _) ?_ (d.positive q i) ?_
        (f.signs i) (f.integral i)
    · exact (ae_restrict_mem measurableSet_Ioo).mono (d.in_box i)
    filter_upwards [d.square q i] with x a
    intro m
    have e : p.signal x = P.curve i x := by
        rw [m,sq_abs] at a
        exact sub_eq_zero.mp (sq_eq_zero_iff.mp (a.antisymm (sq_nonneg _)))
    rw [e,Model.change,Model.target,sub_self]

end Inside

end Frozen

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

variable {T : Cuts n} {P : Model n m}

variable {X : Layout n} {r : Fees n} {c : Column n} {i : Slot n} {j : Fin m}
variable {W : Windows n}

/-! One vector containing the action and probability coordinates.
Use a finite equivalence to retain their exact cardinality. -/

theorem vector_sum (F : ℝ → ℝ → ℝ) (b v : Slot n → ℝ) (a w : Fin n → ℝ) :
        (∑ i, F (vector b a i) (vector v w i)) =
        (∑ i, F (b i) (v i)) + ∑ k, F (a k) (w k) := by
    rw [← (finSumFinEquiv (m := n+1) (n := n)).sum_comp, Fintype.sum_sum_type]
    simp [vector]

theorem vector_nonneg {b : Slot n → ℝ} {a : Fin n → ℝ}
        (hb : ∀ i, 0 ≤ b i) (ha : ∀ k, 0 ≤ a k) (i : Fin (n+1+n)) :
        0 ≤ vector b a i := by
    unfold vector
    cases finSumFinEquiv.symm i with
    | inl j => exact hb j
    | inr j => exact ha j

theorem ColumnTests.sign (d : ColumnTests P X r j c) (i : Fin (n+1+n)) :
        0 ≤ c.Z r P.h i :=
    mul_nonneg (Real.sqrt_nonneg _) (vector_nonneg d.signs
        (fun k => div_nonneg (d.positive k) (Real.sqrt_nonneg _)) _)

theorem cancellation {y w z : ℝ} (k : 0 < z) :
        y/Real.sqrt z * (Real.sqrt z * w) = y*w := by
    rw [← mul_assoc,div_mul_cancel₀ _ (Real.sqrt_pos.mpr k).ne']

theorem PriceTests.cut_fee (q : PriceTests P X r B) (k : Fin n) :
        debit (r.H k/Real.sqrt (r.c k)) (slip P X r k) ≤
        ∫ z in P.cuts k..X.cuts k, P.fee k z ∂source := by
    rw [debit,slip,mul_pow,Real.sq_sqrt (q.slopes k).le,sq_abs,
        mul_assoc 2,cancellation (q.slopes k),← mul_assoc]
    exact moving_cut (P.fee_diff k) (q.ties k) (q.steep k)

theorem ColumnTests.cut_col (h : ColumnTests P X r j c) (q : PriceTests P X r B)
        (k : Fin n) :
        |∫ z in P.cuts k..X.cuts k, P.swap j k z ∂source| ≤
        c.sweep k/Real.sqrt (r.c k)*slip P X r k := by
    rw [slip,cancellation (q.slopes k)]
    exact prob_bound (h.chord k)

theorem Inside.sum_debit (d : Inside P X p.signal) (q : PriceTests P X r B)
        (k : Regular p) (e : 0 < P.R) (z : valid P.cuts P.R) :
        (∑ i, debit (r.linear i) (coordinates P X r p.signal i)) ≤
        (∫ x in Ioo 0 P.R, Frozen.price P.h P.g x (p.signal x) ∂source) - P.base/2 := by
    rw [Model.reprice e z d.pieces p.measurable_signal k.square,add_sub_cancel_left,
        Fees.linear,coordinates,vector_sum]
    exact add_le_add (Finset.sum_le_sum (fun i _ => d.price q k i))
        (Finset.sum_le_sum (fun i _ => q.cut_fee i))

end Frozen

namespace Frozen

variable {A : Cloud} {B a h x y R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

variable {T : Cuts n} {P : Model n m}

variable {X : Layout n} {r : Fees n} {c : Column n} {i : Slot n} {j : Fin m}
variable {W : Windows n}

variable (d : Inside P X p.signal) (q : PriceTests P X r B) (k : Regular p)
variable (o : OddCanonical p) (e : 0 < P.R) (z : valid P.cuts P.R)
variable (w : ColumnTests P X r j c)

/-! Bound each signed observation by the same coordinate vector that
appears in the cost, then normalize using the competing density. -/

def retainedCloud (p : Policy) (e : 0 < P.R) :=
    population p.measurable_signal (source_Ioo (neg_lt_self e))

include d q k o e z w

theorem numerator :
        |defect (retainedCloud p e) (P.siteAt j) (P.g j)| ≤
        ∑ i, vector c.profile (fun k => c.sweep k/Real.sqrt (r.c k)) i *
            coordinates P X r p.signal i := by
    rw [retainedCloud,Model.recompute e z d.pieces
        (Mirrors.inner p.measurable_signal o.1 e),coordinates,vector_sum (· * ·)]
    refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
    · exact (Finset.abs_sum_le_sum_abs _ _).trans
          (Finset.sum_le_sum (fun i _ => d.response q k w i))
    exact (Finset.abs_sum_le_sum_abs _ _).trans
        (Finset.sum_le_sum (fun i _ => w.cut_col q i))

theorem projection (h : 0 < P.h) :
        |gain (retainedCloud p e) P.h P.g j| ≤
        ∑ i, c.Z r P.h i * coordinates P X r p.signal i := by
    have b : c.den ≤ (retainedCloud p e).den (P.siteAt j) :=
        d.den (Mirrors.inner p.measurable_signal o.1 e) e w
    have r : normGain (retainedCloud p e) P.h (P.siteAt j) ≤ Real.sqrt (P.h/c.den) :=
        Real.sqrt_le_sqrt (div_le_div_of_nonneg_left h.le w.density b)
    rw [gain,abs_mul,normGain,abs_of_nonneg (Real.sqrt_nonneg _)]
    apply le_trans (mul_le_mul_of_nonneg_right r (abs_nonneg _))
    refine (mul_le_mul_of_nonneg_left (numerator d q k o e z w) (Real.sqrt_nonneg _)).trans_eq ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => (mul_assoc _ _ _).symm

omit w in
theorem difference (g : GridTest m P.h B a η) {base : ℝ} (l : base ≤ P.base)
        (b : 0 < B) :
        (∑ i, debit (r.linear i) (coordinates P X r p.signal i)) -
        ∑ j, gain (retainedCloud p e) P.h P.g j ^ 2 ≤
            ((cost p).toReal-base+η)/2 := by
    have u := d.sum_debit q k e z
    have v := savings k o e (d.keep q e b p.measurable_signal o.1) g P.g
    unfold retainedCloud
    linarith only [u,v,l]

end Frozen

end

end Witsenhausen.Anchor

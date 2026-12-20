import Batteries.Tactic.OpenPrivate
import Discharge.CoreShrinkWitness
import Discharge.Exp
import Discharge.CoreStepsCert.ReferenceEnergy

/-! Dual estimates for the two scalar quadratures of a physical row.
The two signed Bayes balances and all moment coefficients use one support
function on each panel. The middle panel occurs in both orientations, so
each copy contributes half of its balance term.

The final two theorems are conditional on compact estimates. Both omit
the observation tails outside [-56,56]. The secant estimate charges those
tails proportionally to its step. Quadrature.Block joins intervals, and
the coefficient defect is tested once against the shared moments.
Interior.LocalBound controls action uncertainty on a nominal panel.
ReceiverBox.rectangle interpolates in the receiver difference and in the
common receiver. Active.correction needs only eight powers in each band.
Envelope.Baseline.Estimate.compact removes the nominal score and charges
its residual only to the ordinary absolute price.
Bayes.centered eliminates the linear receiver error. Bayes.transport_sum
integrates the affine transport to a boundary term, and residual_formula
isolates the nonlinear part of each joint Gaussian weight. Bayes.Estimate
also integrates the nominal observation shift and action derivative, so
only the quadratic seam cost remains in the local action price.
Gram.Verified.compact reduces the linear response to one matrix of
Hermite integrals shared by all boxes. Gram.point isolates the Taylor
remainders at an arbitrary site without a sign restriction on the step.
Gram.Sampling.sample_error reduces each Gram entry to the common
1/800 observation lattice on [0,56], with absolute error at most 2e-18. -/

open MeasureTheory Filter Set
open scoped ENNReal

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert

open Parameters Reference CentralNorm Panel

noncomputable section

set_option maxHeartbeats 2000000

/-- An upper bound obtained from an integrable majorant. The sets of
admissible values themselves need not be measurable. -/
def Upper (μ : Measure ℝ) (S : ℝ → ℝ → Prop) (q : ℝ) : Prop :=
    ∃ f : ℝ → ℝ, Integrable f μ ∧ (∀ᵐ x ∂μ, ∀ y, S x y → y ≤ f x) ∧
        (∫ x, f x ∂μ) ≤ q

theorem Upper.bound {μ : Measure ℝ} {S : ℝ → ℝ → Prop} {z q : ℝ}
        (h : Upper μ S q) (b : Quad.Below μ S z) : z ≤ q := by
    obtain ⟨f, hi, hf, hq⟩ := h
    have e : ENNReal.ofReal z + (∫⁻ x, ENNReal.ofReal (-f x) ∂μ) ≤
            ENNReal.ofReal (-z) + (∫⁻ x, ENNReal.ofReal (f x) ∂μ) := by
        refine le_trans (add_le_add le_rfl (lintegral_mono_ae ?_))
            (b.trans (add_le_add le_rfl (lintegral_mono_ae ?_)))
        · filter_upwards [hf] with x hx
          exact le_iInf fun y => ENNReal.ofReal_le_ofReal (neg_le_neg (hx _ y.property))
        filter_upwards [hf] with x hx
        exact iSup_le fun y => ENNReal.ofReal_le_ofReal (hx _ y.property)
    have p := Quad.signed_finite hi
    have n := Quad.signed_finite (f := fun x => -f x) hi.neg
    have t := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨ENNReal.ofReal_ne_top,p⟩) e
    rw [ENNReal.toReal_add ENNReal.ofReal_ne_top n, ENNReal.toReal_add ENNReal.ofReal_ne_top p,
        ENNReal.toReal_ofReal', ENNReal.toReal_ofReal'] at t
    refine le_trans ?_ hq
    rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part hi]
    rcases le_total 0 z with hz | hz
    · rw [max_eq_left hz, max_eq_right (neg_nonpos.mpr hz)] at t
      linarith only [t]
    rw [max_eq_right hz, max_eq_left (neg_nonneg.mpr hz)] at t
    linarith only [t]

abbrev Charges := Bool → Index → Bool → ℝ

def share (i : Index) : ℝ := if i = 0 then 1/2 else 1

def pairing (C M : Moments) : ℝ := ∑ l, ∑ i, ∑ r, dot (C l i r) (M l i r)

def Panels (K : Model) (b : Request) (t u : Edges) (y Y g G α β : ℝ)
        (C : Moments) (B : Charges) : Prop :=
    ∀ l i r, Upper Shape.uniform (fun z value => ∃ v w : ℝ,
        allowed K b t u l (.face i r z) (v,0) (w,0) ∧
        value = (α * share i) * (wt t l i r z * row y g l v) +
            (β * share i) * (wt u l i r z * row Y G l w) +
            weighted i r z (C l i r) (speeds b.two t u l (.face i r z) (v,0) (w,0)))
        (B l i r)

def charge (a A : Bool → ℝ) (α β : ℝ) (B : Charges) : ℝ :=
    (∑ l, ∑ i, ∑ r, B l i r) + α * (∑ l, a l) + β * (∑ l, A l)

private theorem balance {v : Reading} (h : v.Balanced) :
        (∑ l, ∑ i, share i * v.band l i) = -(∑ l, v.ray l) := by
    have part (l : Bool) : (∑ i, share i * v.band l i) =
            (1/2 : ℝ) * v.band l 0 + (∑ i : Fin 5, v.band l i.succ) := by
        rw [Fin.sum_univ_succ]
        simp [share]
    simp only [part, Fintype.sum_bool]
    have a := h false
    have b := h true
    unfold Reading.half at a b
    linarith only [a,b]

variable {K : Model} {b : Request} {t u : Edges} {M : Moments}
    {y Y : ℝ} {v w : Reading} {α β : ℝ} {C : Moments} {B : Charges}

/-- Eliminate the auxiliary split of each band before applying either
balance, keeping the common action pair in the moment and balance terms. -/
theorem panels_bound (h : Readings K b t u M y Y v w)
        (p : Panels K b t u y Y v.g w.g α β C B) :
        pairing C M ≤ charge v.ray w.ray α β B := by
    have part (l : Bool) (i : Index) :
            α * (share i * v.band l i) + β * (share i * w.band l i) +
                (∑ r, dot (C l i r) (M l i r)) ≤ ∑ r, B l i r := by
        obtain ⟨f, g, hv, hw, hj⟩ := h.core l i
        rw [hv, hw, ← mul_assoc, ← mul_assoc β, Finset.mul_sum, Finset.mul_sum,
            ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
        exact Finset.sum_le_sum fun r _ =>
            (p l i r).bound (hj r (α * share i) (β * share i) (C l i r))
    have hs := Finset.sum_le_sum (s := Finset.univ) fun l _ =>
        Finset.sum_le_sum (s := Finset.univ) fun i _ => part l i
    simp only [Finset.sum_add_distrib, ← Finset.mul_sum, balance h.sum.1, balance h.sum.2] at hs
    unfold pairing charge
    linarith only [hs]

def Single (l : Bool) (h y g α q : ℝ) : Prop :=
    ∀ a ∈ Icc (44.441:ℝ) 44.709, Upper (source.restrict (Ioi h))
        (fun x z => ∃ v, (∃ u, admissible h a x u ∧ v = row y g l u) ∧ z = α * v) q

theorem single_bound {l : Bool} {h g r q : ℝ}
        (p : Single l h y g α q) (h' : Ray l h y g r) : α * r ≤ q := by
    obtain ⟨a, ha, hu⟩ := h'
    exact (p a ha).bound (hu α)

/-- Evaluate both observations on the same exterior law, paying once for
its change under the bounded Lipschitz estimate. -/
def Coupled (l : Bool) (h y g Y G d α β q : ℝ) : Prop :=
    ∃ c, Dual l Y G c ∧ ∀ a ∈ Icc (44.441:ℝ) 44.709, Upper (source.restrict (Ioi h))
        (fun x z => ∃ u, admissible h a x u ∧ z = α*row y g l u + β*row Y G l u)
        (q - |β| * (c * (d * survival 40.312)))

theorem coupled_bound {l : Bool} {h g r G R d q : ℝ}
        (p : Coupled l h y g Y G d α β q) (h' : RayGap l h y g r Y G R d) :
        α * r + β * R ≤ q := by
    obtain ⟨c, hc, hq⟩ := p
    obtain ⟨a, ha, m, hm, he⟩ := h'
    have hj := (hq a ha).bound (he α β)
    have hk := mul_le_mul_of_nonneg_left (hm c hc) (abs_nonneg β)
    rw [← abs_mul] at hk
    linarith only [hj, (abs_le.mp hk).1]

def Exterior (b : Request) (t u : Edges) (y Y g G α β : ℝ) (q : Bool → ℝ) : Prop :=
    ∀ l, (∃ p, Single l (t l 5) y g α p ∧ Single l (u l 5) Y G β (q l - p)) ∨
        (b.two = true ∧ Coupled l (t l 5) y g Y G b.ext α β (q l))

def total (B : Charges) (q : Bool → ℝ) : ℝ :=
    (∑ l, ∑ i, ∑ r, B l i r) + ∑ l, q l

theorem total_bound {q : Bool → ℝ} (h : Readings K b t u M y Y v w)
        (p : Panels K b t u y Y v.g w.g α β C B)
        (e : Exterior b t u y Y v.g w.g α β q) : pairing C M ≤ total B q := by
    refine (panels_bound h p).trans ?_
    rw [charge, total, add_assoc, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine add_le_add le_rfl (Finset.sum_le_sum fun l _ => ?_)
    rcases e l with ⟨a, hl, hr⟩ | ⟨ht, hm⟩
    · linarith only [single_bound hl (h.laws l).1, single_bound hr (h.laws l).2]
    exact coupled_bound hm (h.pair l ht)

/-- All constraints on the two scalar receiver values implied by
zero moment multipliers. No auxiliary band or ray values are needed. -/
def Receivers (K : Model) (b : Request) (t u : Edges) (y Y g G : ℝ) : Prop :=
    ∀ α β B q, Panels K b t u y Y g G α β 0 B →
        Exterior b t u y Y g G α β q → 0 ≤ total B q

theorem receivers (h : Readings K b t u M y Y v w) :
        Receivers K b t u y Y v.g w.g := by
    intro α β B q p e
    simpa [pairing, dot] using total_bound h p e

/-- At a fixed observation, one may choose both balance multipliers after
seeing the scalar receiver variables. The moment coefficients must already
be fixed because they will be integrated against the common moments. -/
def Support (K : Model) (b : Request) (t u : Edges) (l : Bool) (s : Site) (v w : Pair)
        (σ y : ℝ) (C : Moments) (f : ℝ) : Prop :=
    ∀ g G, Receivers K b t u (obs t l y) (obs u l y) g G →
        ∃ α β B q, Panels K b t u (obs t l y) (obs u l y) g G α β C B ∧
            Exterior b t u (obs t l y) (obs u l y) g G α β q ∧
            total B q - σ * diff b.two (score t l s v y g) (score u l s w y G) * phi y ≤ f

theorem support_bound {l : Bool} {s : Site} {v w : Pair} {σ z f : ℝ}
        (h : Support K b t u l s v w σ y C f) (hz : possible K b t u M l s v w y z) :
        (-σ) * z * phi y ≤ f - pairing C M := by
    obtain ⟨g, G, hg, rfl⟩ := hz
    obtain ⟨α, β, B, q, p, e, he⟩ := h g.g G.g (receivers hg)
    linarith only [total_bound hg p e, he]

/-- One signed noise integral controls both prices. The phase correction
is fixed before the endpoints and is charged only to the second price. -/
def limit (R : Prices) (s : Site) (σ e : ℝ) : ℝ :=
    min (R.ordinary s.row) (R.phase s.row + σ * e)

def coefficient (K : Model) (l : Bool) (s : Site) (j : Feature) : ℝ :=
    match s with
    | .face i r z =>
        ∑ k, basis i (coord i r z) k * K.gram (l,.inl (i,k)) j
    | .seam m => K.gram (l,.inr m) j

def linear (K : Model) (l : Bool) (s : Site) : Moments :=
    fun h i _ k => coefficient K l s (h,.inl (i,k))

private theorem response_dot (K : Model) (l : Bool) (s : Site) (D : Edges) (M : Moments) :
        K.response D M l s = ∑ j, coefficient K l s j * columns D M j := by
    cases s with
    | seam => rfl
    | face =>
        simp only [Model.response, Model.field, coefficient, Finset.mul_sum, Finset.sum_mul,
            mul_assoc]
        rw [Finset.sum_comm]

theorem response_split (K : Model) (l : Bool) (s : Site) (D : Edges) (M : Moments) :
        K.response D M l s = K.response D 0 l s + pairing (linear K l s) M := by
    simp only [response_dot, Fintype.sum_prod_type, Fintype.sum_sum_type, columns, Pi.zero_apply,
        pairing, linear, dot, Fintype.sum_bool, add_zero, mul_zero, Finset.sum_const_zero,
        zero_add, mul_add, Finset.sum_add_distrib]
    ring

/-- The coefficient error is shared across observations and is charged
only once. Its price can be obtained from the moment constraints alone,
without computing the integral of the coefficient field exactly. -/
def defect (C : ℝ → Moments) (σ : ℝ) (A : Moments) : Moments :=
    fun l i r k => -σ * A l i r k - ∫ y, C y l i r k ∂volume

def IntegrableCoeffs (C : ℝ → Moments) : Prop :=
    ∀ l i r k, Integrable (fun y => C y l i r k) volume

theorem integrated {C : ℝ → Moments} (h : IntegrableCoeffs C) (σ : ℝ) (A M : Moments) :
        Integrable (fun y => pairing (C y) M) volume ∧
        pairing (defect C σ A) M =
            -σ * pairing A M - (∫ y, pairing (C y) M ∂volume) := by
    have h1 (l i r k) (_ : k ∈ Finset.univ) := (h l i r k).mul_const (M l i r k)
    have h2 (l i r) (_ : r ∈ Finset.univ) := integrable_finset_sum _ (h1 l i r)
    have h3 (l i) (_ : i ∈ Finset.univ) := integrable_finset_sum _ (h2 l i)
    have h4 (l) (_ : l ∈ Finset.univ) := integrable_finset_sum _ (h3 l)
    refine ⟨integrable_finset_sum _ h4, ?_⟩
    simp only [pairing, dot, defect, integral_finset_sum _ h4, integral_finset_sum _ (h3 _),
        integral_finset_sum _ (h2 _ _), integral_finset_sum _ (h1 _ _ _),
        integral_mul_const, sub_mul, mul_assoc, Finset.mul_sum, Finset.sum_sub_distrib]

/-- All balance multipliers vanish in the test for the mean defect. -/
def Correction (K : Model) (b : Request) (t u : Edges) (A : Moments) (B : Charges) : Prop :=
    Panels K b t u 0 0 0 0 0 0 A B

theorem Correction.bound {A : Moments} (h : Correction K b t u A B)
        (p : Readings K b t u M y Y v w) :
        pairing A M ≤ ∑ l, ∑ i, ∑ r, B l i r := by
    have hp : Panels K b t u y Y v.g w.g 0 0 A B := by
        simpa only [Correction, Panels, zero_mul, zero_add] using h
    simpa only [charge, zero_mul, add_zero] using panels_bound p hp

open ProbabilityTheory in
private theorem noise_upper {S : ℝ → ℝ → Prop} {f : ℝ → ℝ} {p : ℝ}
        (hi : Integrable f volume)
        (hf : ∀ᵐ y ∂volume, ∀ z, S y z → z * phi y ≤ f y) (hp : (∫ y, f y) ≤ p) :
        Upper noise S p := by
    have eq : (fun y => phi y * (f y / phi y)) = f := by
        funext y
        exact mul_div_cancel₀ _ (phi_pos _).ne'
    refine ⟨fun y => f y / phi y, ?_, ?_, ?_⟩
    · rw [noise, gaussianReal_of_var_ne_zero _ one_ne_zero,
          integrable_withDensity_iff_integrable_smul' (measurable_gaussianPDF _ _)
            (.of_forall fun _ => gaussianPDF_lt_top)]
      simp only [toReal_gaussianPDF, smul_eq_mul]
      change Integrable (fun y => phi y * (f y / phi y)) volume
      rwa [eq]
    · apply (gaussianReal_absolutelyContinuous _ one_ne_zero).ae_le
      filter_upwards [hf] with y hy
      exact fun z hz => (le_div_iff₀ (phi_pos y)).mpr (hy z hz)
    rwa [Lateral.Budget.normal,eq]

def Bounds (K : Model) (b : Request) (R : Prices) : Prop :=
    ∀ s : Site, s.Valid → ∃ c d : ℝ, ∀ t u, Endpoints K b t u →
        ∀ l v w, sitePair K b t u l s v w → ∀ σ : ℝ, (σ = 1 ∨ σ = -1) →
        ∃ (C : ℝ → Moments) (f : ℝ → ℝ) (B : Charges),
            Integrable f volume ∧
            (∀ᵐ y ∂volume, Support K b t u l s v w σ y (C y) (f y)) ∧
            IntegrableCoeffs C ∧ Correction K b t u (defect C σ (linear K l s)) B ∧
            σ * residual K b t u 0 l s v w 0 + (∫ y, f y ∂volume) + (∑ l, ∑ i, ∑ r, B l i r) ≤
                limit R s σ (evenPart b.two c d (phaseAt t l) (phaseAt u l))

theorem rows_of_bounds {R : Prices} (h : Bounds K b R) : RowTests K b R := by
    intro s hs
    obtain ⟨c, d, hh⟩ := h s hs
    refine ⟨c, d, ?_⟩
    intro t u ht M l v w hv exists_at z hz
    obtain ⟨_, _, _, hread, _⟩ := exists_at 0
    let e := evenPart b.two c d (phaseAt t l) (phaseAt u l)
    have signed (σ : ℝ) (hσ : σ = 1 ∨ σ = -1) :
            σ * residual K b t u M l s v w z ≤ limit R s σ e := by
        obtain ⟨C, f, B, hi, hp, he, hm, hq⟩ := hh t u ht l v w hv σ hσ
        obtain ⟨ht', hc⟩ := integrated he σ (linear K l s) M
        have hupp := hm.bound hread
        have hu : Upper noise
                (fun y a => ∃ z, possible K b t u M l s v w y z ∧ a = (-σ)*z)
                ((∫ y, f y ∂volume) - ∫ y, pairing (C y) M ∂volume) := by
            refine noise_upper (hi.sub ht') ?_ (le_of_eq (integral_sub hi ht'))
            filter_upwards [hp] with y hy
            rintro _ ⟨_, h', rfl⟩
            exact support_bound hy h'
        have hb := hu.bound (hz (-σ))
        change _ ≤ limit R s σ e at hq
        rw [hc] at hupp
        unfold Panel.residual Model.applied at hq ⊢
        rw [response_split K l s _ M]
        linarith only [hq,hb,hupp]
    have pos := signed 1 (.inl rfl)
    have neg := signed (-1) (.inr rfl)
    rw [limit, le_min_iff] at pos neg
    constructor
    · rw [abs_le]
      constructor <;> linarith only [pos.1,neg.1]
    change |residual K b t u M l s v w z - e| ≤ _
    rw [abs_le]
    constructor <;> linarith only [pos.2,neg.2]

/-- Project the observation onto the exterior action interval. The distance
from the observation to an admissible action splits at this projection. -/
def edge (y : ℝ) := max 44.44 y
def gap (y : ℝ) := edge y - y
def height (y g : ℝ) := |edge y - g|
def size (y g : ℝ) := phi (gap y) * (height y g + 1)
def sensitivity (y g : ℝ) := phi (gap y) * (1 + (gap y + 1) * (height y g + 1))

theorem gap_nonneg (y : ℝ) : 0 ≤ gap y := sub_nonneg.mpr (le_max_right _ _)

private theorem shift_bounds (a d : ℝ) (ha : 0 ≤ a) (hd : 0 ≤ d) :
        phi (a+d) ≤ phi a ∧ d * phi (a+d) ≤ phi a ∧ d^2 * phi (a+d) ≤ phi a := by
    have h := Real.add_one_le_exp (d^2/4)
    have hs := pow_le_pow_left₀ (by positivity : 0 ≤ d^2/4 + 1) h 2
    rw [← Real.exp_nat_mul, show ((2:ℕ):ℝ)*(d^2/4) = d^2/2 by push_cast; ring] at hs
    have h2 : d^2 ≤ Real.exp (d^2/2) := by
        nlinarith only [hs, sq_nonneg (d^2-4)]
    have h1 : d ≤ Real.exp (d^2/2) := by
        nlinarith only [Real.add_one_le_exp (d^2/2), sq_nonneg (d-1)]
    have he : Real.exp (d^2/2) * phi (a+d) ≤ phi a := by
        rw [phi_exp (a+d), phi_exp a, mul_left_comm, ← Real.exp_add]
        apply mul_le_mul_of_nonneg_left _ (phi_pos 0).le
        exact Real.exp_le_exp.mpr (by nlinarith only [mul_nonneg ha hd])
    have aux (x : ℝ) (hx : x ≤ Real.exp (d^2/2)) : x * phi (a+d) ≤ phi a :=
        (mul_le_mul_of_nonneg_right hx (phi_pos _).le).trans he
    exact ⟨by simpa using aux 1 (Real.one_le_exp (by positivity)), aux d h1, aux _ h2⟩

private theorem exterior_bounds (y g : ℝ) {u : ℝ} (hu : 44.441 ≤ u) :
        phi (y-u) ≤ phi (gap y) ∧ |term y g u| ≤ size y g ∧
        |(u-g) * (y-u) * phi (y-u)| ≤ phi (gap y) * ((gap y+1) * (height y g+1)) := by
    let d := |u - edge y|
    have hd : 0 ≤ d := abs_nonneg _
    have ha := gap_nonneg y
    have eq : |y-u| = gap y + d := by
        unfold d gap edge
        rcases le_total 44.44 y with h | h
        · rw [max_eq_right h, sub_self, zero_add, abs_sub_comm]
        rw [max_eq_left h, abs_of_nonpos (by linarith), abs_of_nonneg (by linarith)]
        ring
    have hp : phi (y-u) = phi (gap y + d) := by
        rw [← eq]
        rcases le_total 0 (y-u) with h | h
        · rw [abs_of_nonneg h]
        rw [abs_of_nonpos h, phi_even]
    have h0 : 0 ≤ height y g := abs_nonneg _
    have h1 : |u-g| ≤ d + height y g := abs_sub_le _ _ _
    obtain ⟨p, q, r⟩ := shift_bounds _ _ ha hd
    have aux := mul_le_mul_of_nonneg_right h1 (phi_pos (gap y+d)).le
    refine ⟨hp.le.trans p, ?_, ?_⟩
    · rw [term, abs_mul, abs_of_pos (phi_pos _), hp, size]
      nlinarith only [aux, q, mul_le_mul_of_nonneg_left p h0]
    rw [abs_mul, abs_mul, abs_of_pos (phi_pos _), hp, eq]
    refine (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right h1
        (add_nonneg ha hd)) (phi_pos _).le).trans ?_
    linarith only [r, mul_le_mul_of_nonneg_left p (mul_nonneg ha h0),
        mul_le_mul_of_nonneg_left q ha, mul_le_mul_of_nonneg_left q h0]

private theorem term_lipschitz (y g : ℝ) {u v : ℝ} (hu : 44.441 ≤ u) (hv : 44.441 ≤ v) :
        |term y g u - term y g v| ≤ sensitivity y g * |u-v| := by
    let f (x : ℝ) := phi (y-x) + (x-g) * (y-x) * phi (y-x)
    have der (x : ℝ) (_ : x ∈ Ici (44.441:ℝ)) :
            HasDerivWithinAt (term y g) (f x) (Ici 44.441) x := by
        apply HasDerivAt.hasDerivWithinAt
        apply (((hasDerivAt_id' x).sub_const g).mul
            ((phi_deriv (y-x)).comp x ((hasDerivAt_id' x).const_sub y))).congr_deriv
        dsimp only [f, Function.comp_apply]
        ring
    have hb (x : ℝ) (hx : x ∈ Ici (44.441:ℝ)) : ‖f x‖ ≤ sensitivity y g := by
        obtain ⟨he, _, ht⟩ := exterior_bounds y g hx
        rw [Real.norm_eq_abs, sensitivity, mul_add, mul_one]
        exact (abs_add_le _ _).trans (add_le_add (by rw [abs_of_pos (phi_pos _)]; exact he) ht)
    simpa only [Real.norm_eq_abs] using
        (convex_Ici (44.441:ℝ)).norm_image_sub_le_of_norm_hasDerivWithin_le
            der hb (mem_Ici.mpr hv) (mem_Ici.mpr hu)

private theorem orient_row (l : Bool) (y g u : ℝ) :
        row y g l u = orient l (term (orient l y) (orient l g) u) := by
    cases l
    · rfl
    simp only [row, term, orient, if_true]
    rw [show -y-u = -(y - -u) by ring, phi_even]
    ring

theorem ray_dual (l : Bool) (y g : ℝ) :
        Dual l y g (sensitivity (orient l y) (orient l g)) := by
    have ha := gap_nonneg (orient l y)
    have hh : 0 ≤ height (orient l y) (orient l g) := abs_nonneg _
    have hp := phi_pos (gap (orient l y))
    refine ⟨by unfold sensitivity; positivity, ?_, ?_⟩
    · intro u hu
      rw [orient_row, orient_abs]
      apply (exterior_bounds _ _ hu).2.1.trans
      unfold size sensitivity
      exact mul_le_mul_of_nonneg_left (by nlinarith only [ha,mul_nonneg ha hh]) hp.le
    intro u v hu hv
    rw [orient_row, orient_row, orient_sub, orient_abs]
    exact term_lipschitz _ _ hu hv

private theorem tail_le {t E U : ℝ} (ht : 0 < t)
        (e : Real.exp (-(t^2/2)) ≤ E)
        (u : 0.398942281 * E * (8 + t^2 * (9 + t^2)) / (t * (15 + t^2 * (10 + t^2))) ≤ U) :
        Q t ≤ U := by
    apply Q_le_of (N := [8,0,9,0,1]) (D := [0,15,0,10,0,1]) (R := [0,7,0,1]) (c := 120)
        ht (by norm_num) (by norm_num) (by norm_num) (by simp only [pe]; positivity)
        (fun x => by simp only [pe]; ring) (fun x => by simp only [pe,pd,padd]; ring)
        (by norm_num) e
    convert u using 2 <;> simp only [pe] <;> ring

theorem exterior_mass : survival 40.312 ≤ 3.740548e-16 := by
    rw [survival_eq]
    exact tail_le (E := 7.672401e-15) (by norm_num) (by exp_bound) (by norm_num)

theorem strip_mass : 2.641706e-16 ≤ survival 40.432 - survival 41.612 := by
    rw [survival_eq, survival_eq]
    have lo : 3.0727063e-16 ≤ Q (40.432/5) := by
        exact le_Q_of (N := [0,33,0,14,0,1]) (D := [15,0,45,0,15,0,1])
            (R := [15,0,12,0,1]) (c := -720) (E := 6.320788e-15)
            (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [pe])
            (fun x => by simp only [pe]; ring) (fun x => by simp only [pe,pd,padd]; ring)
            (by norm_num) (by norm_num [pe]) (by exp_bound) (by norm_num) (by norm_num [pe])
    have hi : Q (41.612/5) ≤ 4.309993e-17 :=
        tail_le (E := 9.117455e-16) (by norm_num) (by exp_bound) (by norm_num)
    linarith only [lo, hi]

/-- A uniform bound on the signed exterior contribution. -/
theorem single_size (l : Bool) (h y g α : ℝ) (hh : 40.312 < h) :
        Single l h y g α (3.740548e-16 * (|α| * size (orient l y) (orient l g))) := by
    intro a ha
    let r := |α| * size (orient l y) (orient l g)
    refine ⟨fun _ => r, integrable_const _, ?_, ?_⟩
    · filter_upwards with x
      rintro _ ⟨_, ⟨u, hu, rfl⟩, rfl⟩
      apply (le_abs_self _).trans
      rw [abs_mul, orient_row, orient_abs]
      exact mul_le_mul_of_nonneg_left (exterior_bounds _ _ (ha.1.trans hu.1)).2.1 (abs_nonneg _)
    rw [setIntegral_const, smul_eq_mul]
    have hn : 0 ≤ r := by
        have hp := phi_pos (gap (orient l y))
        unfold r size height
        positivity
    exact mul_le_mul_of_nonneg_right ((survival_strict hh).le.trans exterior_mass) hn

/-- On the first 1.18 units of the common exterior strip the taper in
`admissible` forces every action into a short interval. -/
theorem strip_action {h a x u : ℝ} (hh : 40.312 ≤ h)
        (ha : a ∈ Icc (44.441:ℝ) 44.709) (hx : x ∈ Ioo (40.432:ℝ) 41.612)
        (hu : admissible h a x u) : u ∈ Icc (44.44:ℝ) 44.81 := by
    obtain ⟨hl, _, ht⟩ := hu
    have hz := ht (by linarith only [hx.2, hh])
    constructor <;> linarith only [hh, ha.1, ha.2, hx.2, hl, hz]

def lowerDensity (y : ℝ) := phi (max |y - 44.44| |y - 44.81|)

theorem strip_density {h a x u : ℝ} (hh : 40.312 ≤ h)
        (ha : a ∈ Icc (44.441:ℝ) 44.709) (hx : x ∈ Ioo (40.432:ℝ) 41.612)
        (hu : admissible h a x u) (l : Bool) (y : ℝ) :
        lowerDensity (orient l y) ≤ phi (y - orient l u) := by
    obtain ⟨hu₁, hu₂⟩ := strip_action hh ha hx hu
    apply phi_mono
    rw [abs_of_nonneg (le_max_of_le_left (abs_nonneg _)),
        ← orient_abs l (y - orient l u), ← orient_sub,
        show orient l (orient l u) = u by cases l <;> simp [orient]]
    rw [abs_le]
    exact ⟨(neg_le_neg (le_max_right _ _)).trans
        ((neg_abs_le _).trans (by linarith only [hu₂])),
        le_max_of_le_left ((show orient l y - u ≤ orient l y - 44.44 by
            linarith only [hu₁]).trans (le_abs_self _))⟩

/-- Integrate a uniform upper estimate retaining a nonnegative improvement
on the common strip. This term gives a lower bound for the denominator of
the two-observation secant estimate. -/
theorem strip_upper {S : ℝ → ℝ → Prop} {h p q : ℝ} (hh : h ∈ Icc (40.312:ℝ) 40.432)
        (hp : 0 ≤ p) (hq : 0 ≤ q)
        (bound : ∀ x z, S x z → z ≤ p ∧ (x ∈ Ioo (40.432:ℝ) 41.612 → z ≤ p-q)) :
        Upper (source.restrict (Ioi h)) S (3.740548e-16*p - 2.641706e-16*q) := by
    let T := Ioo (40.432:ℝ) 41.612
    have sub : T ⊆ Ioi h := fun _ hx => lt_of_le_of_lt hh.2 hx.1
    have hi : Integrable (fun _ : ℝ => p) (source.restrict (Ioi h)) := integrable_const _
    have hj : Integrable (T.indicator (fun _ => q)) (source.restrict (Ioi h)) :=
        (integrable_const _).indicator measurableSet_Ioo
    refine ⟨_, hi.sub hj, ?_, ?_⟩
    · filter_upwards with x
      intro z hz
      by_cases hx : x ∈ T
      · rw [Pi.sub_apply, indicator_of_mem hx]
        exact (bound x z hz).2 hx
      rw [Pi.sub_apply, indicator_of_notMem hx, sub_zero]
      exact (bound x z hz).1
    simp only [Pi.sub_apply]
    rw [integral_sub hi hj, setIntegral_const, smul_eq_mul, integral_indicator measurableSet_Ioo,
        Measure.restrict_restrict measurableSet_Ioo, inter_eq_left.mpr sub,
        setIntegral_const, smul_eq_mul]
    apply sub_le_sub (mul_le_mul_of_nonneg_right ((survival_mono hh.1).trans exterior_mass) hp)
    apply mul_le_mul_of_nonneg_right _ hq
    change _ ≤ Shape.mass 40.432 41.612
    rw [Cal.mass_tail (by norm_num : (40.432:ℝ) ≤ 41.612)]
    exact strip_mass

def obsSlope (a b g : ℝ) : ℝ :=
    phi (gap b) * ((gap a + 1) * (max (height a g) (height b g) + 1))

private theorem obs_lipschitz {a b y Y u : ℝ} (g : ℝ)
        (hy : y ∈ Icc a b) (hY : Y ∈ Icc a b) (hu : 44.441 ≤ u) :
        |term y g u - term Y g u| ≤ obsSlope a b g * |y-Y| := by
    let d (x : ℝ) := -((u-g) * (x-u) * phi (x-u))
    have der (x : ℝ) (_ : x ∈ Icc a b) :
            HasDerivWithinAt (fun z => term z g u) (d x) (Icc a b) x := by
        apply HasDerivAt.hasDerivWithinAt
        apply (((phi_deriv (x-u)).comp x ((hasDerivAt_id' x).sub_const u)).const_mul
            (u-g)).congr_deriv
        dsimp only [d]
        ring
    have mono {s t : ℝ} (h : s ≤ t) : gap t ≤ gap s := by
        unfold gap edge
        rcases le_total 44.44 s with hs | hs
        · rw [max_eq_right hs, max_eq_right (hs.trans h)]
          linarith
        rw [max_eq_left hs]
        rcases le_total 44.44 t with ht | ht
        · rw [max_eq_right ht]
          linarith
        rw [max_eq_left ht]
        linarith
    have hb (x : ℝ) (hx : x ∈ Icc a b) : ‖d x‖ ≤ obsSlope a b g := by
        simp only [d, Real.norm_eq_abs, abs_neg]
        have e : height x g ≤ max (height a g) (height b g) := by
            have hl : edge a ≤ edge x := max_le_max le_rfl hx.1
            have hr : edge x ≤ edge b := max_le_max le_rfl hx.2
            rw [height, abs_le]
            exact ⟨(neg_le_neg (le_max_left _ _)).trans
                ((neg_abs_le _).trans (sub_le_sub hl le_rfl)),
                le_max_of_le_right ((sub_le_sub hr le_rfl).trans (le_abs_self _))⟩
        have hf : phi (gap x) ≤ phi (gap b) :=
            phi_mono (by rw [abs_of_nonneg (gap_nonneg x), abs_of_nonneg (gap_nonneg b)]
                         exact mono hx.2)
        have ht : 0 ≤ height x g := abs_nonneg _
        have hn := gap_nonneg x
        refine (exterior_bounds x g hu).2.2.trans ?_
        unfold obsSlope
        exact mul_le_mul hf (mul_le_mul (add_le_add (mono hx.1) le_rfl)
            (add_le_add e le_rfl) (by positivity) (by have := gap_nonneg a; positivity))
            (by positivity) (phi_pos _).le
    simpa only [Real.norm_eq_abs] using
        (convex_Icc a b).norm_image_sub_le_of_norm_hasDerivWithin_le der hb hY hy

def rayChange (l : Bool) (a b y g Y G α : ℝ) :=
    let m := α * (G-g)
    3.740548e-16 * (max m 0 * phi (gap (orient l y)) +
        |α| * (obsSlope a b (orient l G) * |y-Y|)) -
        2.641706e-16 * (max (-m) 0 * lowerDensity (orient l y))

theorem coupled_change {l : Bool} {h a b y g Y G d α : ℝ}
        (hh : h ∈ Icc (40.312:ℝ) 40.432) (hy : orient l y ∈ Icc a b)
        (hY : orient l Y ∈ Icc a b) :
        Coupled l h y g Y G d α (-α) (rayChange l a b y g Y G α +
            |-α| * (sensitivity (orient l Y) (orient l G) * (d * survival 40.312))) := by
    refine ⟨_, ray_dual l Y G, ?_⟩
    intro z hz
    rw [add_sub_cancel_right]
    let m := α * (G-g)
    let S := obsSlope a b (orient l G)
    let P := max m 0 * phi (gap (orient l y)) + |α| * (S * |y-Y|)
    let Q := max (-m) 0 * lowerDensity (orient l y)
    have hs : 0 ≤ S := by
        have hn := gap_nonneg a
        have hp := phi_pos (gap b)
        unfold S obsSlope height
        positivity
    have hp : 0 ≤ P := by
        have := phi_pos (gap (orient l y))
        unfold P
        positivity
    have hq : 0 ≤ Q :=
        mul_nonneg (le_max_right _ _) (phi_pos _).le
    apply strip_upper hh hp hq
    rintro x _ ⟨u, hu, rfl⟩
    have he := hz.1.trans hu.1
    have er : |row y G l u - row Y G l u| ≤ S * |y-Y| := by
        rw [orient_row, orient_row, orient_sub, orient_abs]
        have eq := obs_lipschitz (orient l G) hy hY he
        rwa [orient_sub, orient_abs] at eq
    have hrest := mul_le_mul_of_nonneg_left er (abs_nonneg α)
    rw [← abs_mul] at hrest
    have hr := (le_abs_self _).trans hrest
    have hf : phi (y - orient l u) ≤ phi (gap (orient l y)) := by
        have e := (exterior_bounds (orient l y) (orient l G) he).1
        cases l
        · exact e
        change phi (y - -u) ≤ phi (gap (-y))
        change phi (-y-u) ≤ phi (gap (-y)) at e
        rwa [show -y-u = -(y - -u) by ring, phi_even] at e
    have hpos := mul_le_mul_of_nonneg_left hf (le_max_right m 0)
    have hn := mul_nonneg (le_max_right (-m) 0) (phi_pos (y - orient l u)).le
    have split : m = max m 0 - max (-m) 0 := by
        rcases le_total 0 m with h | h
        · rw [max_eq_left h, max_eq_right (neg_nonpos.mpr h), sub_zero]
        rw [max_eq_right h, max_eq_left (neg_nonneg.mpr h), zero_sub, neg_neg]
    have eq : α * row y g l u + -α * row Y G l u =
            m * phi (y - orient l u) + α * (row y G l u - row Y G l u) := by
        unfold row term m
        ring
    rw [eq, split]
    constructor
    · unfold P
      linarith only [hr, hpos, hn]
    intro hx
    have hneg := mul_le_mul_of_nonneg_left (strip_density hh.1 hz hx hu l y)
        (le_max_right (-m) 0)
    unfold P Q
    linarith only [hr, hpos, hneg]

/-- Transfer a majorant along a pointwise upper bound, with no measurability
condition on the choice of the dominating scalar. -/
theorem Upper.weaken {μ : Measure ℝ} {S T : ℝ → ℝ → Prop} {q : ℝ}
        (h : Upper μ S q) (k : ∀ x w, T x w → ∃ z, S x z ∧ w ≤ z) : Upper μ T q := by
    obtain ⟨f, hi, hf, hq⟩ := h
    refine ⟨f, hi, ?_, hq⟩
    filter_upwards [hf] with x hx
    intro w hw
    obtain ⟨z, hz, he⟩ := k x w hw
    exact he.trans (hx z hz)

/-- An interval partition for a panel or a noise integral need not
approximate a measurable selector of the feasible actions. -/
theorem Upper.join {μ : Measure ℝ} {S : ℝ → ℝ → Prop} {a b c p q : ℝ}
        (hab : a ≤ b) (hbc : b ≤ c)
        (l : Upper (μ.restrict (Ioc a b)) S p) (r : Upper (μ.restrict (Ioc b c)) S q) :
        Upper (μ.restrict (Ioc a c)) S (p+q) := by
    obtain ⟨f, hi, hf, hp⟩ := l
    obtain ⟨g, hj, hg, hq⟩ := r
    let w := (Ioc a b).piecewise f g
    have el : w =ᵐ[μ.restrict (Ioc a b)] f := by
        filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
        exact piecewise_eq_of_mem _ _ _ hx
    have er : w =ᵐ[μ.restrict (Ioc b c)] g := by
        filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
        exact piecewise_eq_of_notMem _ _ _ (fun h => hx.1.not_ge h.2)
    have il := hi.congr el.symm
    have ir := hj.congr er.symm
    rw [← Ioc_union_Ioc_eq_Ioc hab hbc, Measure.restrict_union
        (disjoint_left.mpr fun _ h k => k.1.not_ge h.2) measurableSet_Ioc]
    refine ⟨w, il.add_measure ir, ae_add_measure_iff.mpr ⟨?_, ?_⟩, ?_⟩
    · filter_upwards [el, hf] with x he hx
      rwa [he]
    · filter_upwards [er, hg] with x he hx
      rwa [he]
    rw [integral_add_measure il ir, integral_congr_ae el, integral_congr_ae er]
    exact add_le_add hp hq

theorem Upper.cell {S : ℝ → ℝ → Prop} {a b p : ℝ} (hab : a ≤ b)
        (h : ∀ x ∈ Icc a b, ∀ z, S x z → z ≤ p) :
        Upper (volume.restrict (Ioc a b)) S ((b-a)*p) := by
    refine ⟨fun _ => p, continuous_const.integrableOn_Icc.mono_set Ioc_subset_Icc_self, ?_, ?_⟩
    · filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
      exact h x (Ioc_subset_Icc_self hx)
    rw [setIntegral_const, smul_eq_mul, Real.volume_real_Ioc, max_eq_left (sub_nonneg.mpr hab)]

private theorem row_anti {g G : ℝ} (ha : α * G ≤ α * g) (l : Bool) (x : ℝ) :
        α * row y g l x ≤ α * row y G l x := by
    unfold row term
    rw [← mul_assoc, ← mul_assoc]
    apply mul_le_mul_of_nonneg_right _ (phi_pos _).le
    linarith only [ha]

private theorem weighted_anti {g G : ℝ} (ha : α * G ≤ α * g) (ht : Basic t)
        (l : Bool) (i : Index) (r : Bool) (z x : ℝ) :
        α * share i * (wt t l i r z * row y g l x) ≤
        α * share i * (wt t l i r z * row y G l x) := by
    have hs : 0 ≤ share i := by unfold share; split <;> norm_num
    have hw : 0 ≤ wt t l i r z :=
        mul_nonneg (sub_nonneg.mpr ((ht.valid l i).range r).2.1.le) (sourcePDF_pos _).le
    linarith only [mul_le_mul_of_nonneg_left (row_anti (y := y) ha l x) (mul_nonneg hs hw)]

theorem Panels.anti {g G g₀ G₀ : ℝ} (ht : Basic t) (hu : Basic u)
        (p : Panels K b t u y Y g₀ G₀ α β C B)
        (ha : α * g₀ ≤ α * g) (hb : β * G₀ ≤ β * G) :
        Panels K b t u y Y g G α β C B := by
    intro l i r
    refine (p l i r).weaken ?_
    rintro z _ ⟨v, w, hv, rfl⟩
    exact ⟨_, ⟨v, w, hv, rfl⟩, add_le_add (add_le_add
        (weighted_anti ha ht l i r z v) (weighted_anti hb hu l i r z w)) le_rfl⟩

theorem Single.anti {l : Bool} {h g g₀ p : ℝ}
        (e : Single l h y g₀ α p) (ha : α * g₀ ≤ α * g) : Single l h y g α p := by
    intro a h'
    refine (e a h').weaken ?_
    rintro x _ ⟨_, ⟨v, hv, rfl⟩, rfl⟩
    exact ⟨_, ⟨_, ⟨v, hv, rfl⟩, rfl⟩, row_anti ha l v⟩

theorem Exterior.anti {g g₀ G : ℝ} {q : Bool → ℝ}
        (e : Exterior b t u y Y g₀ G α β q) (ha : α * g₀ ≤ α * g) :
        Exterior b t u y Y g G α β q := by
    intro l
    rcases e l with ⟨p, hp, hq⟩ | ⟨ht, c, hc, h⟩
    · exact Or.inl ⟨p, hp.anti ha, hq⟩
    refine Or.inr ⟨ht, c, hc, fun a h' => (h a h').weaken ?_⟩
    rintro x _ ⟨v, hv, rfl⟩
    exact ⟨_, ⟨v, hv, rfl⟩, add_le_add (row_anti ha l v) le_rfl⟩

/-- A strict upper test at one proposed endpoint excludes the entire
half-line beyond it. For the secant test the second receiver stays fixed. -/
theorem Receivers.compare {g g₀ G : ℝ} {q : Bool → ℝ}
        (h : Receivers K b t u y Y g G) (ht : Basic t) (hu : Basic u)
        (p : Panels K b t u y Y g₀ G α β 0 B) (e : Exterior b t u y Y g₀ G α β q)
        (hq : total B q < 0) : α * g < α * g₀ := by
    by_contra! ha
    exact hq.not_ge (h α β B q (p.anti ht hu ha le_rfl) (e.anti ha))

/-- A uniform bound for the positive part of a balance term, including
actions beyond the end of the calibrated tube. -/
private theorem large_term {y g : ℝ} (hg : 2*|y| + 46 ≤ g) (v : ℝ) :
        term y g v ≤ phi (|y| + 46) := by
    by_cases hv : v ≤ g
    · exact (mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hv) (phi_pos _).le).trans
          (phi_pos _).le
    have ha : |y|+46 ≤ g-y := by linarith only [hg, le_abs_self y]
    have hp : 0 ≤ |y|+46 := by positivity
    have h := (shift_bounds _ _ (hp.trans ha) (sub_nonneg.mpr (le_of_not_ge hv))).2.1
    rw [show g-y+(v-g) = -(y-v) by ring, phi_even] at h
    exact h.trans (phi_mono (by rw [abs_of_nonneg hp, abs_of_nonneg (hp.trans ha)]; exact ha))

private theorem large_row {g α : ℝ} (ha : α = 1 ∨ α = -1) (hg : 2*|y|+46 ≤ α*g)
        (l : Bool) (u : ℝ) : α * row y g l u ≤ phi (|y|+46) := by
    rcases ha with rfl | rfl
    · rw [one_mul] at hg ⊢
      exact large_term hg _
    rw [neg_one_mul] at hg
    have h := large_term (y := -y) (g := -g) (by rwa [abs_neg]) (-orient l u)
    rw [abs_neg, term, show -y - -orient l u = -(y-orient l u) by ring, phi_even] at h
    unfold row term
    linarith only [h]

theorem weight_bound (ht : Basic t) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        share i * wt t l i r z ∈ Icc (0:ℝ) 100 := by
    have hw : base i - prev i 0 ≤ 41 := by
        have hb (k : Index) : base k ∈ Icc (0:ℝ) 41 := by
            fin_cases k <;> norm_num [base, Matrix.cons_val]
        unfold prev
        simp only [cut_zero, neg_zero]
        split
        · subst i
          norm_num [base]
        linarith only [(hb i).2, (hb (i-1)).1]
    have hw' : t l i - low t l i ≤ 100 := by
        linarith only [hw, (abs_le.mp (ht.limit l i)).2, (abs_le.mp (ht.limits l i)).1]
    have hs : share i ∈ Icc (0:ℝ) 1 := by unfold share; split <;> norm_num
    have hd (x : ℝ) : sourcePDF x ≤ 1 := by
        unfold sourcePDF
        rw [source_pdf]
        linarith only [phi_le (5⁻¹*x), phi_zero_lt]
    obtain ⟨hl, hp, hu⟩ := (ht.valid l i).range r
    have hw₀ : 0 ≤ wt t l i r z :=
        mul_nonneg (sub_nonneg.mpr hp.le) (sourcePDF_pos _).le
    refine ⟨mul_nonneg hs.1 hw₀, (mul_le_of_le_one_left hw₀ hs.2).trans ?_⟩
    unfold wt jac
    apply (mul_le_of_le_one_right (sub_nonneg.mpr hp.le) (hd _)).trans
    linarith only [hw', hl, hu]

private theorem large_single {h g α : ℝ} (hh : h ∈ Icc (40.312:ℝ) 40.432)
        (ha : α = 1 ∨ α = -1) (hg : 2*|y|+46 ≤ α*g) (l : Bool) :
        Single l h y g α (3.740548e-16*phi (|y|+46) - 2.641706e-16*phi (|y|+44.81)) := by
    intro a h'
    apply strip_upper hh (phi_pos _).le (phi_pos _).le
    rintro x _ ⟨_, ⟨u, hu, rfl⟩, rfl⟩
    refine ⟨large_row ha hg l u, fun hx => ?_⟩
    obtain ⟨hl, hr⟩ := strip_action hh.1 h' hx hu
    have he : |orient l u| ≤ 44.81 := by
        rw [orient_abs, abs_of_nonneg (by linarith only [hl])]
        exact hr
    have hm : phi (|y|+44.81) ≤ phi (y-orient l u) :=
        phi_mono (by rw [abs_of_nonneg (by positivity : 0 ≤ |y| + 44.81)]
                     exact (abs_sub _ _).trans (add_le_add le_rfl he))
    have hn : α * (orient l u - g) ≤ -1 := by
        rcases ha with rfl | rfl <;> linarith only [hg, abs_nonneg y,
            (abs_le.mp he).1, (abs_le.mp he).2]
    unfold row term
    linarith only [hm, phi_pos (|y|+46), mul_le_mul_of_nonneg_right hn (phi_pos (y-orient l u)).le]

private theorem separation (y : ℝ) :
        24 * (100 * phi (|y|+46)) +
            2 * (3.740548e-16*phi (|y|+46) - 2.641706e-16*phi (|y|+44.81)) < 0 := by
    have ratio : phi (|y|+46) ≤ 1e-22 * phi (|y|+44.81) := by
        rw [phi_exp (|y|+46), phi_exp (|y|+44.81), mul_left_comm]
        apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
        refine le_trans ?_ (mul_le_mul_of_nonneg_right
            (show Real.exp (-53) ≤ 1e-22 by exp_bound) (Real.exp_pos _).le)
        rw [← Real.exp_add]
        exact Real.exp_le_exp.mpr (by nlinarith only [abs_nonneg y])
    linarith only [ratio, phi_pos (|y|+44.81)]

def Estimate (t : Edges) (y g α p q : ℝ) : Prop :=
    (∀ l i r z x, α * share i * (wt t l i r z * row y g l x) ≤ p) ∧
    ∀ l, Single l (t l 5) y g α q

theorem idle (t : Edges) (y g : ℝ) : Estimate t y g 0 0 0 := by
    refine ⟨by simp, ?_⟩
    intro l a _
    refine ⟨fun _ => 0, integrable_const _, ?_, by simp⟩
    filter_upwards with x
    rintro _ ⟨_, _, rfl⟩
    simp

private theorem far_test {g : ℝ} (ht : Panel.Starting t) (ha : α = 1 ∨ α = -1)
        (hg : 2*|y|+46 ≤ α*g) :
        Estimate t y g α (100 * phi (|y|+46))
            (3.740548e-16*phi (|y|+46) - 2.641706e-16*phi (|y|+44.81)) := by
    refine ⟨?_, ?_⟩
    · intro l i r z x
      obtain ⟨hn, hw⟩ := weight_bound ht.1 l i r z
      have h := mul_le_mul_of_nonneg_left (large_row ha hg l x) hn
      apply le_trans _ (mul_le_mul_of_nonneg_right hw (phi_pos (|y|+46)).le)
      linarith only [h]
    intro l
    refine large_single ?_ ha hg l
    exact ⟨(by norm_num : (40.312:ℝ) ≤ 40.3123).trans (ht.2.2 l).1,
        (ht.2.2 l).2.trans (by norm_num)⟩

private theorem compatible {g G p q P Q : ℝ} (h : Receivers K b t u y Y g G)
        (e : Estimate t y g α p q) (f : Estimate u Y G β P Q) :
        0 ≤ 24 * (p+P) + 2 * (q+Q) := by
    have hp : Panels K b t u y Y g G α β 0 (fun _ _ _ => p+P) := by
        intro l i r
        rw [show p+P = (1-0)*(p+P) by ring]
        apply Upper.cell (a := 0) (b := 1) (by norm_num)
        rintro z _ _ ⟨v, w, _, rfl⟩
        simpa [weighted, dot] using add_le_add (e.1 l i r z v) (f.1 l i r z w)
    have he : Exterior b t u y Y g G α β (fun _ => q+Q) :=
        fun l => Or.inl ⟨q, e.2 l, by rw [add_sub_cancel_left]; exact f.2 l⟩
    have hh := h α β _ _ hp he
    norm_num [total, Index, Fintype.card_bool] at hh
    linarith only [hh]

/-- Both receiver values obey a global linear envelope, including the
unbounded observation tails. This uses no lower bound on the interior
posterior density. -/
theorem Receivers.growth {g G : ℝ} (h : Receivers K b t u y Y g G)
        (ht : Panel.Starting t) (hu : Panel.Starting u) :
        |g| < 2*|y|+46 ∧ |G| < 2*|Y|+46 := by
    have sign (x : ℝ) : ∃ a : ℝ, (a = 1 ∨ a = -1) ∧ |x| = a * x := by
        rcases le_total 0 x with hx | hx
        · exact ⟨1, .inl rfl, by rw [abs_of_nonneg hx, one_mul]⟩
        exact ⟨-1, .inr rfl, by rw [abs_of_nonpos hx, neg_one_mul]⟩
    constructor
    · obtain ⟨a, ha, ea⟩ := sign g
      rw [ea]
      by_contra! hn
      have e := compatible h (far_test ht ha hn) (idle u Y G)
      simp only [add_zero] at e
      exact (separation y).not_ge e
    obtain ⟨a, ha, ea⟩ := sign G
    rw [ea]
    by_contra! hn
    have e := compatible h (idle t y g) (far_test hu ha hn)
    simp only [zero_add] at e
    exact (separation Y).not_ge e

theorem signal_bound (i : Index) {x : ℝ} (hx : x ∈ Icc (prev i 0) (base i)) :
        |signal i 0 x| ≤ 37 := by
    have h : ∀ i : Index, |Panel.coefficient i 0| + Panel.size i ≤ 37 * 10^15 := by
        decide +kernel
    have hc : |center i| + amplitude i ≤ 37 := by
        rw [Panel.center,scaled,amp_scaled,abs_div,abs_of_pos (by norm_num : (0:ℝ)<10^15),
            ← add_div,div_le_iff₀ (by norm_num : (0:ℝ)<10^15)]
        exact_mod_cast h i
    linarith only [abs_sub_abs_le_abs_sub (signal i 0 x) (center i),range_signal i hx,hc]

theorem action_bound {l : Bool} {i : Index} {r : Bool} {z : ℝ} {v w : Pair}
        (h : allowed K b t u l (.face i r z) v w) (hz : z ∈ Icc (0:ℝ) 1)
        (hB : ∀ j, b.here.raw j ≤ 1) :
        |v.1-phaseAt t l| ≤ 38 := by
    have he : |v.1 - phaseAt t l - signal i 0 (coord i r z)| ≤ 1 :=
        h.1.1.trans (hB _)
    have hu := (abs_sub_abs_le_abs_sub _ _).trans he
    linarith only [hu, signal_bound i (coord_mem i r hz)]

/-- An integrable noise price with a prescribed cost on each tail. -/
private def tail (cut cost y : ℝ) :=
    (Ioi cut).indicator (fun x => (cost * Real.exp cut) * Real.exp (-x)) |y|

private theorem tail_cost {cut : ℝ} (hc : 0 ≤ cut) (cost : ℝ) :
        (∫ y, tail cut cost y) = 2 * cost := by
    unfold tail
    rw [integral_comp_abs]
    rw [integral_indicator measurableSet_Ioi, Measure.restrict_restrict measurableSet_Ioi,
        inter_eq_left.mpr (Ioi_subset_Ioi hc), integral_const_mul, integral_exp_neg_Ioi,
        mul_assoc cost, ← Real.exp_add, add_neg_cancel, Real.exp_zero, mul_one]

private theorem tail_scale {y a : ℝ} (hy : 56 < |y|) (ha : |a| ≤ 38) :
        40 * |y|^3 * tilt a y ≤ tail 56 1e-60 y / phi y := by
    let d := |y| - 56
    have hd : 0 ≤ d := sub_nonneg.mpr hy.le
    have hu : |y| ≤ 56 * Real.exp d := by
        have he := Real.add_one_le_exp d
        unfold d at *
        linarith only [hd,he]
    have hm : 18 + d ≤ |y-a| := by
        have he := abs_sub_abs_le_abs_sub y a
        unfold d
        linarith only [ha,he]
    have hp : phi (y-a) ≤ 1e-70 * Real.exp (-18*d) := by
        refine (phi_mono (by rwa [abs_of_nonneg (by positivity : 0 ≤ 18+d)] :
            |18+d| ≤ |y-a|)).trans ?_
        rw [phi_exp (18+d)]
        refine (mul_le_of_le_one_left (Real.exp_pos _).le
            (by linarith only [phi_zero_lt] : phi 0 ≤ 1)).trans ?_
        apply le_trans _ (mul_le_mul_of_nonneg_right
            (show Real.exp (-162) ≤ 1e-70 by exp_bound) (Real.exp_pos _).le)
        rw [← Real.exp_add]
        exact Real.exp_le_exp.mpr (by nlinarith only [sq_nonneg d])
    rw [tail, indicator_of_mem (show |y| ∈ Ioi (56:ℝ) from hy), le_div_iff₀ (phi_pos _),
        mul_assoc, mul_comm (tilt _ _), ← phi_tilt, mul_assoc (1e-60:ℝ), ← Real.exp_add]
    refine (mul_le_mul (mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (abs_nonneg y) hu 3) (by norm_num : (0:ℝ) ≤ 40)) hp
            (phi_pos _).le (by positivity)).trans ?_
    calc
        _ = (40 * 56^3 * 1e-70) * Real.exp (3*d + -18*d) := by
            rw [Real.exp_add, show (3:ℝ)*d = ((3:ℕ):ℝ)*d by norm_num, Real.exp_nat_mul]
            ring
        _ ≤ _ := mul_le_mul (by norm_num)
            (Real.exp_le_exp.mpr (by unfold d at *; linarith only [hd]))
            (Real.exp_pos _).le (by norm_num)


private theorem test_bound {z a Y : ℝ} (i : Bool) (hy : 56 ≤ Y)
        (hz : |z| ≤ 2*Y) (ha : |a| ≤ 4*Y) : |Cal.test i z a| ≤ 40 * Y^3 := by
    have hp : 1 ≤ Y := by linarith
    have hs := pow_le_pow_left₀ (abs_nonneg a) ha 2
    rw [sq_abs] at hs
    have h2 : Y^2 ≤ Y^3 := by
        rw [pow_succ]
        exact le_mul_of_one_le_right (sq_nonneg _) hp
    have h1 : Y ≤ Y^2 := by nlinarith
    cases i
    · rw [Cal.test, if_neg (by decide), abs_of_nonneg (sq_nonneg _)]
      linarith only [hs, h1, h2, hp]
    rw [Cal.test, if_pos rfl]
    apply (abs_sub _ _).trans
    rw [abs_mul, abs_mul, abs_of_nonneg (sq_nonneg a), abs_of_pos (by norm_num : (0:ℝ)<2)]
    linarith only [mul_le_mul hz hs (sq_nonneg _) (by linarith : 0 ≤ 2*Y), ha, h1, h2, hp]

private theorem half_tail {θ x y g : ℝ} (i : Bool) (hy : 56 < |y|)
        (hθ : |θ| ≤ 1) (hx : |x-θ| ≤ 38) (hg : |g| ≤ 2*|y|+48) :
        |Panel.half i θ x y g| ≤ tail 56 1e-60 y / phi y / 2 := by
    have hx' : |x| ≤ 39 := by linarith only [abs_sub_abs_le_abs_sub x θ, hx, hθ]
    have ht := test_bound i hy.le (show |y-(x-θ)| ≤ 2*|y| by
        linarith only [abs_sub y (x-θ), hx, hy]) (show |g-x| ≤ 4*|y| by
        linarith only [abs_sub g x, hx', hg, hy])
    have hp : 0 < tilt (x-θ) y := Real.exp_pos _
    rw [Panel.half, abs_div, abs_mul, abs_of_pos hp, abs_of_pos (by norm_num : (0:ℝ)<2)]
    exact div_le_div_of_nonneg_right
        ((mul_le_mul_of_nonneg_right ht hp.le).trans (tail_scale hy hx)) (by norm_num)

private theorem score_tail {l : Bool} {s : Site} {v w : Pair} {g : ℝ}
        (h : sitePair K b t u l s v w) (hs : s.Valid) (ht : Panel.Starting t)
        (hB : ∀ j, b.here.raw j ≤ 1) (hy : 56 < |y|)
        (hg : |g| < 2*|obs t l y|+46) : |score t l s v y g| ≤ tail 56 1e-60 y / phi y := by
    have hθ : |phaseAt t l| ≤ 1 := by
        rw [phaseAt, orient_abs]
        exact ht.2.1.trans (by norm_num)
    have hg' : |orient l g| ≤ 2*|y|+48 := by
        have h₁ := abs_add_le (orient l y) (mid t)
        rw [orient_abs] at h₁ ⊢
        unfold obs at hg
        linarith only [hg,h₁,ht.2.1]
    cases s with
    | face i r z =>
        have he := half_tail true hy hθ (action_bound h.1 hs hB) hg'
        change |Panel.half true _ _ _ _| ≤ _
        linarith only [he, abs_nonneg (Panel.half true (phaseAt t l) v.1 y (orient l g))]
    | seam j =>
        have hl := half_tail false hy hθ
            (action_bound h.2.1 (by norm_num) hB) hg'
        have hr := half_tail false hy hθ
            (action_bound h.2.2 (by norm_num) hB) hg'
        rw [score]
        exact (abs_sub _ _).trans ((add_le_add hl hr).trans (by linarith))

private theorem zero_support {l : Bool} {s : Site} {v w : Pair} {σ p : ℝ}
        (hσ : σ = 1 ∨ σ = -1)
        (bound : ∀ g G, Receivers K b t u (obs t l y) (obs u l y) g G →
            |diff b.two (score t l s v y g) (score u l s w y G)| ≤ p / phi y) :
        Support K b t u l s v w σ y 0 p := by
    intro g G hg
    have hb := (le_div_iff₀ (phi_pos y)).mp (bound g G hg)
    rw [← abs_of_pos (phi_pos y), ← abs_mul] at hb
    refine ⟨0, 0, 0, 0, ?_, ?_, ?_⟩
    · intro d i r
      refine ⟨fun _ => 0, integrable_const _, ?_, by simp⟩
      filter_upwards with x
      rintro _ ⟨v, w, _, rfl⟩
      simp [weighted, dot]
    · intro d
      refine Or.inl ⟨0, (idle _ _ _).2 d, ?_⟩
      simp only [Pi.zero_apply, sub_zero]
      exact (idle _ _ _).2 d
    rcases hσ with rfl | rfl
    · simpa [total] using neg_le.mp (abs_le.mp hb).1
    simpa [total] using (abs_le.mp hb).2

namespace Quadrature

/-- A simultaneous enclosure on a half-open observation interval.
The same coefficient functions must witness the pointwise support and
all the integral bounds. Adjacent intervals therefore add without a
choice of any receiver or interior action as a measurable function. -/
def Block (S : ℝ → Moments → ℝ → Prop) (a b : ℝ) (A E : Moments) (p : ℝ) : Prop :=
    ∃ (C : ℝ → Moments) (f : ℝ → ℝ), IntegrableCoeffs C ∧ Integrable f volume ∧
        (∀ᵐ y ∂volume, y ∈ Ioc a b → S y (C y) (f y)) ∧
        (∀ y, y ∉ Ioc a b → C y = 0 ∧ f y = 0) ∧
        (∀ l i r k, |(∫ y, C y l i r k) - A l i r k| ≤ E l i r k) ∧
        (∫ y, f y) ≤ p

variable {S : ℝ → Moments → ℝ → Prop} {a b c p q : ℝ} {A E D F : Moments}

theorem Block.of_integral {C : ℝ → Moments} {f : ℝ → ℝ}
        (hi : ∀ l i r k, IntegrableOn (fun y => C y l i r k) (Ioc a b))
        (hj : IntegrableOn f (Ioc a b)) (hs : ∀ y ∈ Icc a b, S y (C y) (f y))
        (hm : ∀ l i r k, |(∫ y in Ioc a b, C y l i r k) - A l i r k| ≤ E l i r k)
        (hp : (∫ y in Ioc a b, f y) ≤ p) : Block S a b A E p := by
    have eq (l i r k) :
            (fun y => ((Ioc a b).indicator C y) l i r k) =
            (Ioc a b).indicator (fun y => C y l i r k) := by
        funext y
        by_cases h : y ∈ Ioc a b <;> simp [h]
    refine ⟨(Ioc a b).indicator C, (Ioc a b).indicator f, ?_,
        hj.integrable_indicator measurableSet_Ioc, ?_, ?_, ?_, ?_⟩
    · intro l i r k
      rw [eq]
      exact (hi l i r k).integrable_indicator measurableSet_Ioc
    · filter_upwards with y
      intro hy
      simpa only [indicator_of_mem hy] using hs y (Ioc_subset_Icc_self hy)
    · intro y hy
      simp [hy]
    · intro l i r k
      rw [eq,integral_indicator measurableSet_Ioc]
      exact hm l i r k
    rwa [integral_indicator measurableSet_Ioc]

theorem Block.join (hab : a ≤ b) (hbc : b ≤ c)
        (h : Block S a b A E p) (k : Block S b c D F q) :
        Block S a c (A+D) (E+F) (p+q) := by
    obtain ⟨C,f,hi,hj,hs,hz,he,hp⟩ := h
    obtain ⟨U,g,ui,uj,us,uz,ue,up⟩ := k
    refine ⟨C+U,f+g,fun l i r n => (hi l i r n).add (ui l i r n),hj.add uj,?_,?_,?_,?_⟩
    · filter_upwards [hs,us] with y hy hu
      intro hx
      rw [Pi.add_apply,Pi.add_apply]
      rcases le_or_gt y b with h | h
      · obtain ⟨hc,hg⟩ := uz y (fun e => h.not_gt e.1)
        rw [hc,hg,add_zero,add_zero]
        exact hy ⟨hx.1,h⟩
      obtain ⟨hc,hg⟩ := hz y (fun e => h.not_ge e.2)
      rw [hc,hg,zero_add,zero_add]
      exact hu ⟨h,hx.2⟩
    · intro y hy
      rw [← Ioc_union_Ioc_eq_Ioc hab hbc,mem_union,not_or] at hy
      simp [(hz y hy.1).1,(hz y hy.1).2,(uz y hy.2).1,(uz y hy.2).2]
    · intro l i r n
      simp only [Pi.add_apply,integral_add (hi l i r n) (ui l i r n)]
      rw [add_sub_add_comm]
      exact (abs_add_le _ _).trans (add_le_add (he _ _ _ _) (ue _ _ _ _))
    rw [integral_add' hj uj]
    exact add_le_add hp up

end Quadrature

/-- Signed estimates on a compact observation interval, with one
allowance for each omitted tail. -/
def CompactBounds (K : Model) (b : Request) (R : Prices) (cut cost : ℝ) : Prop :=
    ∀ s : Site, s.Valid → ∃ c d : ℝ, ∀ t u, Endpoints K b t u →
        ∀ l v w, sitePair K b t u l s v w → ∀ σ : ℝ, (σ = 1 ∨ σ = -1) →
        ∃ (A E : Moments) (p : ℝ) (B : Charges),
            Quadrature.Block (Support K b t u l s v w σ) (-cut) cut A E p ∧
            (∀ D : Moments, (∀ h i r k, |D h i r k - A h i r k| ≤ E h i r k) →
                Correction K b t u (fun h i r k =>
                    -σ * linear K l s h i r k - D h i r k) B) ∧
            σ * residual K b t u 0 l s v w 0 + p + 2*cost + (∑ l, ∑ i, ∑ r, B l i r) ≤
                limit R s σ (evenPart b.two c d (phaseAt t l) (phaseAt u l))

private theorem of_compact {R : Prices} {cut cost : ℝ} (hc : 0 ≤ cut) (hp : 0 < cost)
        (p : CompactBounds K b R cut cost)
        (outside : ∀ t u, Endpoints K b t u → ∀ l s v w, s.Valid → sitePair K b t u l s v w →
            ∀ y, cut < |y| → ∀ g G, Receivers K b t u (obs t l y) (obs u l y) g G →
            |diff b.two (score t l s v y g) (score u l s w y G)| ≤ tail cut cost y / phi y) :
        Bounds K b R := by
    intro s hs
    obtain ⟨c, d, h⟩ := p s hs
    refine ⟨c, d, ?_⟩
    intro t u he l v w hv σ hσ
    obtain ⟨A, E, p, B, ⟨C, f, hm, hi, hy, hz, hE, hf⟩, hb, hq⟩ := h t u he l v w hv σ hσ
    have hu : Correction K b t u (defect C σ (linear K l s)) B :=
        hb (fun h i r k => ∫ y, C y h i r k) hE
    have ha : ∀ᵐ y : ℝ ∂volume, y ≠ -cut := by
        simp [ae_iff]
    have hj : Integrable (tail cut cost) volume := by
        by_contra hn
        have h₀ := tail_cost hc cost
        rw [integral_undef hn] at h₀
        linarith only [h₀,hp]
    refine ⟨C, f + tail cut cost, B, hi.add hj, ?_, hm, hu, ?_⟩
    · filter_upwards [hy,ha] with y h' hn
      rw [Pi.add_apply]
      rcases le_or_gt |y| cut with hl | hl
      · rw [show tail cut cost y = 0 by
                rw [tail, indicator_of_notMem (show |y| ∉ Ioi cut from not_lt.mpr hl)],
            add_zero]
        exact h' ⟨lt_of_le_of_ne (abs_le.mp hl).1 (Ne.symm hn),(abs_le.mp hl).2⟩
      have h₀ := hz y (fun h => hl.not_ge (abs_le.mpr ⟨h.1.le,h.2⟩))
      rw [h₀.1, h₀.2, zero_add]
      exact zero_support hσ (outside t u he l s v w hs hv y hl)
    rw [integral_add' hi hj, tail_cost hc, ← add_assoc _ (∫ y, f y ∂volume)]
    exact le_trans (add_le_add (add_le_add (add_le_add le_rfl hf) le_rfl) le_rfl) hq

theorem absolute_of_compact {A : Panel.Box} {R : Prices}
        (hA : ∀ j, A.raw j ≤ 1) (p : CompactBounds K (absolute A) R 56 1e-60) :
        Bounds K (absolute A) R := by
    apply of_compact (by norm_num) (by norm_num) p
    intro t u he l s v w hs hv y hy g G h
    exact score_tail hv hs he.left hA hy (h.growth he.left he.right).1

namespace Interior

/-- Bound a signed first variation and its change on the same interval.
The linear price is combined with the first derivative before taking the
absolute value. In the second estimate it cancels identically. -/
def Variation (two : Bool) (df dg : ℝ → ℝ) (q radius step cost : ℝ) : Prop :=
    ∃ a b : ℝ, (∀ x, |x| ≤ radius → |df x + q| ≤ a) ∧
        (two = true → ∀ x, |x| ≤ radius → |df x - dg x| ≤ b) ∧
        a * step + (if two then b * radius else 0) ≤ cost

private theorem change_bound {f df : ℝ → ℝ} {x z r a : ℝ}
        (hd : ∀ v, HasDerivAt f (df v) v) (hx : |x| ≤ r) (hz : |z| ≤ r)
        (h : ∀ v, |v| ≤ r → |df v| ≤ a) :
        |f x - f z| ≤ a * |x-z| := by
    have hu (v : ℝ) (hv : v ∈ Icc (-r) r) : ‖df v‖ ≤ a :=
        (Real.norm_eq_abs _).le.trans (h v (abs_le.mpr hv))
    simpa only [Real.norm_eq_abs] using
        (convex_Icc (-r) r).norm_image_sub_le_of_norm_hasDerivWithin_le
            (fun v _ => (hd v).hasDerivWithinAt) hu (abs_le.mp hz) (abs_le.mp hx)

theorem Variation.bound {two : Bool} {f g df dg : ℝ → ℝ} {x z r d p q : ℝ}
        (h : Variation two df dg q r d p) (hf : ∀ v, HasDerivAt f (df v) v)
        (hg : ∀ v, HasDerivAt g (dg v) v) (hx : |x| ≤ r) (hz : |z| ≤ r)
        (hd : |diff two x z| ≤ d) :
        diff two (f x) (g z) + q * diff two x z ≤ diff two (f 0) (g 0) + p := by
    obtain ⟨a,b,ha,hb,hc⟩ := h
    have h₀ : |(0:ℝ)| ≤ r := by rw [abs_zero]; exact (abs_nonneg x).trans hx
    have hp : 0 ≤ a := (abs_nonneg _).trans (ha x hx)
    have hq (v : ℝ) : HasDerivAt (fun w => f w + q*w) (df v + q) v := by
        simpa only [mul_one] using (hf v).add ((hasDerivAt_id' v).const_mul q)
    cases two
    · have hk := (change_bound hq hx h₀ ha).trans
          (mul_le_mul_of_nonneg_left (by simpa only [sub_zero] using hd : |x-0| ≤ d) hp)
      change f x + q*x ≤ f 0 + p
      simp only [Bool.false_eq_true, if_false] at hc
      linarith only [(abs_le.mp hk).2,hc]
    have hk := (change_bound hq hx hz ha).trans (mul_le_mul_of_nonneg_left hd hp)
    have hu (v : ℝ) : HasDerivAt (fun w => f w - g w) (df v - dg v) v :=
        (hf v).sub (hg v)
    have ht := (change_bound hu hz h₀ (hb rfl)).trans (mul_le_mul_of_nonneg_left
        (by rwa [sub_zero] : |z-0| ≤ r) ((abs_nonneg _).trans (hb rfl z hz)))
    simp only [diff, if_true] at hc ⊢
    linarith only [(abs_le.mp hk).2,(abs_le.mp ht).2,hc]

/-- Either use the whole raw interval or remove the phase direction first. -/
def radius (phase : Bool) (B : Panel.Box) (s : Site) :=
    if phase then B.off s.row else B.raw s.row

def principal (phase : Bool) (K : Model) (D : Edges) (l : Bool) (s : Site) :=
    if phase then phaseAt D l * K.axis s else 0

theorem remainder {K : Model} {B : Panel.Box} {D : Edges} {l : Bool} {s : Site} {x : ℝ}
        (phase : Bool) (h : B.at K D l s x) :
        |x - principal phase K D l s| ≤ radius phase B s := by
    cases phase
    · simpa [principal,radius] using h.1
    exact h.2

def rate (y g : ℝ) (l : Bool) (v : ℝ) :=
    let u := orient l v
    orient l ((1+(u-g)*(y-u))*phi (y-u))

theorem row_deriv (y g : ℝ) (l : Bool) (v : ℝ) :
        HasDerivAt (row y g l) (rate y g l v) v := by
    have hd (x : ℝ) : HasDerivAt (term y g) ((1+(x-g)*(y-x))*phi (y-x)) x := by
        apply (((hasDerivAt_id' x).sub_const g).mul
            ((phi_deriv (y-x)).comp x ((hasDerivAt_id' x).const_sub y))).congr_deriv
        dsimp only [Function.comp_apply]
        ring
    cases l
    · exact hd v
    simpa only [rate,orient,if_true,mul_neg,mul_one] using
        (hd (-v)).comp v (hasDerivAt_id' v).neg

variable {K : Model} {b : Request} {t u : Edges} {l : Bool} {i : Index} {r : Bool}
    {y Y g G α : ℝ}

def anchor (phase : Bool) (K : Model) (t : Edges) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    phaseAt t l + signal i 0 (coord i r z) + principal phase K (relative t) l (.face i r z)

def line (t : Edges) (l : Bool) (i : Index) (r : Bool) (z y g α a x : ℝ) :=
    α * share i * (wt t l i r z * row y g l (a+x))

def derivative (t : Edges) (l : Bool) (i : Index) (r : Bool) (z y g α a x : ℝ) :=
    α * share i * (wt t l i r z * rate y g l (a+x))

private theorem line_deriv (t : Edges) (l : Bool) (i : Index) (r : Bool)
        (z y g α a x : ℝ) :
        HasDerivAt (line t l i r z y g α a) (derivative t l i r z y g α a x) x := by
    simpa only [line,derivative,mul_one] using
        (((row_deriv y g l (a+x)).comp x ((hasDerivAt_id' x).const_add a)).const_mul
            (wt t l i r z)).const_mul (α * share i)

private theorem weighted_factor (i : Index) (r : Bool) (z : ℝ) (A : Degree → ℝ) (x : ℝ) :
        weighted i r z A x = weighted i r z A 1 * x := by
    simp only [weighted, dot, mul_one, Finset.sum_mul, mul_assoc]

def other (two : Bool) (α : ℝ) := if two then -α else 0

/-- A pointwise certificate for a panel. After fixing an observation and
the receiver values, it only uses derivatives on a single real interval. -/
def LocalBound (K : Model) (b : Request) (t u : Edges) (l : Bool) (i : Index)
        (r : Bool) (z y Y g G α : ℝ) (A : Degree → ℝ) (p : ℝ) : Prop :=
    let s := Site.face i r z
    let D := shifts b.two t u
    let q := weighted i r z A 1
    ∃ phase : Bool,
        let a := anchor phase K t l i r z
        let c := anchor phase K u l i r z
        ∃ cost : ℝ,
            Variation b.two (derivative t l i r z y g α a) (derivative u l i r z Y G α c)
                q (radius phase b.here s) (radius phase b.delta s) cost ∧
            diff b.two (line t l i r z y g α a 0) (line u l i r z Y G α c 0) +
                q * (principal phase K D l s + conversion D l s) + cost ≤ p

theorem LocalBound.eval {z p v w : ℝ} {A : Degree → ℝ}
        (h : LocalBound K b t u l i r z y Y g G α A p)
        (hw : allowed K b t u l (.face i r z) (v,0) (w,0)) :
        α * share i * (wt t l i r z * row y g l v) +
            other b.two α * share i * (wt u l i r z * row Y G l w) +
            weighted i r z A (speeds b.two t u l (.face i r z) (v,0) (w,0)) ≤ p := by
    obtain ⟨phase,cost,hd,hp⟩ := h
    let s := Site.face i r z
    let D := shifts b.two t u
    let a := anchor phase K t l i r z
    let c := anchor phase K u l i r z
    let q := weighted i r z A 1
    have hx : |v-a| ≤ radius phase b.here s := by
        simpa only [a, anchor, s, displacement, error, ← sub_sub] using remainder phase hw.1
    have hz : |w-c| ≤ radius phase b.here s := by
        simpa only [c, anchor, s, displacement, error, ← sub_sub] using remainder phase hw.2.1
    have he : delta b.two t u l s (v,0) (w,0) - principal phase K D l s =
            diff b.two (v-a) (w-c) := by
        simp only [delta, D, phase_shifts, a, c, anchor, principal, relative_phase, s,
            displacement, error]
        cases b.two <;> cases phase <;> simp [diff] <;> ring
    have hk := remainder phase hw.2.2
    change |delta b.two t u l s (v,0) (w,0) - principal phase K D l s| ≤ _ at hk
    rw [he] at hk
    have hv := hd.bound (line_deriv t l i r z y g α a) (line_deriv u l i r z Y G α c)
        hx hz hk
    have eq : speeds b.two t u l s (v,0) (w,0) =
            diff b.two (v-a) (w-c) + (principal phase K D l s + conversion D l s) := by
        rw [speeds, velocity_eq, ← he]
        unfold delta D
        ring
    have hs : α * share i * (wt t l i r z * row y g l v) +
            other b.two α * share i * (wt u l i r z * row Y G l w) =
            diff b.two (line t l i r z y g α a (v-a)) (line u l i r z Y G α c (w-c)) := by
        cases b.two <;> simp [line,other,diff]
        ring
    rw [hs,weighted_factor,eq]
    change diff b.two (line t l i r z y g α a 0) (line u l i r z Y G α c 0) +
        q * (principal phase K D l s + conversion D l s) + cost ≤ p at hp
    change _ + q * _ ≤ p
    change _ + q * diff b.two (v-a) (w-c) ≤
        diff b.two (line t l i r z y g α a 0) (line u l i r z Y G α c 0) + cost at hv
    linarith only [hv,hp]

theorem panels_of_local {C : Moments} {B : Charges}
        (h : ∀ l i r, ∃ f : ℝ → ℝ, Integrable f Shape.uniform ∧
            (∀ᵐ z ∂Shape.uniform, LocalBound K b t u l i r z y Y g G α (C l i r) (f z)) ∧
            (∫ z, f z ∂Shape.uniform) ≤ B l i r) :
        Panels K b t u y Y g G α (other b.two α) C B := by
    intro l i r
    obtain ⟨f,hi,hf,hp⟩ := h l i r
    refine ⟨f,hi,?_,hp⟩
    filter_upwards [hf] with z hz
    rintro _ ⟨v,w,hw,rfl⟩
    exact hz.eval hw

/-- Support function for an interval specified in both the original and
the phase-corrected coordinates. The signed translation is kept exactly. -/
def boxPrice (K : Model) (B : Panel.Box) (D : Edges) (l : Bool) (s : Site) (q : ℝ) :=
    q * conversion D l s +
        min (|q| * B.raw s.row) (q * phaseAt D l * K.axis s + |q| * B.off s.row)

theorem box_price {s : Site} {x : ℝ} {D : Edges} {B : Panel.Box}
        (h : B.at K D l s x) (q : ℝ) :
        q * (x + conversion D l s) ≤ boxPrice K B D l s q := by
    have bound {z c : ℝ} (p : |z| ≤ c) : q * z ≤ |q| * c := by
        apply (le_abs_self _).trans
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left p (abs_nonneg _)
    rw [boxPrice,mul_add,add_comm]
    apply add_le_add le_rfl
    exact le_min (bound h.1) (by linarith only [bound h.2])

theorem correction_of_price {C : Moments} {B : Charges}
        (h : ∀ l i r, Upper Shape.uniform (fun z p =>
            p = boxPrice K b.delta (shifts b.two t u) l (.face i r z)
                (weighted i r z (C l i r) 1)) (B l i r)) :
        Correction K b t u C B := by
    intro l i r
    refine (h l i r).weaken ?_
    rintro z _ ⟨v,w,hw,rfl⟩
    refine ⟨_,rfl,?_⟩
    simp only [zero_mul, zero_add, weighted_factor i r z (C l i r)
        (speeds b.two t u l (.face i r z) (v,0) (w,0))]
    rw [speeds,velocity_eq]
    exact box_price hw.2.2 _

end Interior

namespace ReceiverBox

def along (r a b : ℝ) := (1-r)*a + r*b

variable {K : Model} {b : Request} {t u : Edges} {l : Bool} {s : Site} {v w : Pair}
    {α β σ g G h H y Y r p q : ℝ} {C : Moments} {B D : Charges}

private theorem along_le (hr : r ∈ Icc (0:ℝ) 1) {a b : ℝ} (ha : a ≤ p) (hb : b ≤ p) :
        along r a b ≤ p := by
    unfold along
    linarith only [mul_le_mul_of_nonneg_left ha (sub_nonneg.mpr hr.2),
        mul_le_mul_of_nonneg_left hb hr.1]

private theorem combine {μ : Measure ℝ} {S T U : ℝ → ℝ → Prop}
        (hr : r ∈ Icc (0:ℝ) 1) (h : Upper μ S p) (k : Upper μ T q)
        (hu : ∀ x z, U x z → ∃ a b, S x a ∧ T x b ∧ z = along r a b) :
        Upper μ U (along r p q) := by
    obtain ⟨f, hi, hf, hp⟩ := h
    obtain ⟨g, hj, hg, hq⟩ := k
    have h₁ := sub_nonneg.mpr hr.2
    refine ⟨_, (hi.const_mul (1-r)).add (hj.const_mul r), ?_, ?_⟩
    · filter_upwards [hf, hg] with x hx hz
      intro z h
      obtain ⟨a,b,ha,hb,rfl⟩ := hu x z h
      exact add_le_add (mul_le_mul_of_nonneg_left (hx a ha) h₁)
          (mul_le_mul_of_nonneg_left (hz b hb) hr.1)
    rw [integral_add' (hi.const_mul (1-r)) (hj.const_mul r), integral_const_mul,
        integral_const_mul]
    exact add_le_add (mul_le_mul_of_nonneg_left hp h₁) (mul_le_mul_of_nonneg_left hq hr.1)

private theorem combine_panels (hr : r ∈ Icc (0:ℝ) 1)
        (p₀ : Panels K b t u y Y g G α β C B) (p₁ : Panels K b t u y Y h H α β C D) :
        Panels K b t u y Y (along r g h) (along r G H) α β C
            (fun l i j => along r (B l i j) (D l i j)) := by
    intro l i j
    apply combine hr (p₀ l i j) (p₁ l i j)
    rintro z _ ⟨v,w,hv,rfl⟩
    refine ⟨_,_,⟨v,w,hv,rfl⟩,⟨v,w,hv,rfl⟩,?_⟩
    unfold row term along
    ring

private def second (i : Bool) (θ v y : ℝ) :=
    (if i then y-(v-θ) else 1) * phi (y-(v-θ)) / 2

def curvature (t : Edges) (l : Bool) (s : Site) (v : Pair) (y : ℝ) :=
    match s with
    | .face .. => second true (phaseAt t l) v.1 y
    | .seam _ => second false (phaseAt t l) v.1 y - second false (phaseAt t l) v.2 y

private theorem half_along (i l : Bool) (θ v y g h r : ℝ) :
        Panel.half i θ v y (orient l (along r g h)) * phi y =
            along r (Panel.half i θ v y (orient l g) * phi y)
                (Panel.half i θ v y (orient l h) * phi y) -
            r*(1-r)*second i θ v y*(g-h)^2 := by
    unfold Panel.half Cal.test second
    rw [phi_tilt (v-θ)]
    cases i <;> cases l <;> simp [along,orient] <;> ring

theorem score_along (t : Edges) (l : Bool) (s : Site) (v : Pair) (y g h r : ℝ) :
        score t l s v y (along r g h) * phi y =
            along r (score t l s v y g * phi y) (score t l s v y h * phi y) -
                r*(1-r)*curvature t l s v y*(g-h)^2 := by
    cases s with
    | face => exact half_along true l _ _ _ _ _ _
    | seam =>
        simp only [score,curvature,sub_mul,half_along]
        unfold along
        ring

/-- The panel contribution at one receiver pair, before charging the
exterior laws. The same moment field must be used at the other corners. -/
def Point (K : Model) (b : Request) (t u : Edges) (l : Bool) (s : Site) (v w : Pair)
        (σ y α β : ℝ) (C : Moments) (g G p : ℝ) : Prop :=
    ∃ B, Panels K b t u (obs t l y) (obs u l y) g G α β C B ∧
        (∑ l, ∑ i, ∑ j, B l i j) -
            σ * diff b.two (score t l s v y g) (score u l s w y G) * phi y ≤ p

def bend (b : Request) (t u : Edges) (l : Bool) (s : Site) (v w : Pair)
        (σ y x X : ℝ) :=
    σ * diff b.two (curvature t l s v y * x^2) (curvature u l s w y * X^2)

theorem segment (hr : r ∈ Icc (0:ℝ) 1)
        (a : Point K b t u l s v w σ y α β C g G p)
        (c : Point K b t u l s v w σ y α β C h H p)
        (he : 0 ≤ q) (hq : bend b t u l s v w σ y (g-h) (G-H) ≤ 4*q) :
        Point K b t u l s v w σ y α β C (along r g h) (along r G H) (p+q) := by
    obtain ⟨B, h₀, hB⟩ := a
    obtain ⟨D, h₁, hD⟩ := c
    refine ⟨_, combine_panels hr h₀ h₁, ?_⟩
    have hu := along_le hr hB hD
    have hv : r*(1-r)*bend b t u l s v w σ y (g-h) (G-H) ≤ q := by
        refine (mul_le_mul_of_nonneg_left hq (mul_nonneg hr.1 (sub_nonneg.mpr hr.2))).trans ?_
        linarith only [mul_nonneg (sq_nonneg (r-1/2)) he]
    have hs : (∑ l, ∑ i, ∑ j, along r (B l i j) (D l i j)) =
            along r (∑ l, ∑ i, ∑ j, B l i j) (∑ l, ∑ i, ∑ j, D l i j) := by
        simp only [along, Finset.sum_add_distrib, Finset.mul_sum]
    rw [hs]
    have hp (x X : ℝ) :
            σ * diff b.two (score t l s v y x) (score u l s w y X) * phi y =
            σ * diff b.two (score t l s v y x * phi y) (score u l s w y X * phi y) := by
        cases b.two <;> simp [diff,mul_assoc,sub_mul]
    rw [hp,score_along,score_along]
    rw [hp,hp] at hu
    unfold bend at hv
    cases h₂ : b.two <;>
        simp only [h₂,diff,if_true,Bool.false_eq_true,if_false,along] at hv hu ⊢ <;>
        linarith only [hu,hv]

private theorem interpolate {a b x : ℝ} (hx : x ∈ Icc a b) :
        ∃ r ∈ Icc (0:ℝ) 1, x = along r a b := by
    rcases (hx.1.trans hx.2).eq_or_lt with h | h
    · exact ⟨0, by norm_num, by simp [along]; linarith only [h,hx.1,hx.2]⟩
    have hb := sub_pos.mpr h
    refine ⟨(x-a)/(b-a),
        ⟨div_nonneg (sub_nonneg.mpr hx.1) hb.le, (div_le_one hb).mpr (sub_le_sub hx.2 le_rfl)⟩, ?_⟩
    unfold along
    field_simp
    ring

/-- Interpolate first in the receiver difference, then in the shared
receiver. The second curvature charge keeps the difference of the two
curvatures, so it can vanish with the secant step. -/
theorem rectangle {a c A D x X fee₁ fee₂ : ℝ}
        (corners : ∀ k ∈ ({a,c} : Set ℝ), ∀ j ∈ ({A,D} : Set ℝ),
            Point K b t u l s v w σ y α β C (k+j) j p)
        (hx : x ∈ Icc a c) (hX : X ∈ Icc A D)
        (e₁ : 0 ≤ fee₁) (e₂ : 0 ≤ fee₂)
        (h₁ : bend b t u l s v w σ y (a-c) 0 ≤ 4*fee₁)
        (h₂ : bend b t u l s v w σ y (A-D) (A-D) ≤ 4*fee₂) :
        Point K b t u l s v w σ y α β C (x+X) X (p+fee₁+fee₂) := by
    obtain ⟨r,hr,rfl⟩ := interpolate hx
    obtain ⟨z,hz,rfl⟩ := interpolate hX
    have edge (j : ℝ) (hj : j ∈ ({A,D} : Set ℝ)) :
            Point K b t u l s v w σ y α β C (along r a c+j) j (p+fee₁) := by
        have h := segment hr (corners a (by simp) j hj) (corners c (by simp) j hj)
            e₁ (by rwa [sub_self,add_sub_add_right_eq_sub])
        rwa [show along r (a+j) (c+j) = along r a c+j by unfold along; ring,
             show along r j j = j by unfold along; ring] at h
    have h := segment hz (edge A (by simp)) (edge D (by simp)) e₂
        (by rwa [add_sub_add_left_eq_sub])
    rwa [show along z (along r a c+A) (along r a c+D) = along r a c+along z A D by
        unfold along; ring] at h

/-- The second endpoint is unused in an absolute row. -/
theorem interval {a c : ℝ} (hb : b.two = false)
        (ha : Point K b t u l s v w σ y α 0 C a 0 p)
        (hc : Point K b t u l s v w σ y α 0 C c 0 p) (hg : g ∈ Icc a c)
        (he : 0 ≤ q) (hq : bend b t u l s v w σ y (a-c) 0 ≤ 4*q) :
        Point K b t u l s v w σ y α 0 C g G (p+q) := by
    obtain ⟨r,hr,rfl⟩ := interpolate hg
    obtain ⟨B,hB,hp⟩ := segment hr ha hc he (by rwa [sub_self])
    refine ⟨B, ?_, ?_⟩
    · simpa only [Panels,zero_mul,add_zero] using hB
    simpa only [hb,diff,Bool.false_eq_true,if_false] using hp

theorem support {f : ℝ}
        (h : ∀ g G, Receivers K b t u (obs t l y) (obs u l y) g G →
            ∃ α β p q, Point K b t u l s v w σ y α β C g G p ∧
                Exterior b t u (obs t l y) (obs u l y) g G α β q ∧ p + (∑ j, q j) ≤ f) :
        Support K b t u l s v w σ y C f := by
    intro g G hg
    obtain ⟨a,c,p,q,⟨B,hB,hp⟩,he,hf⟩ := h g G hg
    refine ⟨a,c,B,q,hB,he,?_⟩
    unfold total
    linarith only [hp,hf]

end ReceiverBox

/-- A tighter input box can reuse an absolute certificate from a larger one. -/
structure Contained (A B : Panel.Box) : Prop where
    raw : ∀ i, A.raw i ≤ B.raw i
    off : ∀ i, A.off i ≤ B.off i
    angle : A.angle ≤ B.angle
    edge : A.edge ≤ B.edge

namespace Contained

variable {A B : Panel.Box}

theorem atSite (h : Contained A B) {D : Edges} {l : Bool} {s : Site} {x : ℝ}
        (h' : A.at K D l s x) : B.at K D l s x :=
    ⟨h'.1.trans (h.raw _), h'.2.trans (h.off _)⟩

theorem allow (h : Contained A B) {l : Bool} {s : Site} {v w : Pair}
        (p : allowed K (absolute A) t u l s v w) :
        allowed K (absolute B) t u l s v w :=
    ⟨h.atSite p.1, h.atSite p.2.1, h.atSite p.2.2⟩

theorem site (h : Contained A B) {l : Bool} {s : Site} {v w : Pair}
        (p : sitePair K (absolute A) t u l s v w) :
        sitePair K (absolute B) t u l s v w := by
    refine ⟨h.allow p.1, ?_⟩
    cases s with
    | face => exact trivial
    | seam => exact ⟨h.allow p.2.1, h.allow p.2.2⟩

theorem edges (h : Contained A B) {D : Edges} (p : A.onEdges D) : B.onEdges D :=
    ⟨p.1.trans h.angle, fun l => (p.2 l).trans h.edge⟩

theorem ends (h : Contained A B) (p : Endpoints K (absolute A) t u) :
        Endpoints K (absolute B) t u :=
    ⟨p.left, p.right, ⟨h.edges p.bounds.1, h.edges p.bounds.2⟩,
        h.edges p.step, fun l j => h.allow (p.cuts l j)⟩

theorem panels (h : Contained A B) {g G : ℝ} {q : Charges}
        (p : Panels K (absolute B) t u y Y g G α β C q) :
        Panels K (absolute A) t u y Y g G α β C q := by
    intro l i r
    obtain ⟨f, hi, hf, he⟩ := p l i r
    refine ⟨f, hi, ?_, he⟩
    filter_upwards [hf] with z hz
    rintro a ⟨v, w, hv, ha⟩
    exact hz _ ⟨v, w, h.allow hv, ha⟩

theorem support (h : Contained A B) {l : Bool} {s : Site} {v w : Pair} {σ f : ℝ}
        (p : Support K (absolute B) t u l s v w σ y C f) :
        Support K (absolute A) t u l s v w σ y C f := by
    intro g G hg
    obtain ⟨a, b, q, Q, hp, he, hm⟩ := p g G fun _ _ _ _ hc => hg _ _ _ _ (h.panels hc)
    exact ⟨a, b, q, Q, h.panels hp, he, hm⟩

theorem restrict (h : Contained A B) {R : Prices} (p : Bounds K (absolute B) R) :
        Bounds K (absolute A) R := by
    intro s hs
    obtain ⟨c, d, hp⟩ := p s hs
    refine ⟨c, d, ?_⟩
    intro t u he l v w hv σ hσ
    obtain ⟨C, f, E, hi, hf, hc, hm, hq⟩ := hp t u (h.ends he) l v w (h.site hv) σ hσ
    refine ⟨C, f, E, hi, ?_, hc, h.panels hm, hq⟩
    filter_upwards [hf] with y hy
    exact h.support hy

end Contained

open CoreShrinkWitness

namespace Active

private theorem left_zero (l : Bool) (i : Index) (k : Fin 28) (f : Feature) :
        s.model.gram (l,.inl (i,Fin.natAdd 8 k)) f = 0 := by
    fin_cases k <;> rfl

private theorem band_zero (l L : Bool) (i j : Index) (k : Fin 28) (n : Fin 8) :
        s.model.gram (l,.inl (i,Fin.castAdd 28 n)) (L,.inl (j,Fin.natAdd 8 k)) = 0 := by
    fin_cases n <;> fin_cases k <;> rfl

theorem face (l : Bool) (i : Index) (r : Bool) (z : ℝ) (f : Feature) :
        coefficient s.model l (.face i r z) f =
            ∑ k : Fin 8, basis i (coord i r z) (Fin.castAdd 28 k) *
                s.model.gram (l,.inl (i,Fin.castAdd 28 k)) f := by
    rw [coefficient, Fin.sum_univ_add (a := 8) (b := 28)]
    simp only [left_zero, mul_zero, Finset.sum_const_zero, add_zero]

theorem inactive (l : Bool) (a : Site) (L : Bool) (i : Index) (r : Bool) (k : Fin 28) :
        linear s.model l a L i r (Fin.natAdd 8 k) = 0 := by
    cases a with
    | face =>
        rw [linear,face]
        simp only [band_zero,mul_zero,Finset.sum_const_zero]
    | seam => fin_cases k <;> rfl

/-- Only eight powers in each of the six bands are active. -/
def mass (A E : Moments) (σ : ℝ) (l : Bool) (a : Site)
        (L : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    ∑ n : Fin 8, let k := Fin.castAdd 28 n
        (|-σ * linear s.model l a L i r k - A L i r k| + E L i r k) * |localMoment i r z k|

def speed (b : Request) (D : Edges) (l : Bool) (a : Site) :=
    min (b.delta.raw a.row + |conversion D l a|)
        (b.delta.off a.row + |phaseAt D l * s.model.axis a + conversion D l a|)

private theorem speed_le {b : Request} {t u : Edges} {l : Bool} {a : Site} {v w : Pair}
        (h : allowed s.model b t u l a v w) :
        |speeds b.two t u l a v w| ≤ speed b (shifts b.two t u) l a := by
    let D := shifts b.two t u
    let x := delta b.two t u l a v w
    let q := phaseAt D l * s.model.axis a
    rw [speeds,velocity_eq]
    change |x + conversion D l a| ≤ _
    apply le_min ((abs_add_le _ _).trans (add_le_add h.2.2.1 le_rfl))
    rw [show x + conversion D l a = x - q + (q + conversion D l a) by ring]
    exact (abs_add_le _ _).trans (add_le_add h.2.2.2 le_rfl)

variable {A E D : Moments} {l L r : Bool} {a : Site} {σ : ℝ} {i : Index}

private theorem mass_le (h : ∀ l i r k, |D l i r k - A l i r k| ≤ E l i r k)
        (ha : ∀ k : Fin 28, A L i r (Fin.natAdd 8 k) = 0)
        (he : ∀ k : Fin 28, E L i r (Fin.natAdd 8 k) = 0) (z : ℝ) :
        |weighted i r z (fun k => -σ * linear s.model l a L i r k - D L i r k) 1| ≤
            mass A E σ l a L i r z := by
    have hd (k : Fin 28) : D L i r (Fin.natAdd 8 k) = 0 := by
        have hu := h L i r (Fin.natAdd 8 k)
        rwa [ha,he,sub_zero,abs_nonpos_iff] at hu
    rw [weighted,dot,Fin.sum_univ_add (a := 8) (b := 28)]
    simp only [inactive,mul_zero,hd,sub_zero,zero_mul,Finset.sum_const_zero,add_zero,mul_one]
    apply (Finset.abs_sum_le_sum_abs _ _).trans
    apply Finset.sum_le_sum
    intro n _
    let k := Fin.castAdd 28 n
    rw [abs_mul]
    apply mul_le_mul_of_nonneg_right _ (abs_nonneg _)
    have hs := h L i r k
    rw [abs_sub_comm] at hs
    have hu := (abs_add_le (-σ * linear s.model l a L i r k - A L i r k)
        (A L i r k - D L i r k)).trans (add_le_add le_rfl hs)
    rwa [sub_add_sub_cancel] at hu

theorem correction {b : Request} {t u : Edges} {B : Charges}
        (ha : ∀ L i r (k : Fin 28), A L i r (Fin.natAdd 8 k) = 0)
        (he : ∀ L i r (k : Fin 28), E L i r (Fin.natAdd 8 k) = 0)
        (hp : ∀ L i r, Upper Shape.uniform (fun z x =>
            x = mass A E σ l a L i r z * speed b (shifts b.two t u) L (.face i r z)) (B L i r))
        (D : Moments) (h : ∀ L i r k, |D L i r k - A L i r k| ≤ E L i r k) :
        Correction s.model b t u (fun L i r k => -σ * linear s.model l a L i r k -
            D L i r k) B := by
    intro L i r
    apply (hp L i r).weaken
    rintro z _ ⟨v,w,hw,rfl⟩
    refine ⟨_,rfl,?_⟩
    simp only [zero_mul,zero_add]
    have hm := mass_le (l := l) (a := a) (σ := σ) h (ha L i r) (he L i r) z
    have hs := speed_le hw
    apply (le_abs_self _).trans
    rw [Interior.weighted_factor,abs_mul]
    exact mul_le_mul hm hs (abs_nonneg _) ((abs_nonneg _).trans hm)

end Active

namespace Envelope

theorem slope_bound (i : Index) {x : ℝ} (hx : x ∈ Icc (prev i 0) (base i)) :
        |slope i x| ≤ 0.04 := by
    obtain ⟨h,k⟩ := ReferenceEnergy.Diagonal.slope_bounds i hx
    exact (abs_of_pos (lt_of_lt_of_le (by norm_num) h)).le.trans k

def region (i : Index) (r : Bool) := shapeRow i (if r then base i else prev i 0)

theorem row_eq (i : Index) (r : Bool) {z : ℝ} (hz : z ∈ Ioo (0:ℝ) 1) :
        (Site.face i r z).row = region i r := by
    by_cases hi : i = 0
    · simp [Site.row,region,shapeRow,hi]
    have hm : splitAt i (prev i 0) (base i) = base i - 1 := by
        rw [splitAt,if_neg hi]
        ring
    have hh := nominal_width i
    cases r
    · have hl : coord i false z ≤ base i - 1 := by
          change mix (prev i 0) (splitAt i (prev i 0) (base i)) z ≤ _
          rw [hm]
          exact (mix_mem (by linarith only [hh]) (Ioo_subset_Icc_self hz)).2
      have hp : prev i 0 ≤ base i - 1 := by linarith only [hh]
      simp [Site.row,region,shapeRow,hi,hp,hl]
    have hr : ¬coord i true z ≤ base i - 1 := by
        change ¬mix (splitAt i (prev i 0) (base i)) (base i) z ≤ _
        rw [hm,mix]
        linarith only [hz.1]
    norm_num [Site.row,region,shapeRow,hi,hr]

def travel (D : Edges) (l : Bool) (i : Index) (r : Bool) :=
    if i = 0 ∨ r = true then max |low D l i| |D l i| else |low D l i|

theorem move_bound (D : Edges) (l : Bool) (i : Index) (r : Bool) {z : ℝ}
        (hz : z ∈ Icc (0:ℝ) 1) : |move D l i r z| ≤ travel D l i r := by
    let a := low D l i
    let b := D l i
    let m := max |a| |b|
    have ha : |a| ≤ m := le_max_left _ _
    have hb : |b| ≤ m := le_max_right _ _
    have hc : |(a+b)/2| ≤ m := by
        rw [abs_div,abs_of_pos (by norm_num : (0:ℝ) < 2)]
        linarith only [ha,hb,abs_add_le a b]
    have hm {x y : ℝ} (hx : |x| ≤ m) (hy : |y| ≤ m) : |mix x y z| ≤ m := by
        have h := mix_sub (c := 0) (d := 0) (by rwa [sub_zero] : |x-0| ≤ m)
            (by rwa [sub_zero] : |y-0| ≤ m) hz
        simpa [mix] using h
    by_cases hi : i = 0
    · subst i
      cases r <;> simp only [move,travel,true_or,if_true,Bool.false_eq_true,if_false]
      · exact hm ha hc
      exact hm hc hb
    cases r
    · simp [move,travel,hi,mix]
    simp only [move,travel,hi,if_false,or_true,if_true]
    exact hm ha hb

def speedCap (b : Request) (D : Edges) (l : Bool) (i : Index) (r : Bool) :=
    b.delta.raw (region i r) + (b.delta.angle + 0.04 * travel D l i r)

theorem speed_bound {b : Request} {t u : Edges} (he : Endpoints s.model b t u)
        (l : Bool) (i : Index) (r : Bool) {z : ℝ} (hz : z ∈ Ioo (0:ℝ) 1) :
        Active.speed b (shifts b.two t u) l (.face i r z) ≤
            speedCap b (shifts b.two t u) l i r := by
    apply (min_le_left _ _).trans
    rw [row_eq i r hz,speedCap,conversion]
    apply add_le_add le_rfl
    apply (abs_sub _ _).trans
    rw [abs_mul,phaseAt,orient_abs]
    have h := Ioo_subset_Icc_self hz
    exact add_le_add he.step.1 (mul_le_mul (slope_bound i (coord_mem i r h))
        (move_bound _ _ _ _ h) (abs_nonneg _) (by norm_num))

/-- Integrating the nominal panel weight is an exact source probability,
with half weight on each copy of the central panel. -/
def probability (i : Index) (r : Bool) :=
    share i * (survival (start i r (prev i 0) (base i)) -
        survival (stop i r (prev i 0) (base i)))

private theorem positive (i : Index) (r : Bool) (z : ℝ) : 0 ≤ refWeight i r z := by
    have e := (default_valid i).range r
    exact mul_nonneg (by split <;> norm_num)
        (mul_nonneg (sub_nonneg.mpr e.2.1.le) (sourcePDF_pos _).le)

theorem weight_integral (i : Index) (r : Bool) :
        (∫ z, refWeight i r z ∂Shape.uniform) = probability i r := by
    let a := start i r (prev i 0) (base i)
    let b := stop i r (prev i 0) (base i)
    have e : a < b := ((default_valid i).range r).2.1
    have k := affine (fun _ => (1:ℝ)) e
    rw [setIntegral_const,smul_eq_mul,mul_one] at k
    simp only [mul_one] at k
    unfold refWeight
    rw [integral_const_mul, probability, ← Cal.mass_tail e.le]
    exact congrArg (fun x => share i * x) k.symm

def allowance (A E : Moments) (σ : ℝ) (l : Bool) (a : Site) (L : Bool) (i : Index) (r : Bool) :=
    ∑ n : Fin 8, let k := Fin.castAdd 28 n
        (|-σ * linear s.model l a L i r k - A L i r k| + E L i r k) * amplitude i ^ n.val

theorem mass_bound {A E : Moments} (he : ∀ l i r k, 0 ≤ E l i r k)
        (σ : ℝ) (l : Bool) (a : Site) (L : Bool) (i : Index) (r : Bool)
        {z : ℝ} (hz : z ∈ Icc (0:ℝ) 1) :
        Active.mass A E σ l a L i r z ∈
            Icc 0 (refWeight i r z * allowance A E σ l a L i r) := by
    have h := positive i r z
    constructor
    · apply Finset.sum_nonneg
      intro n _
      exact mul_nonneg (add_nonneg (abs_nonneg _) (he _ _ _ _)) (abs_nonneg _)
    rw [allowance, Finset.mul_sum]
    apply Finset.sum_le_sum
    intro n _
    dsimp only [localMoment,basis]
    rw [abs_mul,abs_of_nonneg h,abs_pow,mul_left_comm (refWeight i r z)]
    apply mul_le_mul_of_nonneg_left _ (add_nonneg (abs_nonneg _) (he _ _ _ _))
    apply mul_le_mul_of_nonneg_left _ h
    exact pow_le_pow_left₀ (abs_nonneg _) (range_signal i (coord_mem i r hz)) n.val

namespace Probability

private def series : List ℝ :=
    [0,1/1,0,1/3,0,1/15,0,1/105,0,1/945,0,1/10395,0,1/135135,0,1/2027025,0,1/34459425,0,
        1/654729075,0,1/13749310575,0,1/316234143225,0,1/7905853580625,0,
        1/213458046676875,0,1/6190283353629375]

private theorem small_q {x a b L U : ℝ} (hx : 0 ≤ x) (ha : 0 ≤ a)
        (hl : a ≤ Real.exp (-(x^2/2))) (hu : Real.exp (-(x^2/2)) ≤ b)
        (hs : 0 ≤ pe series x)
        (lo : L ≤ 1/2 - 0.3989422804014327*b*pe series x -
            0.3989422804014327*(1/6190283353629375)*x^31/31)
        (hi : 1/2 - 0.3989422804014326*a*pe series x ≤ U) :
        Q x ∈ Icc L U := by
    have e (y : ℝ) : pe (pd series) y - y * pe series y =
            1 - (1/6190283353629375) * y^30 := by
        simp only [series,pe,pd,padd]
        ring
    have z : pe series 0 = 0 := by norm_num [series,pe]
    exact ⟨le_Q_series hx (by norm_num) z e hs hu (by norm_num at lo ⊢; exact lo),
        Q_le_series hx (by norm_num) z e hs hl ha hi⟩

private def num11 : List ℝ := [3840,0,12645,0,6090,0,938,0,54,0,1]
private def den11 : List ℝ := [0,10395,0,17325,0,6930,0,990,0,55,0,1]
private def rest11 : List ℝ := [0,6555,0,4680,0,840,0,52,0,1,0]

private def num12 : List ℝ := [0,35685,0,41685,0,12558,0,1422,0,65,0,1]
private def den12 : List ℝ := [10395,0,62370,0,51975,0,13860,0,1485,0,66,0,1]
private def rest12 : List ℝ := [10395,0,26685,0,10290,0,1302,0,63,0,1,0]

private theorem large_q {x a b L U : ℝ} (hx : 0 < x) (ha : 0 ≤ a)
        (hl : a ≤ Real.exp (-(x^2/2))) (hu : Real.exp (-(x^2/2)) ≤ b)
        (hl₀ : 0 < pe den12 x) (hu₀ : 0 < pe den11 x) (hd : 479001600 ≤ pe den12 x ^ 2)
        (lo : L ≤ 0.39894228 * a * pe num12 x / pe den12 x)
        (hi : 0.398942281 * b * pe num11 x / pe den11 x ≤ U) : Q x ∈ Icc L U := by
    constructor
    · exact le_Q_of (R := rest12) (c := -479001600) hx (by norm_num [num12])
          (by norm_num [den12]) (by norm_num [rest12]) hl₀
          (fun y => by simp only [num12,den12,rest12,pe]; ring)
          (fun y => by simp only [num12,den12,pe,pd,padd]; ring)
          (by norm_num) (by simpa using hd) hl ha lo
    exact Q_le_of (R := rest11) (c := 39916800) hx (by norm_num [num11])
        (by norm_num [den11]) (by norm_num [rest11]) hu₀
        (fun y => by simp only [num11,den11,rest11,pe]; ring)
        (fun y => by simp only [num11,den11,pe,pd,padd]; ring) (by norm_num) hu hi

private theorem knot0 : survival 3.294624623518283 ∈
        Icc (0.254971225:ℝ) 0.254972755 := by
    rw [survival_eq]
    apply small_q (a := 0.804856685) (b := 0.804856717)
    all_goals first | exp_bound | norm_num [series,pe]

private theorem knot1 : survival 8.963610305449927 ∈
        Icc (0.0365085791:ℝ) 0.0365087981 := by
    rw [survival_eq]
    apply small_q (a := 0.200502971) (b := 0.200502979)
    all_goals first | exp_bound | norm_num [series,pe]

private theorem knot2 : survival 9.963610305449927 ∈
        Icc (0.0231458757:ℝ) 0.0231460146 := by
    rw [survival_eq]
    apply small_q (a := 0.137315974) (b := 0.13731598)
    all_goals first | exp_bound | norm_num [series,pe]

private theorem knot3 : survival 15.872317120805644 ∈
        Icc (0.000750566791:ℝ) 0.000750571294 := by
    rw [survival_eq]
    apply large_q (a := 0.00648275934) (b := 0.0064827596)
    all_goals first | exp_bound | norm_num [num11,den11,num12,den12,pe]

private theorem knot4 : survival 16.872317120805644 ∈
        Icc (0.000369797609:ℝ) 0.000369799828 := by
    rw [survival_eq]
    apply large_q (a := 0.00336777928) (b := 0.00336777941)
    all_goals first | exp_bound | norm_num [num11,den11,num12,den12,pe]

private theorem knot5 : survival 23.168841239096252 ∈
        Icc (1.7953394e-6:ℝ) 1.79535017e-6 := by
    rw [survival_eq]
    apply large_q (a := 2.17498411e-5) (b := 2.17498419e-5)
    all_goals first | exp_bound | norm_num [num11,den11,num12,den12,pe]

private theorem knot6 : survival 24.168841239096252 ∈
        Icc (6.69860707e-7:ℝ) 6.69864726e-7 := by
    rw [survival_eq]
    apply large_q (a := 8.43890703e-6) (b := 8.43890737e-6)
    all_goals first | exp_bound | norm_num [num11,den11,num12,den12,pe]

private theorem knot7 : survival 30.972097192235628 ∈
        Icc (2.92500385e-10:ℝ) 2.9250214e-10 := by
    rw [survival_eq]
    apply large_q (a := 4.65457091e-9) (b := 4.65457109e-9)
    all_goals first | exp_bound | norm_num [num11,den11,num12,den12,pe]

private theorem knot8 : survival 31.972097192235628 ∈
        Icc (8.05790027e-11:ℝ) 8.05794862e-11 := by
    rw [survival_eq]
    apply large_q (a := 1.32176219e-9) (b := 1.32176224e-9)
    all_goals first | exp_bound | norm_num [num11,den11,num12,den12,pe]

private theorem knot9 : survival 39.375 ∈
        Icc (1.70370918e-15:ℝ) 1.7037194e-15 := by
    rw [survival_eq]
    apply large_q (a := 3.41568747e-14) (b := 3.41568761e-14)
    all_goals first | exp_bound | norm_num [num11,den11,num12,den12,pe]

private theorem knot10 : survival 40.375 ∈
        Icc (3.37382218e-16:ℝ) 3.37384242e-16 := by
    rw [survival_eq]
    apply large_q (a := 6.93072119e-15) (b := 6.93072146e-15)
    all_goals first | exp_bound | norm_num [num11,den11,num12,den12,pe]

private def leftMass : Index → ℝ :=
    ![0.122517681,0.218469855,0.022396048,0.000368014414,6.69590302e-7,
        8.0579958e-11]

private def rightMass : Index → ℝ :=
    ![0.122517681,0.0133631443,0.000380781748,1.12551583e-6,2.11928376e-10,
        1.36637205e-15]

def upper (i : Index) (r : Bool) := if r then rightMass i else leftMass i

theorem bound (i : Index) (r : Bool) : Envelope.probability i r ≤ upper i r := by
    have h₀ : survival 0 = 1/2 := by rw [survival_eq,zero_div,Q_zero]
    have h₁ : survival (-3.294624623518283) = 1-survival 3.294624623518283 := by
        have h := Cal.F_flip 3.294624623518283
        rw [Cal.F_tail] at h
        linarith
    have h₂ : prev i 0 = (![-base 0,base 0,base 1,base ⟨2,by decide⟩,
            base ⟨3,by decide⟩,base ⟨4,by decide⟩]) i := by
        fin_cases i <;> simp only [prev,neg_zero,cut_zero] <;> rfl
    simp only [Envelope.probability,start,stop,splitAt,h₂]
    have k0 := knot0
    have k1 := knot1
    have k2 := knot2
    have k3 := knot3
    have k4 := knot4
    have k5 := knot5
    have k6 := knot6
    have k7 := knot7
    have k8 := knot8
    have k9 := knot9
    have k10 := knot10
    norm_num at h₁ k0 k1 k2 k3 k4 k5 k6 k7 k8 k9 k10
    fin_cases i <;> cases r <;>
        norm_num [base,Matrix.cons_val,share,upper,leftMass,rightMass]
    · linarith only [h₁,h₀,k0.1]
    · linarith only [h₁,h₀,k0.1]
    · linarith only [k0.2,k1.1]
    · linarith only [k1.2,k2.1]
    · linarith only [k2.2,k3.1]
    · linarith only [k3.2,k4.1]
    · linarith only [k4.2,k5.1]
    · linarith only [k5.2,k6.1]
    · linarith only [k6.2,k7.1]
    · linarith only [k7.2,k8.1]
    · linarith only [k8.2,k9.1]
    · linarith only [k9.2,k10.1]

end Probability

def amount (b : Request) (D : Edges) (A E : Moments) (σ : ℝ) (l : Bool)
        (a : Site) (L : Bool) (i : Index) (r : Bool) :=
    Probability.upper i r * (allowance A E σ l a L i r * max (speedCap b D L i r) 0)

theorem correction {b : Request} {t u : Edges} {A E : Moments} {σ : ℝ} {l : Bool} {a : Site}
        (ht : Endpoints s.model b t u)
        (ha : ∀ L i r (k : Fin 28), A L i r (Fin.natAdd 8 k) = 0)
        (he : ∀ L i r (k : Fin 28), E L i r (Fin.natAdd 8 k) = 0)
        (D : Moments) (h : ∀ L i r k, |D L i r k - A L i r k| ≤ E L i r k) :
        Correction s.model b t u (fun L i r k =>
            -σ * linear s.model l a L i r k - D L i r k)
            (amount b (shifts b.two t u) A E σ l a) := by
    refine Active.correction ha he ?_ D h
    intro L i r
    let P := max (speedCap b (shifts b.two t u) L i r) 0
    have hi : Integrable (refWeight i r) Shape.uniform :=
        integ (continuous_const.mul (continuous_jac _ _ _ _)).continuousOn
    refine ⟨_, hi.mul_const (allowance A E σ l a L i r * P), ?_, ?_⟩
    · filter_upwards [Shape.uniform_ae] with z hz
      rintro _ rfl
      have hu : ∀ j i r k, 0 ≤ E j i r k := fun j i r k =>
          (abs_nonneg _).trans (h j i r k)
      have hm := mass_bound (A := A) hu σ l a L i r (Ioo_subset_Icc_self hz)
      have hs := (speed_bound ht L i r hz).trans (le_max_left _ 0)
      rw [← mul_assoc]
      exact (mul_le_mul_of_nonneg_left hs hm.1).trans
          (mul_le_mul_of_nonneg_right hm.2 (le_max_right _ _))
    rw [integral_mul_const,weight_integral]
    apply mul_le_mul_of_nonneg_right (Probability.bound i r)
    apply mul_nonneg _ (le_max_right _ _)
    apply Finset.sum_nonneg
    intro n _
    apply mul_nonneg (add_nonneg (abs_nonneg _) ((abs_nonneg _).trans (h _ _ _ _)))
    exact pow_nonneg (Finset.sum_nonneg fun _ _ => abs_nonneg _) _

/-- Reduce the charge for all possible coefficient errors to one sum over
the nominal panels. Neither receiver values nor a further supremum over
the action pairs occur in this charge. -/
theorem compact {b : Request} {P : Prices} {cost : ℝ}
        (h : ∀ a : Site, a.Valid → ∃ c d : ℝ, ∀ t u, Endpoints s.model b t u →
            ∀ l v w, sitePair s.model b t u l a v w → ∀ σ : ℝ, (σ = 1 ∨ σ = -1) →
            ∃ (A E : Moments) (p : ℝ),
                Quadrature.Block (Support s.model b t u l a v w σ) (-56) 56 A E p ∧
                (∀ L i r (k : Fin 28), A L i r (Fin.natAdd 8 k) = 0) ∧
                (∀ L i r (k : Fin 28), E L i r (Fin.natAdd 8 k) = 0) ∧
                σ * residual s.model b t u 0 l a v w 0 + p + 2*cost +
                    (∑ L, ∑ i, ∑ r, amount b (shifts b.two t u) A E σ l a L i r) ≤
                    limit P a σ (evenPart b.two c d (phaseAt t l) (phaseAt u l))) :
        CompactBounds s.model b P 56 cost := by
    intro a ha
    obtain ⟨c,d,hc⟩ := h a ha
    refine ⟨c,d,?_⟩
    intro t u ht l v w hv σ hσ
    obtain ⟨A,E,p,hp,hA,hE,hq⟩ := hc t u ht l v w hv σ hσ
    exact ⟨A,E,p,_,hp,correction ht hA hE,hq⟩

namespace Baseline

open CoreStart (receiver receiver_moderate)
open ProbabilityTheory

def term (first : Bool) (a y : ℝ) := phi y * Panel.half first 0 a y (receiver y)

private theorem term_integral (first : Bool) (a : ℝ) :
        Integrable (term first a) volume ∧
            (∫ y, term first a y) = Cal.moment first receiver a / 2 := by
    have h := half_integrable receiver_moderate first 0 a
    have e := half_value receiver_moderate first 0 a
    rw [Lateral.Budget.normal] at e
    rw [noise, gaussianReal_of_var_ne_zero _ one_ne_zero,
        integrable_withDensity_iff_integrable_smul' (measurable_gaussianPDF _ _)
            (.of_forall fun _ => gaussianPDF_lt_top)] at h
    constructor
    · simpa only [term,toReal_gaussianPDF,smul_eq_mul,zero_add] using h
    simpa only [term,zero_add] using e

def before (j : Fin 5) := signal j.castSucc 0 (base j.castSucc)
def after (j : Fin 5) := signal j.succ 0 (prev j.succ 0)

def observation : Site → ℝ → ℝ
    | .face i r z => term true (signal i 0 (coord i r z))
    | .seam j => fun y => term false (before j) y - term false (after j) y

def due : Site → ℝ
    | .face i r z => fixedGrad (signal i 0 (coord i r z))
    | .seam j => Cal.moment false receiver (before j) / 2 -
        Cal.moment false receiver (after j) / 2

theorem integral (a : Site) :
        Integrable (observation a) volume ∧ (∫ y, observation a y) = due a := by
    cases a with
    | face i r z =>
        rw [observation, due, CoreStart.gradient_formula, ← Cal.first_eq receiver_moderate]
        exact term_integral _ _
    | seam j =>
        obtain ⟨h,e⟩ := term_integral false (before j)
        obtain ⟨k,f⟩ := term_integral false (after j)
        exact ⟨h.sub k,(integral_sub h k).trans (by rw [e,f]; rfl)⟩

def initialCost : Site → ℝ
    | .face i r z =>
        let x := coord i r z
        0.04 * (signal i 0 x - x)
    | .seam j => ((before j - base j.castSucc)^2 - (after j - base j.castSucc)^2)/50

def bias (a : Site) := -(initialCost a + due a)

theorem bias_bound {a : Site} (ha : a.Valid) : |bias a| ≤ 1e-14 := by
    rw [bias,abs_neg]
    cases a with
    | face i r z => exact CoreStartBase.base i _ (coord_mem i r ha)
    | seam j =>
        have h := ReferenceEnergy.tie j
        have q : prev j.succ 0 = base j.castSucc := by
            fin_cases j <;> simp only [prev,neg_zero,cut_zero] <;> rfl
        have e : initialCost (.seam j) + due (.seam j) =
                ReferenceEnergy.energy j.castSucc (base j.castSucc) -
                ReferenceEnergy.energy j.succ (prev j.succ 0) := by
            simp only [initialCost,due,before,after,ReferenceEnergy.energy,q]
            ring
        rw [e]
        exact h.trans (by norm_num)

private theorem outside {a : Site} (ha : a.Valid) {y : ℝ} (hy : 56 < |y|) :
        |observation a y| ≤ tail 56 1e-60 y := by
    have m (first : Bool) (i : Index) {x : ℝ} (hx : x ∈ Icc (prev i 0) (base i)) :
            |term first (signal i 0 x) y| ≤ tail 56 1e-60 y / 2 := by
        have g := CoreStartBase.Observation.receiver_bound y
        have h := half_tail first hy (by norm_num : |(0:ℝ)| ≤ 1)
            (show |signal i 0 x - 0| ≤ 38 by
                rw [sub_zero]
                exact (signal_bound i hx).trans (by norm_num))
            (by linarith only [g,hy] : |receiver y| ≤ 2*|y|+48)
        rw [div_right_comm,le_div_iff₀ (phi_pos _),mul_comm] at h
        rw [term,abs_mul,abs_of_pos (phi_pos _)]
        exact h
    cases a with
    | face i r z =>
        have e := m true i (coord_mem i r ha)
        rw [observation]
        linarith only [e,abs_nonneg (term true (signal i 0 (coord i r z)) y)]
    | seam j =>
        have p (i : Index) : prev i 0 ≤ base i := by linarith only [nominal_width i]
        exact (abs_sub _ _).trans ((add_le_add
            (m false j.castSucc ⟨p _,le_rfl⟩) (m false j.succ ⟨le_rfl,p _⟩)).trans (by linarith))

/-- On a face the displacement of the source point cancels against
the slope in the physical velocity. At a seam the derivative with
respect to the cut cancels against its diagonal entry. -/
def drift (t : Edges) (l : Bool) (v : Pair) : Site → ℝ
    | a@(.face i r z) => (diag a - 0.04) * (v.1 - signal i 0 (coord i r z))
    | .seam j =>
        let x := base j.castSucc
        let α := v.1 - before j
        let β := v.2 - after j
        let h := t l j.castSucc - x
        ((after j-x)*β - (before j-x)*α + h*(α-β) + (β^2-α^2)/2)/25

theorem cancel {a : Site} (ha : a.Valid) (t : Edges) (l : Bool) (v : Pair) :
        diag a * physical t l a v - motion t l a v = drift t l v a - initialCost a := by
    cases a with
    | face i r z =>
        have hp := axes.positive (.face i r z) ha
        rw [diag] at hp
        have h := (div_pos_iff_of_pos_left (by norm_num : (0:ℝ) < 0.04)).mp hp
        simp only [drift,physical,motion,diag,initialCost]
        field_simp
        ring
    | seam j =>
        simp only [drift,physical,motion,diag,initialCost,before,after]
        ring

def localCost (b : Request) (t u : Edges) (l : Bool) (a : Site) (v w : Pair) :=
    diff b.two (drift t l v a) (drift u l w a) -
        s.model.response (shifts b.two t u) 0 l a

def single (two : Bool) (x : ℝ) := if two then 0 else x

theorem cost_eq {a : Site} (ha : a.Valid) (b : Request) (t u : Edges)
        (l : Bool) (v w : Pair) :
        residual s.model b t u 0 l a v w 0 - single b.two (due a) =
            localCost b t u l a v w + single b.two (bias a) := by
    have x := cancel ha t l v
    have z := cancel ha u l w
    simp only [Panel.residual,Model.applied,speeds,costs,localCost,single,diff,bias]
    split <;> linarith only [x,z]

def credit (two : Bool) (a : Site) (σ y : ℝ) := σ * single two (observation a y)

def centered (b : Request) (t u : Edges) (l : Bool) (a : Site) (v w : Pair)
        (σ y : ℝ) (C : Moments) (p : ℝ) : Prop :=
    Support s.model b t u l a v w σ y C (p - credit b.two a σ y)

theorem budget {a : Site} (ha : a.Valid) {σ : ℝ} (hσ : σ = 1 ∨ σ = -1) (two : Bool) :
        Integrable (credit two a σ) volume ∧
        σ * single two (due a) - single two 2e-60 ≤
            ∫ y in Ioc (-56 : ℝ) 56, credit two a σ y := by
    cases two
    · obtain ⟨hi,he⟩ := integral a
      have hc : Integrable (credit false a σ) volume := hi.const_mul _
      have ev : (∫ y, credit false a σ y) = σ * due a := by
          simp only [credit,single,Bool.false_eq_true,if_false,integral_const_mul,he]
      have ht : Integrable (tail 56 1e-60) volume := by
          by_contra hn
          have k := tail_cost (by norm_num : (0:ℝ) ≤ 56) 1e-60
          rw [integral_undef hn] at k
          norm_num at k
      have h0 : ∀ᵐ y : ℝ ∂volume, y ≠ -56 := by simp [ae_iff]
      have h := hc.indicator (s := Ioc (-56 : ℝ) 56) measurableSet_Ioc
      have k : (∫ y, credit false a σ y) ≤
              ∫ y, (Ioc (-56 : ℝ) 56).indicator (credit false a σ) y + tail 56 1e-60 y := by
          apply integral_mono_ae hc (h.add ht)
          filter_upwards [h0] with y hy
          rw [Pi.add_apply]
          by_cases e : y ∈ Ioc (-56 : ℝ) 56
          · rw [indicator_of_mem e,tail,indicator_of_notMem
                (show |y| ∉ Ioi (56:ℝ) from (abs_le.mpr ⟨e.1.le,e.2⟩).not_gt),add_zero]
          rw [indicator_of_notMem e,zero_add]
          have k := outside ha (show 56 < |y| by
              by_contra! he
              exact e ⟨lt_of_le_of_ne (abs_le.mp he).1 (Ne.symm hy),(abs_le.mp he).2⟩)
          rcases hσ with rfl|rfl <;>
              simp only [credit,single,Bool.false_eq_true,if_false,one_mul,neg_one_mul] <;>
              linarith only [abs_le.mp k]
      rw [ev,integral_add h ht,integral_indicator measurableSet_Ioc,tail_cost (by norm_num)] at k
      exact ⟨hc,by simp only [single,Bool.false_eq_true,if_false]; linarith only [k]⟩
    have e : credit true a σ = fun _ => 0 := by funext y; simp [credit,single]
    simp [e,single]

theorem restore {a : Site} (ha : a.Valid) {σ : ℝ} (hσ : σ = 1 ∨ σ = -1)
        {b : Request} {t u : Edges} {l : Bool} {v w : Pair} {A E : Moments} {p : ℝ}
        (h : Quadrature.Block (centered b t u l a v w σ) (-56) 56 A E p) :
        Quadrature.Block (Support s.model b t u l a v w σ) (-56) 56 A E
            (p - (σ * single b.two (due a) - single b.two 2e-60)) := by
    obtain ⟨C,f,hC,hf,hp,hz,hE,hm⟩ := h
    obtain ⟨hi,hk⟩ := budget ha hσ b.two
    have he := hi.indicator (s := Ioc (-56:ℝ) 56) measurableSet_Ioc
    refine ⟨C,_,hC,hf.sub he,?_,?_,hE,?_⟩
    · filter_upwards [hp] with y hy
      intro hx
      rw [Pi.sub_apply,indicator_of_mem hx]
      exact hy hx
    · intro y hy
      simp only [Pi.sub_apply,indicator_of_notMem hy,sub_zero]
      exact hz y hy
    rw [integral_sub' hf he,integral_indicator measurableSet_Ioc]
    exact sub_le_sub hm hk

theorem gradient_deriv (x : ℝ) :
        HasDerivAt fixedGrad (ReferenceEnergy.Diagonal.curvature x - 0.04) x := by
    let v := err receiver x
    have h := receiver_moderate.err x
    have hi := ((moderate_id.sq.sub (moderate_const 1)).mul h.sq).sub
        (((moderate_const 4).mul moderate_id).mul h)
    have eq : Anchor.curvature receiver x =
            (∫ y, (y^2-1)*(v y)^2 - 4*y*v y ∂noise) + 2 := by
        rw [curvature_integral receiver_moderate]
        have t : (∫ y, ((y^2-1)*(v y)^2 - 4*y*v y) + 2 ∂noise) =
                (∫ y, (y^2-1)*(v y)^2 - 4*y*v y ∂noise) + 2 := by
            rw [integral_add (hi.integrable 0 1) (integrable_const _),integral_const,
                measureReal_univ_eq_one,one_smul]
        rw [← t]
        apply integral_congr_ae
        filter_upwards with y
        unfold v
        ring
    rw [CoreStart.gradient_formula]
    apply ((velocity_deriv receiver_moderate x).div_const 2).congr_deriv
    rw [eq,ReferenceEnergy.Diagonal.curvature]
    unfold v
    ring

theorem energy_deriv (x : ℝ) :
        HasDerivAt (fun z => risk receiver z / 2) (fixedGrad x) x := by
    rw [CoreStart.gradient_formula]
    exact (risk_deriv receiver_moderate x).div_const 2

open ReferenceEnergy.Diagonal (diagonal)

/-- The nominal first variation in the action of the tested site. Keep
the explicit quadratic movement of the cut as well. -/
def nominalDrift (t : Edges) (l : Bool) (v : Pair) : Site → ℝ
    | .face i r z =>
        let u := signal i 0 (coord i r z)
        (ReferenceEnergy.Diagonal.curvature u - 0.04) * (v.1-u)
    | .seam j =>
        let α := v.1 - before j
        let β := v.2 - after j
        let h := t l j.castSucc - base j.castSucc
        fixedGrad (before j)*α - fixedGrad (after j)*β +
            (h*(α-β) + (β^2-α^2)/2)/25

def remainder (two : Bool) (v w : Pair) : Site → ℝ
    | .face i r z =>
        let u := signal i 0 (coord i r z)
        3e-12 * |diff two (v.1-u) (w.1-u)|
    | .seam j =>
        1e-14 * (|diff two (v.1-before j) (w.1-before j)| +
            |diff two (v.2-after j) (w.2-after j)|)

theorem drift_error {a : Site} (ha : a.Valid) (two : Bool) (t u : Edges)
        (l : Bool) (v w : Pair) :
        |diff two (drift t l v a) (drift u l w a) -
            diff two (nominalDrift t l v a) (nominalDrift u l w a)| ≤ remainder two v w a := by
    cases a with
    | face i r z =>
        let x := coord i r z
        let U := signal i 0 x
        have h := mul_le_mul_of_nonneg_right (diagonal i (coord_mem i r ha))
            (abs_nonneg (diff two (v.1-U) (w.1-U)))
        rw [← abs_mul] at h
        refine le_trans (le_of_eq ?_) h
        apply congrArg (abs : ℝ → ℝ)
        cases two <;>
            simp only [diff,drift,nominalDrift,diag,U,x,Bool.false_eq_true,if_false,if_true] <;>
            ring
    | seam j =>
        have hx : prev j.succ 0 = base j.castSucc := by
            fin_cases j <;> simp only [prev,neg_zero,cut_zero] <;> rfl
        have p (i : Index) : prev i 0 ≤ base i := by linarith only [nominal_width i]
        have h := mul_le_mul_of_nonneg_right
            (CoreStartBase.base j.castSucc _ ⟨p _,le_rfl⟩)
            (abs_nonneg (diff two (v.1-before j) (w.1-before j)))
        have k := mul_le_mul_of_nonneg_right (CoreStartBase.base j.succ _ ⟨le_rfl,p _⟩)
            (abs_nonneg (diff two (v.2-after j) (w.2-after j)))
        rw [← abs_mul] at h k
        rw [remainder,mul_add]
        refine le_trans (le_of_eq ?_) ((abs_sub _ _).trans (add_le_add k h |>.trans_eq
            (add_comm _ _)))
        apply congrArg (abs : ℝ → ℝ)
        cases two <;>
            simp only [diff,drift,nominalDrift,before,after,hx,Bool.false_eq_true,if_false,if_true]
            <;> ring

def nominalCost (b : Request) (t u : Edges) (l : Bool) (a : Site) (v w : Pair) :=
    diff b.two (nominalDrift t l v a) (nominalDrift u l w a) -
        s.model.response (shifts b.two t u) 0 l a

theorem price {a : Site} (ha : a.Valid) {σ : ℝ} (hσ : σ = 1 ∨ σ = -1)
        (b : Request) (t u : Edges) (l : Bool) (v w : Pair) :
        σ * localCost b t u l a v w ≤
            σ * nominalCost b t u l a v w + remainder b.two v w a := by
    have h := abs_le.mp (drift_error ha b.two t u l v w)
    unfold localCost nominalCost
    rcases hσ with rfl|rfl <;> linarith only [h]

/-- The remaining compact estimate has zero constant term. The nominal
bias is charged only to the ordinary price, and only in the absolute case. -/
def Estimate (b : Request) (P : Prices) (cost : ℝ) : Prop :=
    ∀ a : Site, a.Valid → ∃ d : ℝ, ∀ t u, Endpoints s.model b t u →
        ∀ l v w, sitePair s.model b t u l a v w → ∀ σ : ℝ, (σ = 1 ∨ σ = -1) →
        ∃ (A E : Moments) (p : ℝ),
            Quadrature.Block (centered b t u l a v w σ) (-56) 56 A E p ∧
            (∀ L i r (k : Fin 28), A L i r (Fin.natAdd 8 k) = 0) ∧
            (∀ L i r (k : Fin 28), E L i r (Fin.natAdd 8 k) = 0) ∧
            σ * nominalCost b t u l a v w + remainder b.two v w a + p +
                2*cost + single b.two 2e-60 +
                (∑ L, ∑ i, ∑ r, amount b (shifts b.two t u) A E σ l a L i r) ≤
                min (P.ordinary a.row - single b.two 1e-14)
                    (P.phase a.row + σ * evenPart b.two 0 d (phaseAt t l) (phaseAt u l))

theorem Estimate.compact {b : Request} {P : Prices} {cost : ℝ}
        (h : Estimate b P cost) : CompactBounds s.model b P 56 cost := by
    apply Envelope.compact
    intro a ha
    obtain ⟨d,h⟩ := h a ha
    refine ⟨bias a,d,?_⟩
    intro t u ht l v w hv σ hσ
    obtain ⟨A,E,p,hp,hA,hE,hq⟩ := h t u ht l v w hv σ hσ
    refine ⟨A,E,_,restore ha hσ hp,hA,hE,?_⟩
    have hb : σ * single b.two (bias a) ≤ single b.two 1e-14 := by
        have k := abs_le.mp (bias_bound ha)
        rcases hσ with rfl|rfl <;> unfold single <;> split <;> linarith only [k]
    have he : evenPart b.two (bias a) d (phaseAt t l) (phaseAt u l) =
            evenPart b.two 0 d (phaseAt t l) (phaseAt u l) + single b.two (bias a) := by
        simp only [evenPart,diff,single]
        split <;> ring
    have k := congrArg (σ * ·) (cost_eq ha b t u l v w)
    have hd := price ha hσ b t u l v w
    rw [le_min_iff] at hq
    rw [limit,he,le_min_iff]
    constructor
    · linarith only [k,hb,hq.1,hd]
    linarith only [k,hq.2,hd]

end Baseline

end Envelope

private theorem last_box : Contained (s.boxes 6) (s.boxes 5) := by
    constructor
    · intro i
      conv_lhs => fun; whnf
      conv_rhs => fun; whnf
      refine Fin.cases ?_ (fun j => ?_) i
      · norm_num
      fin_cases j <;> norm_num [Matrix.cons_val]
    · intro i
      conv_lhs => fun; whnf
      conv_rhs => fun; whnf
      refine Fin.cases ?_ (fun j => ?_) i
      · norm_num
      fin_cases j <;> norm_num [Matrix.cons_val]
    · conv_lhs => arg 1; whnf
      conv_rhs => arg 1; whnf
      norm_num
    exact le_rfl

theorem raw_le_one (j : Fin 13) (i : Inner) : (s.boxes j).raw i ≤ 1 := by
    have last (n : Inner) : (s.boxes 6).raw n ≤ 1 := by
        conv_lhs => fun; whnf
        refine Fin.cases ?_ (fun k => ?_) n
        · norm_num
        fin_cases k <;> norm_num [Matrix.cons_val]
    fin_cases j <;> try exact last i
    all_goals
        conv_lhs => fun; whnf
        refine Fin.cases ?_ (fun k => ?_) i
        · norm_num
        fin_cases k <;> norm_num [Matrix.cons_val]

namespace Bayes

open CoreStart (receiver)

private theorem flip (x : ℝ) : signal 0 0 (-x) = -signal 0 0 x := by
    have p : prev 0 0 = -cut 0 0 := by simp [prev]
    have d : prev 0 0 < cut 0 0 := by rw [cut_zero]; exact CoreStart.order 0
    have e : 2*(-x-prev 0 0)/(cut 0 0-prev 0 0)-1 =
            -(2*(x-prev 0 0)/(cut 0 0-prev 0 0)-1) := by
        field_simp [(sub_pos.mpr d).ne']
        rw [p]
        ring
    simp only [signal,e,← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro j _
    have k := Cal.central_sign 0 j
    simp only [Cal.finalFrame,Cal.outward,if_true,Bool.false_eq_true,if_false,
        neg_zero,mul_zero] at k
    rw [Cal.mode_sign,← mul_assoc,neg_eq_iff_eq_neg.mp k,neg_mul]

private theorem middle (y : ℝ) (f : Bool) :
        fixedTerm f 0 (-y) = (if f then -1 else 1)*fixedTerm f 0 y := by
    have w : ((-·) : ℝ → ℝ) ⁻¹' Ioo (prev 0 0) (base 0) =
            Ioo (prev 0 0) (base 0) := by
        ext x
        simp [prev,cut_zero,neg_lt,and_comm]
    have c : Continuous (fun x => (if f then signal 0 0 x else 1) *
            phi (-y-signal 0 0 x)) := by split <;> fun_prop
    rw [fixedTerm,Cal.neg_source,w,
        integral_map measurable_neg.aemeasurable c.measurable.aestronglyMeasurable,
        fixedTerm,← integral_const_mul]
    apply setIntegral_congr_fun measurableSet_Ioo
    intro x _
    dsimp only
    rw [flip,show -y- -signal 0 0 x = -(y-signal 0 0 x) by ring,phi_even]
    cases f <;> simp

def nominal (y g : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    refWeight i r z * row y g l (signal i 0 (coord i r z))

theorem finite (y g : ℝ) (l : Bool) (i : Index) (r : Bool) :
        Integrable (nominal y g l i r) Shape.uniform :=
    integ ((continuous_const.mul (continuous_jac i r _ _)).mul
        ((row_cont y g l).comp ((smooth_signal i 0).continuous.comp
            (continuous_coord i r)))).continuousOn

private theorem panel (y g : ℝ) (l : Bool) (i : Index) :
        (∑ r, ∫ z, nominal y g l i r z ∂Shape.uniform) =
            share i * (orient l (fixedTerm true i (orient l y)) -
                g * fixedTerm false i (orient l y)) := by
    have c := (smooth_signal i 0).continuous
    have k : IntegrableOn (fun x => row y g l (signal i 0 x)) (Ioo (prev i 0) (base i))
            source := by
        cases l
        · exact (term_int c.measurable _ _).integrableOn
        exact (term_int c.measurable.neg _ _).integrableOn
    have he := (default_valid i).parts k
    let m : ℝ := if l then -1 else 1
    have h : orient l (fixedTerm true i (orient l y)) =
            m * fixedTerm true i (orient l y) := by cases l <;> simp [orient,m]
    rw [h]
    have eq : (∫ x in Ioo (prev i 0) (base i), row y g l (signal i 0 x) ∂source) =
            m * fixedTerm true i (orient l y) - g * fixedTerm false i (orient l y) := by
        simp only [fixedTerm,if_true,Bool.false_eq_true,if_false,one_mul]
        rw [← integral_const_mul,← integral_const_mul,← integral_sub
            (((numerator_integrable c.measurable _).restrict).const_mul _)
            (((kernel_integrable c.measurable _).restrict).const_mul _)]
        apply setIntegral_congr_fun measurableSet_Ioo
        intro x _
        have q : phi (orient l y-signal i 0 x) = phi (y-orient l (signal i 0 x)) := by
            cases l
            · rfl
            simpa [orient,sub_eq_add_neg,add_comm] using phi_even (y+signal i 0 x)
        simp only [row,Panel.term,q]
        cases l <;> simp only [orient,m,Bool.false_eq_true,if_true,if_false] <;> ring
    rw [← eq,he,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro r _
    simp only [nominal,refWeight,share,mul_assoc,integral_const_mul,coord]

theorem balance (y g : ℝ) :
        (∑ l, ∑ i, ∑ r, ∫ z, nominal y g l i r z ∂Shape.uniform) =
            (receiver y-g) * fixedTotal false y := by
    simp only [panel,CoreStart.receiver,sub_mul,div_mul_cancel₀ _ (CoreStart.total_pos _).ne']
    simp only [Fintype.sum_bool,Fin.sum_univ_succ (n := 5)]
    simp only [share,orient,if_true,Bool.false_eq_true,if_false,Fin.succ_ne_zero,
        one_mul,fixedTotal,middle,neg_one_mul,mul_add,Finset.mul_sum,Finset.sum_add_distrib,
        Finset.sum_sub_distrib,Finset.sum_neg_distrib]
    ring

def variation (t : Edges) (o y g : ℝ) (l : Bool) (i : Index) (r : Bool) (z v : ℝ) :=
    share i * (wt t l i r z * row y g l v) - nominal o g l i r z

def Local (K : Model) (b : Request) (t u : Edges) (o y Y g G α β : ℝ)
        (C : Moments) (B : Charges) : Prop :=
    ∀ l i r, Upper Shape.uniform (fun z value => ∃ v w : ℝ,
        allowed K b t u l (.face i r z) (v,0) (w,0) ∧
        value = α * variation t o y g l i r z v + β * variation u o Y G l i r z w +
            weighted i r z (C l i r) (speeds b.two t u l (.face i r z) (v,0) (w,0)))
        (B l i r)

def adjustment (o g G α β : ℝ) (l : Bool) (i : Index) (r : Bool) :=
    α * (∫ z, nominal o g l i r z ∂Shape.uniform) +
    β * (∫ z, nominal o G l i r z ∂Shape.uniform)

theorem Local.panels {K : Model} {b : Request} {t u : Edges} {o y Y g G α β : ℝ}
        {C : Moments} {B : Charges} (h : Local K b t u o y Y g G α β C B) :
        Panels K b t u y Y g G α β C (B + adjustment o g G α β) := by
    intro l i r
    obtain ⟨f,hf,hp,hq⟩ := h l i r
    have u₁ := (finite o g l i r).const_mul α
    have u₂ := (finite o G l i r).const_mul β
    refine ⟨_,hf.add (u₁.add u₂),?_,?_⟩
    · filter_upwards [hp] with z hz
      rintro _ ⟨v,w,hv,rfl⟩
      have p := hz _ ⟨v,w,hv,rfl⟩
      simp only [variation] at p
      simp only [Pi.add_apply]
      linarith only [p]
    rw [integral_add' hf (u₁.add u₂),integral_add' u₁ u₂,integral_const_mul,
        integral_const_mul]
    simp only [Pi.add_apply,adjustment]
    exact add_le_add hq le_rfl

theorem reprice (B : Charges) (q : Bool → ℝ) (o g G α β : ℝ) :
        total (B + adjustment o g G α β) q = total B q -
            (α * (g-receiver o) + β * (G-receiver o)) * fixedTotal false o := by
    have h := balance o g
    have k := balance o G
    simp only [total,Pi.add_apply,adjustment,Finset.sum_add_distrib,← Finset.mul_sum,h,k]
    ring

open Envelope.Baseline (observation)

theorem total_neg (y : ℝ) (f : Bool) :
        fixedTotal f (-y) = (if f then -1 else 1)*fixedTotal f y := by
    rw [fixedTotal,fixedTotal,middle,neg_neg,mul_add,Finset.mul_sum]
    congr 1
    apply Finset.sum_congr rfl
    intro j _
    cases f <;> simp
    ring

theorem reflect (l : Bool) (y : ℝ) :
        orient l (receiver (orient l y)) = receiver y := by
    cases l
    · rfl
    change -receiver (-y) = receiver y
    rw [receiver,receiver,total_neg,total_neg]
    simp [neg_div]

/-- Minus the derivative of one nominal half-score with respect to the
oriented receiver. The seam uses a signed difference of two such terms. -/
def factor (first : Bool) (y u : ℝ) :=
    let d := receiver y - u
    phi (y-u) * (if first then 1 - (y-u)*d else -d)

def output (l : Bool) (y : ℝ) (a : Site) :=
    orient l (match a with
        | .face i r z => factor true y (signal i 0 (coord i r z))
        | .seam j => factor false y (Envelope.Baseline.before j) -
            factor false y (Envelope.Baseline.after j))

def multiplier (l : Bool) (a : Site) (σ y : ℝ) :=
    σ * output l y a / fixedTotal false (orient l y)

def change (t : Edges) (l : Bool) (a : Site) (v : Pair) (y g : ℝ) :=
    score t l a v y g * phi y - observation a y +
        output l y a * (g-receiver (orient l y))

def other (two : Bool) (α : ℝ) := if two then -α else 0

theorem centered_of_local {b : Request} {t u : Edges} {l : Bool} {a : Site}
        {v w : Pair} {σ y p : ℝ} {C : Moments}
        (h : ∀ g G, Receivers s.model b t u (obs t l y) (obs u l y) g G →
            let α := multiplier l a σ y
            let β := other b.two α
            ∃ B q,
                Local s.model b t u (orient l y) (obs t l y) (obs u l y) g G α β C B ∧
                Exterior b t u (obs t l y) (obs u l y) g G α β q ∧
                total B q - σ * diff b.two (change t l a v y g) (change u l a w y G) ≤ p) :
        Envelope.Baseline.centered b t u l a v w σ y C p := by
    intro g G hg
    obtain ⟨B,q,hB,hq,hp⟩ := h g G hg
    refine ⟨_,_,_,q,hB.panels,hq,?_⟩
    have e : multiplier l a σ y * fixedTotal false (orient l y) = σ * output l y a :=
        div_mul_cancel₀ _ (CoreStart.total_pos _).ne'
    rw [reprice]
    unfold Envelope.Baseline.credit Envelope.Baseline.single other diff
    unfold diff change at hp
    split <;> rename_i ht <;> simp [ht] at hp
    · linarith only [hp,congrArg (· * (g-G)) e]
    linarith only [hp,congrArg (· * (g-receiver (orient l y))) e]

def scoreAt (first : Bool) (y x : ℝ) :=
    phi (y-x) * Cal.test first (y-x) (receiver y-x) / 2

def delta (first : Bool) (y x θ v g : ℝ) :=
    let h := g-θ-receiver y
    let u := v-θ
    scoreAt first y u - scoreAt first y x + factor first y x * θ +
        (factor first y x - factor first y u) * h +
        phi (y-u) * (if first then y-u else 1) * h^2/2

private theorem delta_eq (first : Bool) (y x θ v g : ℝ) :
        Panel.half first θ v y g * phi y - Envelope.Baseline.term first x y +
            factor first y x * (g-receiver y) = delta first y x θ v g := by
    have f (a b c : ℝ) : Panel.half first a b y c * phi y =
            phi (y-(b-a)) * Cal.test first (y-(b-a)) (c-b) / 2 := by
        rw [Panel.half,div_mul_eq_mul_div,mul_assoc,mul_comm (tilt _ _),← phi_tilt,mul_comm]
    rw [Envelope.Baseline.term,mul_comm (phi y),f,f,sub_zero]
    cases first <;>
        simp only [delta,scoreAt,factor,Cal.test,Bool.false_eq_true,if_false,if_true] <;> ring

private theorem receiver_term (l : Bool) (x g y : ℝ) :
        orient l x * (g-receiver (orient l y)) =
            x * (orient l g-receiver y) := by
    have h := reflect l y
    cases l <;> simp only [orient,if_true,Bool.false_eq_true,if_false] at h ⊢
    rw [← h]
    ring

/-- In particular there is no first-order term in the unknown receiver
perturbation, even before integrating over the observations. -/
theorem change_face (t : Edges) (l : Bool) (i : Index) (r : Bool) (z : ℝ) (v : Pair)
        (y g : ℝ) :
        change t l (.face i r z) v y g =
            delta true y (signal i 0 (coord i r z)) (phaseAt t l) v.1 (orient l g) := by
    simp only [change,score,output,observation,receiver_term,delta_eq]

theorem change_seam (t : Edges) (l : Bool) (j : Fin 5) (v : Pair) (y g : ℝ) :
        change t l (.seam j) v y g =
            delta false y (Envelope.Baseline.before j) (phaseAt t l) v.1 (orient l g) -
            delta false y (Envelope.Baseline.after j) (phaseAt t l) v.2 (orient l g) := by
    simp only [change,score,output,observation,receiver_term,← delta_eq]
    ring

/-- The part of the linearized balance arising from transport of a
source panel is a total derivative in its normalized coordinate. -/
def flux (D : Edges) (o : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    let x := coord i r z
    share i * move D l i r z * sourcePDF x * row o (receiver o) l (signal i 0 x)

def increment (D : Edges) (l : Bool) (i : Index) (r : Bool) :=
    move D l i r 1 - move D l i r 0

def transport (D : Edges) (o : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    let x := coord i r z
    let U := signal i 0 x
    let d := move D l i r z
    share i * increment D l i r * sourcePDF x * row o (receiver o) l U +
        refWeight i r z * d * (slope i x * Interior.rate o (receiver o) l U -
            x/25 * row o (receiver o) l U)

theorem move_deriv (D : Edges) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        HasDerivAt (move D l i r) (increment D l i r) z := by
    have h (a b : ℝ) : HasDerivAt (mix a b) (mix a b 1 - mix a b 0) z := by
        simpa only [mix,mul_one,mul_zero,add_zero,add_sub_cancel_left] using
            (((hasDerivAt_id' z).const_mul (b-a)).const_add a)
    cases r <;> exact h _ _

theorem flux_deriv (D : Edges) (o : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        HasDerivAt (flux D o l i r) (transport D o l i r z) z := by
    let x := coord i r z
    let u := signal i 0 x
    have dx : HasDerivAt (coord i r)
            (stop i r (prev i 0) (base i) - start i r (prev i 0) (base i)) z := by
        unfold coord pos mix
        simpa only [mul_one] using
            (((hasDerivAt_id' z).const_mul (stop i r (prev i 0) (base i) -
                start i r (prev i 0) (base i))).const_add (start i r (prev i 0) (base i)))
    have du : HasDerivAt (signal i 0) (slope i x) x :=
        ((smooth_signal i 0).differentiable le_rfl x).hasDerivAt
    have e := (((move_deriv D l i r z).const_mul (share i)).mul
        ((sourcePDF_deriv x).comp z dx)).mul
        ((Interior.row_deriv o (receiver o) l u).comp z (du.comp z dx))
    apply e.congr_deriv
    simp only [transport,refWeight,jac,coord,x,u,share,Pi.mul_apply,Function.comp_apply]
    ring

theorem transport_finite (D : Edges) (o : ℝ) (l : Bool) (i : Index) (r : Bool) :
        Integrable (transport D o l i r) Shape.uniform := by
    have dx := continuous_coord i r
    have du := (smooth_signal i 0).continuous.comp dx
    have dr := (row_cont o (receiver o) l).comp du
    have ds := (continuous_slope i).comp dx
    have dm : Continuous (move D l i r) :=
        continuous_iff_continuousAt.mpr fun z => (move_deriv D l i r z).continuousAt
    have dw : Continuous (refWeight i r) := continuous_const.mul (continuous_jac i r _ _)
    have dk : Continuous (Interior.rate o (receiver o) l) := by
        change Continuous (fun v => Interior.rate o (receiver o) l v)
        have h := continuous_phi
        cases l <;> simp only [Interior.rate,orient,Bool.false_eq_true,if_true,if_false] <;>
            fun_prop
    exact integ (((continuous_const.mul (sourcePDF_cont.comp dx)).mul dr).add
        ((dw.mul dm).mul ((ds.mul (dk.comp du)).sub ((dx.div_const _).mul dr)))).continuousOn

theorem FTC (D : Edges) (o : ℝ) (l : Bool) (i : Index) (r : Bool) :
        (∫ z, transport D o l i r z ∂Shape.uniform) =
            flux D o l i r 1 - flux D o l i r 0 := by
    rw [Shape.uniform,← intervalIntegral.integral_of_le zero_le_one]
    exact intervalIntegral.integral_eq_sub_of_hasDerivAt (fun z _ => flux_deriv _ _ _ _ _ z)
        ((intervalIntegrable_iff_integrableOn_Ioc_of_le zero_le_one).mpr
            (transport_finite D o l i r))

def outgoing (D : Edges) (o : ℝ) (l : Bool) (i : Index) :=
    D l i * sourcePDF (base i) * row o (receiver o) l (signal i 0 (base i))

def incoming (D : Edges) (o : ℝ) (l : Bool) (i : Index) :=
    low D l i * sourcePDF (prev i 0) * row o (receiver o) l (signal i 0 (prev i 0))

private theorem band (D : Edges) (o : ℝ) (l : Bool) (i : Index) :
        (∑ r, ∫ z, transport D o l i r z ∂Shape.uniform) =
            share i * (outgoing D o l i - incoming D o l i) := by
    simp only [Fintype.sum_bool,FTC,flux,move,coord,pos,start,stop,if_true,
        Bool.false_eq_true,if_false,mix,mul_one,mul_zero,add_zero,add_sub_cancel,
        outgoing,incoming]
    ring

private theorem central (D : Edges) (o : ℝ) (l : Bool) :
        incoming D o l 0 = -outgoing D o (!l) 0 := by
    have h : prev 0 0 = -base 0 := by simp [prev,cut_zero]
    have s : sourcePDF (-base 0) = sourcePDF (base 0) := by
        rw [sourcePDF_exp,neg_sq,← sourcePDF_exp]
    rw [incoming,h,s,flip,outgoing]
    cases l <;> simp [low,row,orient]

def seam (o : ℝ) (l : Bool) (j : Fin 5) :=
    row o (receiver o) l (Envelope.Baseline.before j) -
    row o (receiver o) l (Envelope.Baseline.after j)

def edgeSum (D : Edges) (o : ℝ) (l : Bool) :=
    (∑ j : Fin 5, D l j.castSucc * sourcePDF (base j.castSucc) * seam o l j) +
        outgoing D o l 5

theorem transport_sum (D : Edges) (o : ℝ) :
        (∑ l, ∑ i, ∑ r, ∫ z, transport D o l i r z ∂Shape.uniform) =
            ∑ l, edgeSum D o l := by
    have edge (l : Bool) : edgeSum D o l =
            (∑ i, outgoing D o l i) - ∑ j : Fin 5, incoming D o l j.succ := by
        rw [edgeSum,Fin.sum_univ_castSucc (n := 5),add_sub_right_comm,← Finset.sum_sub_distrib]
        congr 1
        apply Finset.sum_congr rfl
        intro j _
        have eq : prev j.succ 0 = base j.castSucc := by
            fin_cases j <;> simp only [prev,neg_zero,cut_zero] <;> rfl
        rw [seam,mul_sub,outgoing,incoming,prev_succ,eq,
            Envelope.Baseline.before,Envelope.Baseline.after,eq]
    simp only [band]
    simp only [edge,Fintype.sum_bool,Fin.sum_univ_succ (n := 5),share,
        if_true,Fin.succ_ne_zero,if_false,one_mul,Finset.sum_sub_distrib,central,
        Bool.not_false,Bool.not_true]
    ring

/-- After the affine transport has been integrated, the only linear
terms left in each panel are the physical action and the translation
of the observation. -/
def sensitivity (o : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    Interior.rate o (receiver o) l (signal i 0 (coord i r z))

def translation (o : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    let u := orient l (signal i 0 (coord i r z))
    phi (o-u) - orient l (sensitivity o l i r z)

def residual (t : Edges) (o g : ℝ) (l : Bool) (i : Index) (r : Bool) (z v : ℝ) :=
    variation t o (o+mid t) g l i r z v - transport (relative t) o l i r z -
        refWeight i r z * (sensitivity o l i r z * physical t l (.face i r z) (v,0) +
            translation o l i r z * mid t)

def adjusted (α o : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) (A : Degree → ℝ) :=
    α * sensitivity o l i r z + dot A (basis i (coord i r z))

def width (i : Index) (r : Bool) :=
    stop i r (prev i 0) (base i) - start i r (prev i 0) (base i)

private theorem jacobian (t : Edges) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        wt t l i r z = (width i r + increment (relative t) l i r) *
            sourcePDF (coord i r z + move (relative t) l i r z) := by
    have h (x : ℝ) : move (relative t) l i r x = point t l i r x - coord i r x :=
        Panel.movement false t t l i r x
    simp only [increment,h,add_sub_cancel,wt,jac,width,point,coord,pos,mix,mul_one,mul_zero]
    ring

private theorem joint (x η d e : ℝ) :
        sourcePDF (x+d) * phi (η-e) =
        sourcePDF x * phi η * Real.exp (η*e - x*d/25 - (e^2/2+d^2/50)) := by
    rw [sourcePDF_exp,sourcePDF_exp x,phi_exp,phi_exp η]
    have h : Real.exp (-((x+d)^2/50)) * Real.exp (-((η-e)^2/2)) =
            Real.exp (-(x^2/50)) * Real.exp (-(η^2/2)) *
            Real.exp (η*e-x*d/25-(e^2/2+d^2/50)) := by
        rw [← Real.exp_add,← Real.exp_add,← Real.exp_add]
        congr 1
        ring
    linear_combination sourcePDF 0 * phi 0 * h

def second (W k j a b c : ℝ) :=
    let E := Real.exp (a-b)
    W * (k * (E-1-a) + c * (E-1)) + j * (k * (E-1) + c * E)

private theorem decompose (W k j a b c h : ℝ) :
        (W+j) * ((k+c) * Real.exp (a-b)) - W*(k-h) -
            (j*k + W*(k*a + (c+h))) = second W k j a b c := by
    unfold second
    ring

private theorem reflected_rate (o : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        let U := orient l (signal i 0 (coord i r z))
        orient l (sensitivity o l i r z) =
            (1+(U-receiver o)*(o-U))*phi (o-U) := by
    cases l <;> simp [sensitivity,Interior.rate,orient]

private theorem action (l : Bool) (v w x : ℝ) :
        x * (v-w) = orient l x * (orient l v-orient l w) := by
    cases l <;> simp [orient]
    ring

/-- The change in the logarithm of the joint density has a linear
part a and a nonpositive quadratic part -b. Only products of two or
more perturbations remain, including the factor involving g. -/
theorem residual_formula (t : Edges) (o g : ℝ) (l : Bool) (i : Index) (r : Bool)
        (z v : ℝ) :
        let x := coord i r z
        let U := orient l (signal i 0 x)
        let η := o-U
        let d := move (relative t) l i r z
        let e := orient l v-U-mid t
        let a := η*e - x*d/25
        let b := e^2/2+d^2/50
        let c := orient l v-U-(g-receiver o)
        residual t o g l i r z v =
            share i * sourcePDF x * phi η *
                second (width i r) (U-receiver o) (increment (relative t) l i r) a b c := by
    intro x U η d e a b c
    let j := increment (relative t) l i r
    let W := width i r
    let k := U-receiver o
    let H := share i * sourcePDF x * phi η
    have m : point t l i r z - x = d := (Panel.movement false t t l i r z).symm
    have ref : refWeight i r z = share i * (W * sourcePDF x) := rfl
    have one : variation t o (o+mid t) g l i r z v =
            H * ((W+j)*((k+c)*Real.exp (a-b)) - W*(k-(g-receiver o))) := by
        have y : o+mid t - orient l v = η-e := by unfold η e; ring
        have n : U-g = k-(g-receiver o) := by unfold k; ring
        have p : orient l v-g = k+c := by unfold k c; ring
        rw [variation,nominal,ref,jacobian,row,row,Panel.term,Panel.term,y,p]
        change share i * ((W+j) * sourcePDF (x+d) * ((k+c)*phi (η-e))) -
            share i * (W*sourcePDF x) * ((U-g)*phi η) = _
        rw [n]
        unfold H a b
        linear_combination share i * (W+j) * (k+c) * joint x η d e
    have lin : transport (relative t) o l i r z +
            refWeight i r z * (sensitivity o l i r z * physical t l (.face i r z) (v,0) +
                translation o l i r z * mid t) =
            H * (j*k + W*(k*a + (c+(g-receiver o)))) := by
        rw [transport,physical,ref,m]
        have h := reflected_rate o l i r z
        simp only [translation,sensitivity] at h ⊢
        rw [mul_sub _ (v-_),action l v,show orient l (Interior.rate o (receiver o) l
            (signal i 0 (coord i r z))) = _ from h]
        simp only [row,Panel.term,H,j,k,a,η,e,c,U,x,d]
        ring
    rw [residual,one,sub_sub,lin,← mul_sub,decompose]

def densityRate (y g : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    -(y-orient l (signal i 0 (coord i r z))) * nominal y g l i r z

private theorem density_cont {g : ℝ → ℝ} (h : Continuous g) (l : Bool) (i : Index) (r : Bool) :
        Continuous (fun p : ℝ × ℝ => nominal p.1 (g p.1) l i r p.2) ∧
        Continuous (fun p : ℝ × ℝ => densityRate p.1 (g p.1) l i r p.2) := by
    have w : Continuous (refWeight i r) := continuous_const.mul (continuous_jac i r _ _)
    have s := (smooth_signal i 0).continuous.comp (continuous_coord i r)
    have u : Continuous (fun z => orient l (signal i 0 (coord i r z))) := by
        cases l
        · exact s
        exact s.neg
    have η := (continuous_fst (Y := ℝ)).sub (u.comp continuous_snd)
    have c := (w.comp continuous_snd).mul (((u.comp continuous_snd).sub
        (h.comp continuous_fst)).mul (continuous_phi.comp η))
    exact ⟨c,η.neg.mul c⟩

private theorem density_deriv (y g : ℝ) (l : Bool) (i : Index) (r : Bool) :
        HasDerivAt (fun Y => ∫ z, nominal Y g l i r z ∂Shape.uniform)
            (∫ z, densityRate y g l i r z ∂Shape.uniform) y := by
    let f := fun Y z => nominal Y g l i r z
    let k := fun Y z => densityRate Y g l i r z
    obtain ⟨p,q⟩ := density_cont (continuous_const (y := g)) l i r
    have d (Y z : ℝ) : HasDerivAt (fun v => f v z) (k Y z) Y := by
        let a := orient l (signal i 0 (coord i r z))
        apply ((((phi_deriv (Y-a)).comp Y ((hasDerivAt_id' Y).sub_const a)).const_mul
            (a-g)).const_mul (refWeight i r z)).congr_deriv
        simp only [k,densityRate,nominal,row,Panel.term,a]
        ring
    simpa only [intervalIntegral.integral_of_le zero_le_one,Shape.uniform] using
        Lateral.fixed_limit (f := f) (f' := k) p q d zero_le_one y

def totalRate (y g : ℝ) :=
    ∑ l, ∑ i, ∑ r, ∫ z, densityRate y g l i r z ∂Shape.uniform

private theorem balance_deriv (y g : ℝ) :
        HasDerivAt (fun Y => (receiver Y-g)*fixedTotal false Y) (totalRate y g) y := by
    simp only [← balance,totalRate]
    exact HasDerivAt.fun_sum fun l _ => HasDerivAt.fun_sum fun i _ =>
        HasDerivAt.fun_sum fun r _ => density_deriv y g l i r

theorem receiver_deriv (y : ℝ) :
        HasDerivAt receiver (totalRate y (receiver y) / fixedTotal false y) y := by
    have p := CoreStart.total_pos y
    have d := (balance_deriv y 0).sub (balance_deriv y 1)
    have e (Y : ℝ) : (receiver Y-0)*fixedTotal false Y - (receiver Y-1)*fixedTotal false Y =
            fixedTotal false Y := by ring
    change HasDerivAt (fun Y => (receiver Y-0)*fixedTotal false Y -
        (receiver Y-1)*fixedTotal false Y) _ y at d
    rw [funext e] at d
    have h := (((balance_deriv y (receiver y)).div d p.ne').add_const (receiver y))
    simp only [Pi.div_apply,mul_div_cancel_right₀ _ (CoreStart.total_pos _).ne',sub_add_cancel] at h
    apply h.congr_deriv
    field_simp
    ring

theorem oriented_deriv (l : Bool) (y : ℝ) :
        HasDerivAt receiver
            (totalRate (orient l y) (receiver (orient l y)) / fixedTotal false (orient l y)) y := by
    cases l
    · exact receiver_deriv y
    have h := ((receiver_deriv (-y)).comp y (hasDerivAt_id' y).neg).neg
    change HasDerivAt (fun x => orient true (receiver (orient true x))) _ y at h
    simp only [reflect,mul_neg,mul_one,neg_neg] at h
    exact h

theorem translation_eq (o : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        refWeight i r z * translation o l i r z = densityRate o (receiver o) l i r z := by
    cases l <;> simp only [translation,sensitivity,Interior.rate,orient,if_true,
        Bool.false_eq_true,if_false,densityRate,nominal,row,Panel.term] <;> ring

theorem density_finite (o g : ℝ) (l : Bool) (i : Index) (r : Bool) :
        Integrable (densityRate o g l i r) Shape.uniform := by
    have h := (density_cont (continuous_const (y := g)) l i r).2
    exact integ (h.comp (continuous_const.prodMk continuous_id')).continuousOn

/-- Partial derivative of the nominal score with respect to the
untranslated action. -/
def direct (first : Bool) (y u : ℝ) :=
    let η := y-u
    let d := receiver y-u
    phi η * (if first then (η^2-1)*d^2 - 4*η*d + 2 else η*d^2-2*d) / 2

def current (first : Bool) (y u : ℝ) :=
    factor first y u * (1-deriv receiver y) - direct first y u

theorem current_deriv (first : Bool) (y u : ℝ) :
        HasDerivAt (fun Y => scoreAt first Y u) (current first y u) y := by
    have hr := (receiver_deriv y).differentiableAt.hasDerivAt
    have d := hr.sub_const u
    have e := (hasDerivAt_id' y).sub_const u
    have f := (phi_deriv (y-u)).comp y e
    cases first
    · apply ((f.mul (d.pow 2)).div_const 2).congr_deriv
      simp only [current,factor,direct,Bool.false_eq_true,if_false,Function.comp_apply,Pi.pow_apply]
      ring
    apply ((f.mul ((e.mul (d.pow 2)).sub (d.const_mul 2))).div_const 2).congr_deriv
    simp only [current,factor,direct,if_true,Function.comp_apply,Pi.pow_apply,
        Pi.sub_apply,Pi.mul_apply]
    ring

open Envelope.Baseline renaming before → leftSite, after → rightSite

def shiftTerm (a : Site) (y : ℝ) :=
    match a with
    | .face i r z => current true y (signal i 0 (coord i r z))
    | .seam j => current false y (leftSite j) - current false y (rightSite j)

def actionTerm (a : Site) (v : Pair) (y : ℝ) :=
    match a with
    | .face i r z =>
        let u := signal i 0 (coord i r z)
        direct true y u * (v.1-u)
    | .seam j => direct false y (leftSite j) * (v.1-leftSite j) -
        direct false y (rightSite j) * (v.2-rightSite j)

theorem observation_deriv (a : Site) (y : ℝ) :
        HasDerivAt (observation a) (shiftTerm a y) y := by
    have eq (f : Bool) (x : ℝ) : Envelope.Baseline.term f x = fun Y => scoreAt f Y x := by
        funext Y
        rw [Envelope.Baseline.term,Panel.half,mul_div_assoc',mul_left_comm,← phi_tilt,
            sub_zero]
        unfold scoreAt
        ring
    cases a with
    | face i r z =>
        simp only [observation,shiftTerm,eq]
        exact current_deriv true y (signal i 0 (coord i r z))
    | seam j =>
        simp only [observation,shiftTerm,eq]
        exact (current_deriv false y (leftSite j)).fun_sub (current_deriv false y (rightSite j))

theorem receiver_cont : Continuous receiver :=
    continuous_iff_continuousAt.mpr fun y => (receiver_deriv y).continuousAt

theorem totalRate_cont : Continuous (fun y => totalRate y (receiver y)) := by
    refine continuous_finset_sum _ fun l _ => continuous_finset_sum _ fun i _ =>
        continuous_finset_sum _ fun r _ => ?_
    let f (y z : ℝ) := densityRate y (receiver y) l i r z
    have k : Continuous (Function.uncurry f) := (density_cont receiver_cont l i r).2
    have h : Continuous (fun y => ∫ z in (0:ℝ)..1, f y z) :=
        intervalIntegral.continuous_parametric_intervalIntegral_of_continuous k continuous_const
    simpa only [Shape.uniform,intervalIntegral.integral_of_le zero_le_one,f] using h

theorem current_cont (first : Bool) (u : ℝ) :
        Continuous (fun y => current first y u) := by
    have h := receiver_cont
    have hd : Continuous (deriv receiver) := by
        rw [show deriv receiver = fun y => totalRate y (receiver y) / fixedTotal false y from
            funext fun y => (receiver_deriv y).deriv]
        exact totalRate_cont.div (CoreStart.total_cont false) fun y => (CoreStart.total_pos y).ne'
    cases first <;> simp only [current,direct,factor,Bool.false_eq_true,if_false,if_true] <;>
        fun_prop

theorem shift_cont (a : Site) : Continuous (shiftTerm a) := by
    cases a with
    | face i r z => exact current_cont true (signal i 0 (coord i r z))
    | seam j => exact (current_cont false (leftSite j)).sub (current_cont false (rightSite j))

theorem shift_integral (a : Site) :
        (∫ y in Ioc (-56:ℝ) 56, shiftTerm a y) = observation a 56 - observation a (-56) := by
    rw [← intervalIntegral.integral_of_le (by norm_num : (-56:ℝ) ≤ 56)]
    exact intervalIntegral.integral_eq_sub_of_hasDerivAt (fun y _ => observation_deriv a y)
        ((shift_cont a).intervalIntegrable _ _)

def nonlinear (first : Bool) (y x θ v g : ℝ) :=
    delta first y x θ v g - factor first y x * θ - direct first y x * (v-θ-x)

def errorTerm (t : Edges) (l : Bool) (a : Site) (v : Pair) (y g : ℝ) :=
    match a with
    | .face i r z =>
        nonlinear true y (signal i 0 (coord i r z)) (phaseAt t l) v.1 (orient l g)
    | .seam j =>
        nonlinear false y (leftSite j) (phaseAt t l) v.1 (orient l g) -
            nonlinear false y (rightSite j) (phaseAt t l) v.2 (orient l g)

theorem change_eq (t : Edges) (l : Bool) (a : Site) (v : Pair) (y g : ℝ) :
        change t l a v y g = errorTerm t l a v y g + actionTerm a v y +
            phaseAt t l * shiftTerm a y + output l y a * mid t * deriv receiver y := by
    cases a with
    | face i r z =>
        cases l <;> simp only [change_face,errorTerm,nonlinear,actionTerm,shiftTerm,current,
            phaseAt,output,orient,Bool.false_eq_true,if_false,if_true] <;> ring
    | seam j =>
        cases l <;> simp only [change_seam,errorTerm,nonlinear,actionTerm,shiftTerm,current,
            phaseAt,output,orient,Bool.false_eq_true,if_false,if_true] <;> ring

def advance (two : Bool) (t u : Edges) (l : Bool) (a : Site) (v w : Pair) (σ y : ℝ) :=
    σ * (diff two (actionTerm a v y) (actionTerm a w y) +
        phaseAt (shifts two t u) l * shiftTerm a y)

theorem translated (two : Bool) (t u : Edges) (l : Bool) (a : Site) (v w : Pair)
        (σ y g G : ℝ) :
        let o := orient l y
        σ * diff two (change t l a v y g) (change u l a w y G) =
            σ * diff two (errorTerm t l a v y g) (errorTerm u l a w y G) +
            advance two t u l a v w σ y +
            multiplier l a σ y * mid (shifts two t u) * totalRate o (receiver o) := by
    intro o
    rw [change_eq,change_eq,advance,phase_shifts,mid_shifts,multiplier,(oriented_deriv l y).deriv]
    cases two <;> simp only [diff,if_true,Bool.false_eq_true,if_false,o] <;> ring

def cost (two : Bool) (t u : Edges) (o g G α : ℝ) (l : Bool) (i : Index) (r : Bool)
        (z : ℝ) (A : Degree → ℝ) (v w : ℝ) :=
    α * diff two (residual t o g l i r z v) (residual u o G l i r z w) +
        refWeight i r z * (adjusted α o l i r z A *
            speeds two t u l (.face i r z) (v,0) (w,0))

theorem transport_diff (two : Bool) (t u : Edges) (o : ℝ) (l : Bool) (i : Index)
        (r : Bool) (z : ℝ) :
        transport (shifts two t u) o l i r z =
            diff two (transport (relative t) o l i r z) (transport (relative u) o l i r z) := by
    have h (T : Edges) (x : ℝ) : move (relative T) l i r x = point T l i r x - coord i r x :=
        Panel.movement false T T l i r x
    simp only [transport,increment,Panel.movement,h]
    cases two <;> simp only [diff,if_true,Bool.false_eq_true,if_false]
    ring

theorem split (two : Bool) (t u : Edges) (o g G α : ℝ) (l : Bool) (i : Index)
        (r : Bool) (z : ℝ) (A : Degree → ℝ) (v w : ℝ) :
        α * variation t o (o+mid t) g l i r z v +
            other two α * variation u o (o+mid u) G l i r z w +
            weighted i r z A (speeds two t u l (.face i r z) (v,0) (w,0)) =
        cost two t u o g G α l i r z A v w +
            (α * transport (shifts two t u) o l i r z +
                α * mid (shifts two t u) * densityRate o (receiver o) l i r z) := by
    have e (x : ℝ) : weighted i r z A x =
            refWeight i r z * (dot A (basis i (coord i r z)) * x) := by
        simp only [weighted,dot,localMoment,Finset.sum_mul,Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro k _
        ring
    rw [e,cost,adjusted,residual,residual,mid_shifts,transport_diff,speeds,
        ← translation_eq]
    cases two <;> simp only [diff,other,if_true,Bool.false_eq_true,if_false] <;> ring

def Remainder (K : Model) (b : Request) (t u : Edges) (o g G α : ℝ)
        (C : Moments) (B : Charges) : Prop :=
    ∀ l i r, Upper Shape.uniform (fun z value => ∃ v w : ℝ,
        allowed K b t u l (.face i r z) (v,0) (w,0) ∧
        value = cost b.two t u o g G α l i r z (C l i r) v w) (B l i r)

def boundary (D : Edges) (o α : ℝ) (l : Bool) (i : Index) (r : Bool) :=
    α * (∫ z, transport D o l i r z ∂Shape.uniform) +
        α * mid D * (∫ z, densityRate o (receiver o) l i r z ∂Shape.uniform)

theorem Remainder.local_bound {K : Model} {b : Request} {t u : Edges} {o g G α : ℝ}
        {C : Moments} {B : Charges} (h : Remainder K b t u o g G α C B) :
        Local K b t u o (o+mid t) (o+mid u) g G α (other b.two α) C
            (B + boundary (shifts b.two t u) o α) := by
    intro l i r
    obtain ⟨f,hf,hp,hq⟩ := h l i r
    have e := (transport_finite (shifts b.two t u) o l i r).const_mul α
    have d := (density_finite o (receiver o) l i r).const_mul (α * mid (shifts b.two t u))
    refine ⟨_,hf.add (e.add d),?_,?_⟩
    · filter_upwards [hp] with z hz
      rintro _ ⟨v,w,hv,rfl⟩
      rw [split]
      exact add_le_add (hz _ ⟨v,w,hv,rfl⟩) le_rfl
    rw [integral_add' hf (e.add d),integral_add' e d,integral_const_mul,integral_const_mul]
    exact add_le_add hq le_rfl

theorem boundary_sum (B : Charges) (q : Bool → ℝ) (D : Edges) (o α : ℝ) :
        total (B + boundary D o α) q = total B q + α * (∑ l, edgeSum D o l) +
            α * mid D * totalRate o (receiver o) := by
    simp only [total,Pi.add_apply,boundary,Finset.sum_add_distrib,← Finset.mul_sum,
        transport_sum,totalRate]
    ring


def Test (b : Request) (t u : Edges) (l : Bool) (a : Site) (v w : Pair)
        (σ y : ℝ) (C : Moments) (p : ℝ) : Prop :=
    ∀ g G, Receivers s.model b t u (obs t l y) (obs u l y) g G →
        let o := orient l y
        let α := multiplier l a σ y
        ∃ B q, Remainder s.model b t u o g G α C B ∧
            Exterior b t u (obs t l y) (obs u l y) g G α (other b.two α) q ∧
            total B q + α * (∑ L, edgeSum (shifts b.two t u) o L) -
                σ * diff b.two (errorTerm t l a v y g) (errorTerm u l a w y G) ≤ p

/-- Outside the central observation range, a direct bound on the
score may be tighter than testing against the nominal density. -/
def Target (b : Request) (t u : Edges) (l : Bool) (a : Site) (v w : Pair)
        (σ y : ℝ) (C : Moments) (p : ℝ) : Prop :=
    Envelope.Baseline.centered b t u l a v w σ y C (p - advance b.two t u l a v w σ y)

theorem Test.target {b : Request} {t u : Edges} {l : Bool} {a : Site}
        {v w : Pair} {σ y p : ℝ} {C : Moments} (h : Test b t u l a v w σ y C p) :
        Target b t u l a v w σ y C p := by
    apply centered_of_local
    intro g G hg
    obtain ⟨B,q,hB,hq,hp⟩ := h g G hg
    refine ⟨_,q,hB.local_bound,hq,?_⟩
    rw [boundary_sum,translated]
    linarith only [hp]

def partialScore (first : Bool) (u : ℝ) :=
    if first then ReferenceEnergy.Diagonal.curvature u - 0.04 else fixedGrad u

private def kernel (first : Bool) (u z : ℝ) :=
    let d := err receiver u z
    if first then (z^2-1)*d^2 - 4*z*d + 2 else z*d^2 - 2*d

open CoreStart (receiver_moderate)

private theorem kernel_int (first : Bool) (u : ℝ) : Integrable (kernel first u) noise := by
    have d := receiver_moderate.err u
    cases first
    · exact ((moderate_id.mul d.sq).sub ((moderate_const 2).mul d)).integrable 0 1
    exact ((((moderate_id.sq.sub (moderate_const 1)).mul d.sq).sub
        (((moderate_const 4).mul moderate_id).mul d)).add (moderate_const 2)).integrable 0 1

private theorem kernel_value (first : Bool) (u : ℝ) :
        (∫ z, kernel first u z ∂noise) / 2 = partialScore first u := by
    cases first
    · rw [partialScore,if_neg (by decide),CoreStart.gradient_formula]
      exact congrArg (· / 2) (velocity_integral receiver_moderate u).symm
    have d := receiver_moderate.err u
    let f := fun z => (z^2-1)*(err receiver u z)^2 - 4*z*err receiver u z
    have hi : Integrable f noise := (((moderate_id.sq.sub (moderate_const 1)).mul d.sq).sub
        (((moderate_const 4).mul moderate_id).mul d)).integrable 0 1
    change (∫ z, f z + 2 ∂noise) / 2 = _
    rw [integral_add hi (integrable_const _),integral_const,measureReal_univ_eq_one,
        one_smul,partialScore,if_pos rfl,ReferenceEnergy.Diagonal.curvature]
    unfold f
    ring

theorem direct_integral (first : Bool) (u : ℝ) :
        Integrable (fun y => direct first y u) volume ∧
        (∫ y, direct first y u) = partialScore first u := by
    let f := fun z => phi z * kernel first u z / 2
    have h : (fun y => direct first y u) = fun y => f (y-u) := by
        funext y
        simp only [direct,f,kernel,err,add_sub_cancel]
    rw [h,integral_sub_right_eq_self]
    have hi : Integrable f volume :=
        (Lateral.Budget.normal_int (kernel_int first u)).div_const 2
    refine ⟨hi.comp_sub_right u,?_⟩
    unfold f
    rw [integral_div,← Lateral.Budget.normal,kernel_value]

private theorem poly {z d Y : ℝ} (first : Bool) (hY : 56 ≤ Y) (hz : |z| ≤ 2*Y)
        (hd : |d| ≤ 75) :
        |(if first then (z^2-1)*d^2-4*z*d+2 else z*d^2-2*d)| ≤ 800 * Y^3 := by
    have a : |d^2| ≤ 75^2 := by
        rw [abs_of_nonneg (sq_nonneg _),← sq_abs]
        exact pow_le_pow_left₀ (abs_nonneg _) hd _
    have b : |z^2-1| ≤ (2*Y)^2+1 := by
        refine (abs_sub _ _).trans (add_le_add ?_ (by norm_num))
        rw [abs_of_nonneg (sq_nonneg _),← sq_abs]
        exact pow_le_pow_left₀ (abs_nonneg _) hz _
    have h1 : 56*Y ≤ Y^2 := by nlinarith
    have h2 : 56*Y^2 ≤ Y^3 := by nlinarith [mul_le_mul_of_nonneg_right hY (sq_nonneg Y)]
    have m {x y p q : ℝ} (hx : |x| ≤ p) (hy : |y| ≤ q) : |x*y| ≤ p*q := by
        rw [abs_mul]
        exact mul_le_mul hx hy (abs_nonneg _) ((abs_nonneg _).trans hx)
    cases first
    · rw [if_neg (by decide)]
      have t := m (by norm_num : |(2:ℝ)| ≤ 2) hd
      exact (abs_sub _ _).trans ((add_le_add (m hz a) t).trans (by linarith))
    rw [if_pos rfl]
    have t := m (m (by norm_num : |(4:ℝ)| ≤ 4) hz) hd
    refine (abs_add_le _ _).trans (add_le_add ((abs_sub _ _).trans (add_le_add (m b a) t))
        (by norm_num : |(2:ℝ)| ≤ 2) |>.trans ?_)
    linarith

private theorem direct_tail (first : Bool) {u y : ℝ} (hu : |u| ≤ 37) (hy : 56 < |y|) :
        |direct first y u| ≤ 10 * tail 56 1e-60 y := by
    have z : |y-u| ≤ 2*|y| := by linarith only [abs_sub y u,hu,hy]
    have d : |receiver y-u| ≤ 75 := by
        linarith only [abs_sub (receiver y) u,hu,CoreStartBase.Observation.receiver_bound y]
    have h := (le_div_iff₀ (phi_pos y)).mp (tail_scale hy (by linarith : |u| ≤ 38))
    rw [mul_assoc,mul_comm (tilt _ _),← phi_tilt] at h
    simp only [direct,abs_div,abs_mul,abs_of_pos (phi_pos _),
        abs_of_pos (by norm_num : (0:ℝ) < 2)]
    linarith only [h,mul_le_mul_of_nonneg_left (poly first hy.le z d) (phi_pos (y-u)).le]

private theorem direct_budget (first : Bool) {u : ℝ} (hu : |u| ≤ 37) :
        |(∫ y in Ioc (-56:ℝ) 56, direct first y u) - partialScore first u| ≤ 2e-59 := by
    obtain ⟨hi,he⟩ := direct_integral first u
    have hj := hi.indicator (s := Ioc (-56 : ℝ) 56) measurableSet_Ioc
    have ht : Integrable (tail 56 1e-60) volume := by
        by_contra h
        have k := tail_cost (by norm_num : (0:ℝ) ≤ 56) 1e-60
        rw [integral_undef h] at k
        norm_num at k
    have h0 : ∀ᵐ y : ℝ ∂volume, y ≠ -56 := by simp [ae_iff]
    rw [← he,← integral_indicator measurableSet_Ioc,← integral_sub' hj hi]
    apply (abs_integral_le_integral_abs).trans
    have e : (∫ y, 10 * tail 56 1e-60 y) = 2e-59 := by
        rw [integral_const_mul,tail_cost (by norm_num)]
        norm_num
    rw [← e]
    apply integral_mono_ae (hj.sub hi).abs (ht.const_mul _)
    filter_upwards [h0] with y hy
    rw [Pi.sub_apply]
    by_cases hs : y ∈ Ioc (-56:ℝ) 56
    · rw [indicator_of_mem hs,sub_self,abs_zero,tail,indicator_of_notMem
        (show |y| ∉ Ioi (56:ℝ) from (abs_le.mpr ⟨hs.1.le,hs.2⟩).not_gt),mul_zero]
    rw [indicator_of_notMem hs,zero_sub,abs_neg]
    exact direct_tail first hu (by
        by_contra! h
        exact hs ⟨lt_of_le_of_ne (abs_le.mp h).1 (Ne.symm hy),(abs_le.mp h).2⟩)

private theorem end_value (first : Bool) {u y : ℝ} (hu : |u| ≤ 37) (hy : |y| = 56) :
        |Envelope.Baseline.term first u y| ≤ 1e-60 := by
    have p : phi (y-u) ≤ 1e-70 := by
        apply (phi_mono (by rw [abs_of_pos (by norm_num : (0:ℝ) < 18)]
                            linarith only [abs_sub_abs_le_abs_sub y u,hy,hu] :
            |18| ≤ |y-u|)).trans
        rw [phi_exp (18:ℝ)]
        apply (mul_le_of_le_one_left (Real.exp_pos _).le
            (by linarith only [phi_zero_lt] : phi 0 ≤ 1)).trans
        norm_num
        exp_bound
    have hd : |receiver y-u| ≤ 75 := by
        linarith only [abs_sub (receiver y) u,hu,CoreStartBase.Observation.receiver_bound y]
    have hz : |y-u| ≤ 112 := by linarith only [abs_sub y u,hu,hy]
    have h : |Cal.test first (y-u) (receiver y-u)| ≤ 1e6 := by
        have d := pow_le_pow_left₀ (abs_nonneg _) hd 2
        rw [sq_abs] at d
        cases first
        · simp only [Cal.test,Bool.false_eq_true,if_false,abs_of_nonneg (sq_nonneg (receiver y-u))]
          linarith
        simp only [Cal.test,if_true]
        refine (abs_sub _ _).trans ?_
        rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg (receiver y-u)),
            abs_of_pos (by norm_num : (0:ℝ) < 2)]
        linarith only [mul_le_mul hz d (sq_nonneg (receiver y-u)) (by norm_num),hd]
    rw [Envelope.Baseline.term,Panel.half,mul_div_assoc',mul_left_comm,← phi_tilt,
        sub_zero,abs_div,abs_mul,abs_of_pos (phi_pos _),abs_of_pos (by norm_num : (0:ℝ) < 2)]
    linarith only [mul_le_mul h p (phi_pos _).le (by norm_num)]

open Envelope.Baseline (nominalDrift remainder)

private theorem sites (j : Fin 5) : |leftSite j| ≤ 37 ∧ |rightSite j| ≤ 37 := by
    have h (i : Index) : prev i 0 ≤ base i := by linarith only [nominal_width i]
    exact ⟨signal_bound _ ⟨h _,le_rfl⟩,signal_bound _ ⟨le_rfl,h _⟩⟩

theorem shift_bound {a : Site} (ha : a.Valid) :
        |∫ y in Ioc (-56:ℝ) 56, shiftTerm a y| ≤ 4e-60 := by
    have h (y : ℝ) (hy : |y| = 56) : |observation a y| ≤ 2e-60 := by
        cases a with
        | face i r z =>
            exact (end_value true (signal_bound i (coord_mem i r ha)) hy).trans (by norm_num)
        | seam j =>
            exact (abs_sub _ _).trans ((add_le_add (end_value false (sites j).1 hy)
                (end_value false (sites j).2 hy)).trans (by norm_num))
    rw [shift_integral]
    exact (abs_sub _ _).trans ((add_le_add (h 56 (by norm_num)) (h (-56) (by norm_num))).trans
        (by norm_num))

def wedge (t : Edges) (l : Bool) (a : Site) (v : Pair) :=
    match a with
    | .face .. => 0
    | .seam j =>
        let α := v.1-leftSite j
        let β := v.2-rightSite j
        let h := t l j.castSucc - base j.castSucc
        (h*(α-β) + (β^2-α^2)/2)/25

def paid (t : Edges) (l : Bool) (a : Site) (v : Pair) :=
    Envelope.Baseline.nominalDrift t l v a - wedge t l a v

theorem action_integral {a : Site} (ha : a.Valid) (two : Bool) (t u : Edges) (l : Bool)
        (v w : Pair) :
        Integrable (fun y => diff two (actionTerm a v y) (actionTerm a w y)) volume ∧
            |(∫ y in Ioc (-56:ℝ) 56, diff two (actionTerm a v y) (actionTerm a w y)) -
                diff two (paid t l a v) (paid u l a w)| ≤ 1e-40 * remainder two v w a := by
    have estimate (f : Bool) (x c : ℝ) (hx : |x| ≤ 37) :
            Integrable (fun y => direct f y x * c) volume ∧
            |(∫ y in Ioc (-56:ℝ) 56, direct f y x * c) -
                partialScore f x * c| ≤ 2e-59 * |c| := by
        refine ⟨(direct_integral f x).1.mul_const _,?_⟩
        rw [integral_mul_const,← sub_mul,abs_mul]
        exact mul_le_mul_of_nonneg_right (direct_budget f hx) (abs_nonneg _)
    cases a with
    | face i r z =>
        let x := signal i 0 (coord i r z)
        let c := diff two (v.1-x) (w.1-x)
        have e (y : ℝ) : diff two (actionTerm (.face i r z) v y) (actionTerm (.face i r z) w y) =
                direct true y x * c := by
            cases two <;> simp [actionTerm,x,c,diff,mul_sub]
        have p : diff two (paid t l (.face i r z) v) (paid u l (.face i r z) w) =
                partialScore true x * c := by
            cases two <;> simp [paid,nominalDrift,partialScore,wedge,x,c,diff,mul_sub]
        obtain ⟨hi,h⟩ := estimate true x c (signal_bound _ (coord_mem _ _ ha))
        simp only [e,p]
        refine ⟨hi,h.trans ?_⟩
        change _ ≤ 1e-40 * (3e-12 * |c|)
        linarith only [abs_nonneg c]
    | seam j =>
        let x := leftSite j
        let X := rightSite j
        let c := diff two (v.1-x) (w.1-x)
        let C := diff two (v.2-X) (w.2-X)
        have e (y : ℝ) : diff two (actionTerm (.seam j) v y) (actionTerm (.seam j) w y) =
                direct false y x * c - direct false y X * C := by
            cases two <;> simp [actionTerm,x,X,c,C,diff]
            ring
        have p : diff two (paid t l (.seam j) v) (paid u l (.seam j) w) =
                partialScore false x * c - partialScore false X * C := by
            cases two <;> simp [paid,nominalDrift,partialScore,wedge,x,X,c,C,diff]
            ring
        obtain ⟨hi,h⟩ := estimate false x c (sites j).1
        obtain ⟨hi',h'⟩ := estimate false X C (sites j).2
        simp only [e,p]
        refine ⟨hi.sub hi',?_⟩
        rw [integral_sub hi.restrict hi'.restrict,sub_sub_sub_comm]
        apply (abs_sub _ _).trans ((add_le_add h h').trans ?_)
        change _ ≤ 1e-40 * (1e-14 * (|c| + |C|))
        linarith only [abs_nonneg c,abs_nonneg C]

def advanceFloor (two : Bool) (t u : Edges) (l : Bool) (a : Site) (v w : Pair) (σ : ℝ) :=
    σ * diff two (paid t l a v) (paid u l a w) -
        (1e-40 * remainder two v w a + 4e-60 * |phaseAt (shifts two t u) l|)

theorem advance_integral {a : Site} (ha : a.Valid) {σ : ℝ} (hσ : σ = 1 ∨ σ = -1)
        (two : Bool) (t u : Edges) (l : Bool) (v w : Pair) :
        IntegrableOn (advance two t u l a v w σ) (Ioc (-56:ℝ) 56) ∧
            advanceFloor two t u l a v w σ ≤
                ∫ y in Ioc (-56:ℝ) 56, advance two t u l a v w σ y := by
    obtain ⟨hi,h⟩ := action_integral ha two t u l v w
    have hj : IntegrableOn (shiftTerm a) (Ioc (-56:ℝ) 56) volume :=
        (shift_cont a).integrableOn_Icc.mono_set Ioc_subset_Icc_self
    let θ := phaseAt (shifts two t u) l
    have hk := hj.const_mul θ
    have d := mul_le_mul_of_nonneg_left (shift_bound ha) (abs_nonneg θ)
    rw [← abs_mul] at d
    refine ⟨(hi.restrict.add hk).const_mul _,?_⟩
    unfold advanceFloor advance
    rw [integral_const_mul,integral_add hi.restrict hk,integral_const_mul]
    unfold θ at d
    rcases hσ with rfl|rfl <;> linarith only [abs_le.mp d,abs_le.mp h]

theorem restore {a : Site} (ha : a.Valid) {σ : ℝ} (hσ : σ = 1 ∨ σ = -1)
        {b : Request} {t u : Edges} {l : Bool} {v w : Pair} {A E : Moments} {p : ℝ}
        (h : Quadrature.Block (Target b t u l a v w σ) (-56) 56 A E p) :
        Quadrature.Block (Envelope.Baseline.centered b t u l a v w σ) (-56) 56 A E
            (p - advanceFloor b.two t u l a v w σ) := by
    obtain ⟨C,f,hC,hf,hp,hz,hE,hm⟩ := h
    obtain ⟨hi,hk⟩ := advance_integral ha hσ b.two t u l v w
    have he := (integrable_indicator_iff measurableSet_Ioc).mpr hi
    refine ⟨C,_,hC,hf.sub he,?_,?_,hE,?_⟩
    · filter_upwards [hp] with y hy
      intro hx
      rw [Pi.sub_apply,indicator_of_mem hx]
      exact hy hx
    · intro y hy
      simp only [Pi.sub_apply,indicator_of_notMem hy,sub_zero]
      exact hz y hy
    rw [integral_sub' hf he,integral_indicator measurableSet_Ioc]
    exact sub_le_sub hm hk

open Envelope (amount)
open Envelope.Baseline (single nominalCost)

/-- The only local action polynomial still charged to a price is the
quadratic seam term. The error in replacing an integrated coefficient
by its active Gram row is charged once, after the observation integral. -/
def Estimate (b : Request) (P : Prices) (cost : ℝ) : Prop :=
    ∀ a : Site, a.Valid → ∃ d : ℝ, ∀ t u, Endpoints s.model b t u →
        ∀ l v w, sitePair s.model b t u l a v w → ∀ σ : ℝ, (σ = 1 ∨ σ = -1) →
        ∃ (A E : Moments) (p : ℝ),
            Quadrature.Block (Target b t u l a v w σ) (-56) 56 A E p ∧
            (∀ L i r (k : Fin 28), A L i r (Fin.natAdd 8 k) = 0) ∧
            (∀ L i r (k : Fin 28), E L i r (Fin.natAdd 8 k) = 0) ∧
            σ * (diff b.two (wedge t l a v) (wedge u l a w) -
                s.model.response (shifts b.two t u) 0 l a) +
                (1+1e-40) * remainder b.two v w a + 4e-60 * |phaseAt (shifts b.two t u) l| +
                p + 2*cost + single b.two 2e-60 +
                (∑ L, ∑ i, ∑ r, amount b (shifts b.two t u) A E σ l a L i r) ≤
                min (P.ordinary a.row - single b.two 1e-14)
                    (P.phase a.row + σ * evenPart b.two 0 d (phaseAt t l) (phaseAt u l))

theorem Estimate.compact {b : Request} {P : Prices} {cost : ℝ}
        (h : Estimate b P cost) : CompactBounds s.model b P 56 cost := by
    apply Envelope.Baseline.Estimate.compact
    intro a ha
    obtain ⟨d,h⟩ := h a ha
    refine ⟨d,?_⟩
    intro t u ht l v w hv σ hσ
    obtain ⟨A,E,p,hp,hA,hE,hq⟩ := h t u ht l v w hv σ hσ
    refine ⟨A,E,_,restore ha hσ hp,hA,hE,?_⟩
    apply le_trans (le_of_eq ?_) hq
    unfold advanceFloor paid nominalCost diff
    split <;> ring

end Bayes

namespace Gram

/-- Eight Taylor coefficients per band and one column per seam.
Both orientations are expressed in the same observation coordinate. -/
abbrev Slot := Bool × ((Index × Fin 8) ⊕ Fin 5)

def face (l : Bool) (i : Index) (n : Fin 8) : Slot := (l,.inl (i,n))
def cut (l : Bool) (j : Fin 5) : Slot := (l,.inr j)

def feature : Slot → Feature
    | (l,.inl (i,n)) => (l,.inl (i,Fin.castAdd 28 n))
    | (l,.inr j) => (l,.inr j)

abbrev Family := Slot → ℝ → ℝ
abbrev Window := Ioc (-56:ℝ) 56

def kernel (F : Family) (a b : Slot) (o : ℝ) :=
    F a o * F b o / fixedTotal false o

def matrix (F : Family) (a b : Slot) :=
    ∫ o in Window, kernel F a b o

def row (f : Slot → ℝ) (l : Bool) : Site → ℝ
    | .face i r z => ∑ n, basis i (coord i r z) (Fin.castAdd 28 n) * f (face l i n)
    | .seam j => f (cut l j)

def entry (F : Family) (l : Bool) (a : Site) (j : Slot) (y : ℝ) :=
    row (fun k => kernel F k j (orient l y)) l a

def ideal (F : Family) (l : Bool) (a : Site) (j : Slot) :=
    row (fun k => matrix F k j) l a

def radius (E : Slot → Slot → ℝ) (l : Bool) (a : Site) (j : Slot) :=
    match a with
    | .face i _ _ => ∑ n : Fin 8, amplitude i ^ n.val * E (face l i n) j
    | .seam m => E (cut l m) j

structure Verified (F : Family) (E : Slot → Slot → ℝ) : Prop where
    cont : ∀ i, Continuous (F i)
    error : ∀ i j, |matrix F i j - s.model.gram (feature i) (feature j)| ≤ E i j

variable {F : Family} {E : Slot → Slot → ℝ}

theorem Verified.continuous (h : Verified F E) (a b : Slot) (l : Bool) :
        Continuous (fun y => kernel F a b (orient l y)) := by
    have e := ((h.cont a).mul (h.cont b)).div (CoreStart.total_cont false)
        (fun y => (CoreStart.total_pos y).ne')
    cases l
    · exact e
    exact e.comp continuous_id.neg

theorem orient_integral (f : ℝ → ℝ) (l : Bool) :
        (∫ y in Window, f (orient l y)) = ∫ y in Window, f y := by
    cases l
    · rfl
    simp only [orient,if_true,Window,
        ← intervalIntegral.integral_of_le (by norm_num : (-56:ℝ) ≤ 56),
        intervalIntegral.integral_comp_neg,neg_neg]

theorem Verified.integral (h : Verified F E) (l : Bool) (a : Site) (j : Slot) :
        IntegrableOn (entry F l a j) Window ∧
        (∫ y in Window, entry F l a j y) = ideal F l a j := by
    have m (k : Slot) : IntegrableOn (fun y => kernel F k j (orient l y)) Window :=
        (h.continuous k j l).integrableOn_Icc.mono_set Ioc_subset_Icc_self
    cases a with
    | seam i => exact ⟨m (cut l i),orient_integral (kernel F (cut l i) j) l⟩
    | face i r z =>
        let f := fun n : Fin 8 => basis i (coord i r z) (Fin.castAdd 28 n)
        have hi (n : Fin 8) (_ : n ∈ Finset.univ) := (m (face l i n)).const_mul (f n)
        refine ⟨integrable_finset_sum _ hi,?_⟩
        simp only [entry,row]
        rw [integral_finset_sum _ hi]
        simp only [f,ideal,row,integral_const_mul,orient_integral,matrix]

theorem Verified.close (h : Verified F E) (l : Bool) {a : Site} (ha : a.Valid) (j : Slot) :
        |ideal F l a j - coefficient s.model l a (feature j)| ≤ radius E l a j := by
    cases a with
    | seam m => exact h.error (cut l m) j
    | face i r z =>
        rw [ideal,row,Active.face,← Finset.sum_sub_distrib]
        apply (Finset.abs_sum_le_sum_abs _ _).trans
        apply Finset.sum_le_sum
        intro n _
        rw [← mul_sub,abs_mul]
        have e := h.error (face l i n) j
        refine mul_le_mul ?_ e (abs_nonneg _) ?_
        · rw [basis,abs_pow]
          exact pow_le_pow_left₀ (abs_nonneg _) (range_signal i (coord_mem i r ha)) _
        exact pow_nonneg ((abs_nonneg _).trans (range_signal i (coord_mem i r ha))) _

def extend (f : Fin 8 → ℝ) (k : Degree) : ℝ :=
    Fin.addCases (motive := fun _ : Fin (8+28) => ℝ) f (fun _ : Fin 28 => 0) k

def field (F : Family) (l : Bool) (a : Site) (σ y : ℝ) : Moments :=
    fun L i _ => extend fun n => -σ * entry F l a (face L i n) y

def center (l : Bool) (a : Site) (σ : ℝ) : Moments :=
    fun L i r k => -σ * linear s.model l a L i r k

def spread (E : Slot → Slot → ℝ) (l : Bool) (a : Site) : Moments :=
    fun L i _ => extend fun n => radius E l a (face L i n)

theorem inactive (E : Slot → Slot → ℝ) (l : Bool) (a : Site) (σ : ℝ) (L : Bool)
        (i : Index) (r : Bool) (k : Fin 28) :
        center l a σ L i r (Fin.natAdd 8 k) = 0 ∧ spread E l a L i r (Fin.natAdd 8 k) = 0 := by
    simp [center,spread,extend,Active.inactive]

theorem Verified.field_integral (h : Verified F E) (l : Bool) {a : Site} (ha : a.Valid)
        {σ : ℝ} (hσ : σ = 1 ∨ σ = -1) (L : Bool) (i : Index) (r : Bool) (k : Degree) :
        IntegrableOn (fun y => field F l a σ y L i r k) Window ∧
        |(∫ y in Window, field F l a σ y L i r k) - center l a σ L i r k| ≤
            spread E l a L i r k := by
    refine Fin.addCases (m := 8) (n := 28) ?_ ?_ k
    · intro n
      obtain ⟨hi,hi'⟩ := h.integral l a (face L i n)
      simp only [field,spread,extend,Fin.addCases_left,integral_const_mul,hi']
      refine ⟨hi.const_mul _,?_⟩
      rw [center,← mul_sub,abs_mul,abs_neg,show |σ| = 1 by rcases hσ with rfl|rfl <;> norm_num,
          one_mul]
      exact h.close l ha (face L i n)
    intro n
    obtain ⟨hc,hs⟩ := inactive E l a σ L i r n
    simp [field,extend,hc,hs]

def column (D : Edges) (L : Bool) (j : Fin 5) :=
    sourcePDF (base j.castSucc) * D L j.castSucc

def boundary (F : Family) (l : Bool) (a : Site) (D : Edges) (y : ℝ) :=
    ∑ L, ∑ j, entry F l a (cut L j) y * column D L j

def toll (E : Slot → Slot → ℝ) (l : Bool) (a : Site) (D : Edges) :=
    ∑ L, ∑ j, radius E l a (cut L j) * |column D L j|

private theorem response (D : Edges) (l : Bool) (a : Site) :
        s.model.response D 0 l a =
            ∑ L, ∑ j, coefficient s.model l a (L,.inr j) * column D L j := by
    simp only [response_dot,Fintype.sum_prod_type,Fintype.sum_sum_type,columns,Pi.zero_apply,
        add_zero,mul_zero,Finset.sum_const_zero,zero_add,column]

theorem Verified.boundary_integral (h : Verified F E) (l : Bool) {a : Site} (ha : a.Valid)
        (D : Edges) :
        IntegrableOn (boundary F l a D) Window ∧
        |(∫ y in Window, boundary F l a D y) - s.model.response D 0 l a| ≤ toll E l a D := by
    have p (L : Bool) (j : Fin 5) (_ : j ∈ Finset.univ) :=
        (h.integral l a (cut L j)).1.mul_const (column D L j)
    have q (L : Bool) (_ : L ∈ Finset.univ) := integrable_finset_sum _ (p L)
    refine ⟨integrable_finset_sum _ q,?_⟩
    simp only [boundary,integral_finset_sum _ q,integral_finset_sum _ (p _),
        integral_mul_const,response,← Finset.sum_sub_distrib]
    apply (Finset.abs_sum_le_sum_abs _ _).trans
    apply Finset.sum_le_sum
    intro L _
    apply (Finset.abs_sum_le_sum_abs _ _).trans
    apply Finset.sum_le_sum
    intro j _
    rw [← sub_mul,abs_mul,(h.integral l a (cut L j)).2]
    exact mul_le_mul_of_nonneg_right (h.close l ha (cut L j)) (abs_nonneg _)

open Envelope (amount speedCap)
open Envelope.Probability (upper)
open Envelope.Baseline (single remainder)
open Bayes (wedge)

def weight (E : Slot → Slot → ℝ) (l : Bool) (a : Site) (L : Bool) (i : Index) :=
    ∑ n : Fin 8, radius E l a (face L i n) * amplitude i ^ n.val

def price (E : Slot → Slot → ℝ) (b : Request) (D : Edges) (l : Bool) (a : Site) :=
    ∑ L, ∑ i, ∑ r, upper i r * (weight E l a L i * max (speedCap b D L i r) 0)

theorem amount_eq (E : Slot → Slot → ℝ) (b : Request) (D : Edges) (l : Bool) (a : Site)
        (σ : ℝ) :
        (∑ L, ∑ i, ∑ r, amount b D (center l a σ) (spread E l a) σ l a L i r) =
            price E b D l a := by
    simp only [amount,Envelope.allowance,center,spread,extend,Fin.addCases_left,sub_self,
        abs_zero,zero_add,price,weight]

def Point (F : Family) (b : Request) (t u : Edges) (l : Bool) (a : Site) (v w : Pair)
        (σ y p : ℝ) : Prop :=
    Bayes.Target b t u l a v w σ y (field F l a σ y)
        (p + σ * boundary F l a (shifts b.two t u) y)

theorem Verified.block (h : Verified F E) {a : Site} (ha : a.Valid)
        {σ : ℝ} (hσ : σ = 1 ∨ σ = -1) {b : Request} {t u : Edges} {l : Bool} {v w : Pair}
        {f : ℝ → ℝ} (hi : IntegrableOn f Window)
        (hp : ∀ y ∈ Icc (-56:ℝ) 56, Point F b t u l a v w σ y (f y)) :
        let D := shifts b.two t u
        Quadrature.Block (Bayes.Target b t u l a v w σ) (-56) 56 (center l a σ)
            (spread E l a) ((∫ y in Window, f y) + σ * s.model.response D 0 l a +
                toll E l a D) := by
    intro D
    obtain ⟨hj,hk⟩ := h.boundary_integral l ha D
    have k := h.field_integral l ha hσ
    refine Quadrature.Block.of_integral (C := field F l a σ)
        (fun L i r n => (k L i r n).1) (hi.add (hj.const_mul σ)) hp
        (fun L i r n => (k L i r n).2) ?_
    rw [integral_add' hi (hj.const_mul σ),integral_const_mul]
    rcases hσ with rfl|rfl <;> linarith only [abs_le.mp hk]

/-- A single verified matrix supplies all four linear blocks for all
requests. The scalar majorant can change with the observation. -/
def Estimate (F : Family) (E : Slot → Slot → ℝ) (b : Request) (P : Prices) (cost : ℝ) : Prop :=
    ∀ a : Site, a.Valid → ∃ d : ℝ, ∀ t u, Endpoints s.model b t u →
        ∀ l v w, sitePair s.model b t u l a v w → ∀ σ : ℝ, (σ = 1 ∨ σ = -1) →
        let D := shifts b.two t u
        ∃ f : ℝ → ℝ, IntegrableOn f Window ∧
            (∀ y ∈ Icc (-56:ℝ) 56, Point F b t u l a v w σ y (f y)) ∧
            σ * diff b.two (wedge t l a v) (wedge u l a w) +
                (1+1e-40) * remainder b.two v w a + 4e-60 * |phaseAt D l| +
                (∫ y in Window, f y) + 2*cost + single b.two 2e-60 +
                toll E l a D + price E b D l a ≤
                min (P.ordinary a.row - single b.two 1e-14)
                    (P.phase a.row + σ * evenPart b.two 0 d (phaseAt t l) (phaseAt u l))

theorem Verified.compact (h : Verified F E) {b : Request} {P : Prices} {cost : ℝ}
        (e : Estimate F E b P cost) : CompactBounds s.model b P 56 cost := by
    apply Bayes.Estimate.compact
    intro a ha
    obtain ⟨d,e⟩ := e a ha
    refine ⟨d,?_⟩
    intro t u ht l v w hv σ hσ
    obtain ⟨f,hi,hp,hq⟩ := e t u ht l v w hv σ hσ
    refine ⟨_,_,_,h.block ha hσ hi hp,(fun L i r k => (inactive E l a σ L i r k).1),
        (fun L i r k => (inactive E l a σ L i r k).2),?_⟩
    rw [amount_eq]
    exact le_trans (le_of_eq (by ring)) hq

/-- Hermite polynomials multiplied by the standard Gaussian density.
Differentiating with respect to the action raises the order by one. -/
def hermite (y : ℝ) : ℕ → ℝ → ℝ
    | 0, x => phi (y-x)
    | 1, x => (y-x) * phi (y-x)
    | n+2, x => (y-x) * hermite y (n+1) x - (n+1) * hermite y n x

theorem hermite_deriv (y x : ℝ) (n : ℕ) :
        HasDerivAt (hermite y n) (hermite y (n+1) x) x := by
    have h := (hasDerivAt_id' x).const_sub y
    induction n using Nat.twoStepInduction with
    | zero =>
        apply ((phi_deriv (y-x)).comp x h).congr_deriv
        rw [hermite]
        ring
    | one =>
        apply (h.mul ((phi_deriv (y-x)).comp x h)).congr_deriv
        simp only [hermite,Function.comp_apply,Nat.cast_zero]
        ring
    | more n ha hb =>
        apply ((h.mul hb).sub (ha.const_mul ((n:ℝ)+1))).congr_deriv
        rw [show hermite y (n+2+1) x = (y-x) * hermite y (n+2) x -
            (((n+1:ℕ):ℝ)+1) * hermite y (n+1) x from rfl]
        push_cast
        ring

def rate (y g : ℝ) (n : ℕ) (x : ℝ) :=
    (n+1) * hermite y n x + (x-g) * hermite y (n+1) x

theorem rate_deriv (y g x : ℝ) (n : ℕ) :
        HasDerivAt (rate y g n) (rate y g (n+1) x) x := by
    apply (((hermite_deriv y x n).const_mul ((n:ℝ)+1)).add
        (((hasDerivAt_id' x).sub_const g).mul (hermite_deriv y x (n+1)))).congr_deriv
    simp only [rate,Nat.cast_add,Nat.cast_one]
    ring

def oriented (y : ℝ) (l : Bool) (n : ℕ) (x : ℝ) :=
    orient l (rate (orient l y) (CoreStart.receiver (orient l y)) n x)

theorem oriented_deriv (y : ℝ) (l : Bool) (n : ℕ) (x : ℝ) :
        HasDerivAt (oriented y l n) (oriented y l (n+1) x) x := by
    cases l
    · exact rate_deriv _ _ _ _
    exact (rate_deriv _ _ _ _).neg

def family : Family
    | (l,.inl (i,n)), o => oriented o l n.val (Panel.center i) / n.val.factorial
    | (l,.inr j), o => Bayes.seam o l j

theorem family_cont (j : Slot) : Continuous (family j) := by
    have hr := Bayes.receiver_cont
    have p (n : ℕ) (x : ℝ) : Continuous (fun y => hermite y n x) := by
        induction n using Nat.twoStepInduction with
        | zero => simp only [hermite]; fun_prop
        | one => simp only [hermite]; fun_prop
        | more n h k =>
            exact ((continuous_id'.sub continuous_const).mul k).sub (continuous_const.mul h)
    rcases j with ⟨l,⟨i,n⟩|j⟩
    · have f (n : ℕ) : Continuous (fun y => rate y (CoreStart.receiver y) n (Panel.center i)) :=
          (continuous_const.mul (p _ _)).add ((continuous_const.sub hr).mul (p _ _))
      cases l
      · exact (f _).div_const _
      exact ((f _).comp continuous_id.neg).neg.div_const _
    change Continuous (fun o => Bayes.seam o l j)
    unfold Bayes.seam Panel.row Panel.term
    fun_prop

def expansion (f : ℕ → ℝ → ℝ) (n : ℕ) (u x : ℝ) :=
    ∑ k : Fin (n+1), (u-x)^k.val * (f k.val x / k.val.factorial)

private theorem expansion_step (f : ℕ → ℝ → ℝ) (n : ℕ) (u x : ℝ) :
        expansion f (n+1) u x = expansion f n u x +
            (u-x)^(n+1) * (f (n+1) x / (n+1).factorial) := by
    rw [expansion,Fin.sum_univ_castSucc]
    rfl

private theorem expansion_deriv {f : ℕ → ℝ → ℝ}
        (d : ∀ n x, HasDerivAt (f n) (f (n+1) x) x) (n : ℕ) (u x : ℝ) :
        HasDerivAt (expansion f n u) ((u-x)^n * (f (n+1) x / n.factorial)) x := by
    induction n with
    | zero =>
        have p : expansion f 0 u = f 0 := by funext y; simp [expansion]
        simpa [p] using d 0 x
    | succ n ih =>
        rw [show expansion f (n+1) u = _ from funext (expansion_step f n u)]
        have p := ((hasDerivAt_id' x).const_sub u).pow (n+1)
        apply (ih.add (p.mul ((d (n+1) x).div_const ((n+1).factorial:ℝ)))).congr_deriv
        simp only [Pi.pow_apply, Nat.add_sub_cancel, Nat.factorial_succ, Nat.cast_mul,
            Nat.cast_add,Nat.cast_one]
        have h := Nat.factorial_pos n
        field_simp
        ring

private theorem expansion_self (f : ℕ → ℝ → ℝ) (n : ℕ) (u : ℝ) :
        expansion f n u u = f 0 u := by
    induction n with
    | zero => simp [expansion]
    | succ n ih => rw [expansion_step,ih,sub_self,zero_pow (by omega),zero_mul,add_zero]

/-- Cauchy's mean value theorem on the segment, including a negative
or zero action increment. -/
theorem taylor {f : ℕ → ℝ → ℝ} (d : ∀ n x, HasDerivAt (f n) (f (n+1) x) x)
        (u c : ℝ) :
        ∃ x, (∃ t ∈ Icc (0:ℝ) 1, x = c+(u-c)*t) ∧
            f 0 u - expansion f 7 u c = (u-c)^8 * f 8 x / 40320 := by
    let X := fun t => c+(u-c)*t
    let H := fun t => expansion f 7 u (X t)
    let D := fun t => ((u-X t)^7 * (f 8 (X t) / (7:ℕ).factorial)) * (u-c)
    have dh (t : ℝ) : HasDerivAt H (D t) t := by
        have dx := (((hasDerivAt_id' t).const_mul (u-c)).const_add c)
        simpa only [mul_one] using (expansion_deriv d 7 u (X t)).comp t dx
    let G := fun t : ℝ => (1-t)^8
    have dg (t : ℝ) : HasDerivAt G (-8*(1-t)^7) t := by
        apply (((hasDerivAt_id' t).const_sub 1).pow 8).congr_deriv
        norm_num
    obtain ⟨t,ht,e⟩ := exists_ratio_hasDerivAt_eq_ratio_slope H D zero_lt_one
        (fun t _ => (dh t).continuousAt.continuousWithinAt) (fun t _ => dh t) G
        (fun t => -8*(1-t)^7) (fun t _ => (dg t).continuousAt.continuousWithinAt)
        (fun t _ => dg t)
    refine ⟨X t,⟨t,⟨ht.1.le,ht.2.le⟩,rfl⟩,?_⟩
    have q : u-X t = (u-c)*(1-t) := by unfold X; ring
    have h0 : X 0 = c := by simp [X]
    have h1 : X 1 = u := by simp [X]
    simp only [G,H,D,h0,h1,q,expansion_self] at e
    norm_num [Nat.factorial] at e
    apply mul_left_cancel₀ (pow_ne_zero 7 (sub_pos.mpr ht.2).ne')
    generalize u-c = A, 1-t = B at e ⊢
    linear_combination -e / 8

def approx (o : ℝ) (l : Bool) (a : Site) :=
    row (fun i => family i o) l a

def exactValue (o : ℝ) (l : Bool) : Site → ℝ
    | .face i r z => Bayes.sensitivity o l i r z
    | .seam j => Bayes.seam o l j

theorem oriented_zero (o : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        oriented o l 0 (signal i 0 (coord i r z)) = Bayes.sensitivity o l i r z := by
    let u := signal i 0 (coord i r z)
    have p : phi (orient l o - u) = phi (o - orient l u) := by
        cases l
        · rfl
        simpa [orient,sub_eq_add_neg,add_comm] using phi_even (o+u)
    have q := Bayes.reflect l o
    simp only [oriented,rate,hermite,Bayes.sensitivity,Interior.rate,
        ← show u = signal i 0 (coord i r z) from rfl,p]
    cases l <;> simp only [orient,if_true,Bool.false_eq_true,if_false,Nat.cast_zero] at q ⊢
    · ring
    rw [neg_eq_iff_eq_neg.mp q]
    ring

theorem exact_output (l : Bool) (a : Site) (y : ℝ) :
        exactValue (orient l y) l a = Bayes.output l y a := by
    cases a with
    | face i r z =>
        rw [exactValue,← oriented_zero]
        cases l <;> simp only [oriented,orient,Bool.false_eq_true,if_true,if_false,neg_neg,
            rate,hermite,Nat.cast_zero,Bayes.output,Bayes.factor] <;> ring
    | seam j =>
        have h := Bayes.reflect true y
        simp only [orient,if_true] at h
        have e (u : ℝ) : phi (-y- -u) = phi (y-u) := by
            rw [show -y- -u = -(y-u) by ring,phi_even]
        cases l <;> simp only [exactValue,Bayes.seam,Panel.row,Panel.term,Bayes.output,
            Bayes.factor,orient,Bool.false_eq_true,if_true,if_false,e,neg_eq_iff_eq_neg.mp h] <;>
            ring

theorem exact_remainder (o : ℝ) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        let u := signal i 0 (coord i r z)
        let c := Panel.center i
        ∃ x, (∃ t ∈ Icc (0:ℝ) 1, x = c+(u-c)*t) ∧
            exactValue o l (.face i r z) - approx o l (.face i r z) =
                (u-c)^8 * oriented o l 8 x / 40320 := by
    intro u c
    rw [exactValue,← oriented_zero]
    exact taylor (oriented_deriv o l) u c

theorem entry_eq (l : Bool) (a : Site) (j : Slot) (y : ℝ) :
        let o := orient l y
        entry family l a j y = approx o l a * family j o / fixedTotal false o := by
    intro o
    cases a with
    | seam => rfl
    | face i r z =>
        simp only [entry,approx,row,kernel,Finset.sum_mul,Finset.sum_div,mul_div_assoc,mul_assoc,o]

def mismatch (l : Bool) (a : Site) (L : Bool) (b : Site) (σ y : ℝ) :=
    let o := orient l y
    σ * (exactValue o l a * exactValue o L b - approx o l a * approx o L b) /
        fixedTotal false o

theorem adjusted_eq (l : Bool) (a : Site) (σ y : ℝ) (L : Bool) (i : Index) (r : Bool)
        (z : ℝ) :
        Bayes.adjusted (Bayes.multiplier l a σ y) (orient l y) L i r z
            (field family l a σ y L i r) = mismatch l a L (.face i r z) σ y := by
    let o := orient l y
    have e : dot (field family l a σ y L i r) (basis i (coord i r z)) =
            -σ * approx o l a * approx o L (.face i r z) / fixedTotal false o := by
        rw [dot,Fin.sum_univ_add (a := 8) (b := 28)]
        simp only [field,extend,Fin.addCases_left,Fin.addCases_right,zero_mul,
            Finset.sum_const_zero,add_zero,entry_eq]
        rw [show approx o L (.face i r z) =
            ∑ n : Fin 8, basis i (coord i r z) (Fin.castAdd 28 n) * family (face L i n) o from rfl,
            Finset.mul_sum,Finset.sum_div]
        apply Finset.sum_congr rfl
        intro n _
        unfold o
        ring
    rw [Bayes.adjusted,e,mismatch,exact_output,exactValue,Bayes.multiplier]
    unfold o
    ring

def edgeError (l : Bool) (a : Site) (D : Edges) (σ y : ℝ) :=
    let o := orient l y
    ∑ L, ((∑ j, mismatch l a L (.seam j) σ y * column D L j) +
        Bayes.multiplier l a σ y * Bayes.outgoing D o L 5)

theorem edge_eq (l : Bool) (a : Site) (D : Edges) (σ y : ℝ) :
        Bayes.multiplier l a σ y * (∑ L, Bayes.edgeSum D (orient l y) L) -
            σ * boundary family l a D y = edgeError l a D σ y := by
    simp only [boundary,edgeError,Finset.mul_sum,← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro L _
    rw [Bayes.edgeSum,mul_add,add_sub_right_comm,Finset.mul_sum,← Finset.sum_sub_distrib]
    congr 1
    apply Finset.sum_congr rfl
    intro j _
    rw [entry_eq,mismatch,exact_output,exactValue,column,Bayes.multiplier]
    change _ - σ * (_ * Bayes.seam _ _ _ / _ * _) = σ * (_ - _ * Bayes.seam _ _ _) / _ * _
    ring

theorem point {b : Request} {t u : Edges} {l : Bool} {a : Site}
        {v w : Pair} {σ y p : ℝ}
        (h : ∀ g G, Receivers s.model b t u (obs t l y) (obs u l y) g G →
            let o := orient l y
            let α := Bayes.multiplier l a σ y
            ∃ B q, Bayes.Remainder s.model b t u o g G α (field family l a σ y) B ∧
                Exterior b t u (obs t l y) (obs u l y) g G α (Bayes.other b.two α) q ∧
                total B q + edgeError l a (shifts b.two t u) σ y -
                    σ * diff b.two (Bayes.errorTerm t l a v y g)
                        (Bayes.errorTerm u l a w y G) ≤ p) :
        Point family b t u l a v w σ y p := by
    apply Bayes.Test.target
    intro g G hg
    obtain ⟨B,q,hB,hq,hp⟩ := h g G hg
    refine ⟨B,q,hB,hq,?_⟩
    rw [← edge_eq] at hp
    linarith only [hp]

def flip (a : Slot) : Slot := (!a.1,a.2)

theorem family_flip (a : Slot) (o : ℝ) : family (flip a) (-o) = -family a o := by
    rcases a with ⟨l,⟨i,n⟩|j⟩
    · cases l <;> simp [family,oriented,flip,orient,neg_div]
    have h := Bayes.reflect true o
    simp only [orient,if_true] at h
    have e (u : ℝ) : phi (-o- -u) = phi (o-u) := by
        rw [show -o- -u = -(o-u) by ring,phi_even]
    have p (u : ℝ) : phi (-o-u) = phi (o- -u) := by
        rw [show -o-u = -(o- -u) by ring,phi_even]
    cases l <;> simp only [flip,family,Bayes.seam,Panel.row,Panel.term,orient,
        Bool.not_true,Bool.not_false,Bool.false_eq_true,if_true,if_false,
        neg_eq_iff_eq_neg.mp h,e,p] <;> ring

theorem kernel_flip (a b : Slot) (o : ℝ) :
        kernel family (flip a) (flip b) (-o) = kernel family a b o := by
    simp only [kernel,family_flip,neg_mul_neg,Bayes.total_neg,Bool.false_eq_true,
        if_false,one_mul]

theorem matrix_flip (a b : Slot) :
        matrix family (flip a) (flip b) = matrix family a b := by
    rw [matrix,← orient_integral _ true]
    simp only [orient,if_true,kernel_flip,matrix]

theorem matrix_symm (a b : Slot) : matrix family a b = matrix family b a := by
    simp only [matrix,kernel,mul_comm (family a _)]

private theorem target_flip (a b : Slot) :
        s.model.gram (feature (flip a)) (feature (flip b)) =
            s.model.gram (feature a) (feature b) := by
    rcases a with ⟨l,⟨i,n⟩|j⟩ <;> rcases b with ⟨L,⟨I,N⟩|J⟩ <;> cases l <;> cases L <;> rfl

theorem verified_of_first {E : Slot → Slot → ℝ} (he : ∀ a b, E (flip a) (flip b) = E a b)
        (h : ∀ a b : Slot, a.1 = false →
            |matrix family a b - s.model.gram (feature a) (feature b)| ≤ E a b) :
        Verified family E := by
    refine ⟨family_cont,?_⟩
    intro a b
    by_cases ha : a.1 = false
    · exact h a b ha
    have e := h (flip a) (flip b) (by simp [flip,ha])
    rwa [matrix_flip,target_flip,he] at e

namespace Sampling

open CoreStartBase CoreStartBase.Source CoreStartBase.Source.Fixed
open CoreStart (receiver)
open Frozen hiding total

open private Source.moment read_error table_ok table_size chain table_error moment_error
    Source.mass_eq balanced from Discharge.CoreStartBase in
/-- Joint enclosure of the nominal observation density and the numerator
shifted by 60. The two reads use the same atom list and observation. -/
theorem density_sample {xs : List Atom} (tab : xs = atomsOf (nodesOf bands))
        (goodData : Valid bands model) {r : ℕ} (hr : 384 ≤ r) (p k : ℕ) (hk : k < 512) :
        let y := ((p:ℝ)+k)/r-11
        let d := read r p k 0 (Source.Fixed.total r p 0 xs)
        let n := read r p k 1 (Source.Fixed.total r p 1 xs)
        |(d:ℝ)/T - Panel.fixedTotal false y| ≤ 5e-67 ∧
        |(n:ℝ)/T - (60 + receiver y) * Panel.fixedTotal false y| ≤ 5e-67 := by
    intro y d n
    have bound (l : ℕ) (hl : l ≤ 2) :
            |(read r p k l (Source.Fixed.total r p l xs):ℝ)/T -
                Source.moment model y l| ≤ 5e-67 := by
        rw [tab]
        have b := read_error hr p hk _ (table_ok goodData) (table_size goodData) hl
        exact (chain b (chain (table_error goodData y hl)
            (moment_error disc goodData.size y hl))).trans (by norm_num)
    have den : Panel.fixedTotal false y = model.den y := by
        simp [mirror_total, piece, Model.den, both]
    have a := bound 0 (by decide)
    have b := bound 1 (by decide)
    rw [Source.mass_eq,← den] at a
    rw [balanced disc,Source.mass_eq,← receiver_eq,← den] at b
    exact ⟨a,b⟩

def Near (i : Index) (u : ℝ) := |u - Panel.center i| ≤ amplitude i

theorem sites (i : Index) : |Panel.center i| + amplitude i ≤ 36.2 ∧ amplitude i ≤ 0.14 := by
    have h : ∀ i : Index, |Panel.coefficient i 0| + Panel.size i ≤ 36200000000000000 ∧
            Panel.size i ≤ 140000000000000 := by decide +kernel
    rw [Panel.center,Panel.scaled,amp_scaled,abs_div,abs_of_pos (by norm_num : (0:ℝ)<10^15),
        ← add_div,div_le_iff₀ (by norm_num : (0:ℝ)<10^15),div_le_iff₀ (by norm_num : (0:ℝ)<10^15)]
    have a := (h i).1
    have b := (h i).2
    norm_num
    exact_mod_cast And.intro a b

theorem Near.abs {i : Index} {u : ℝ} (h : Near i u) : |u| ≤ 36.2 := by
    unfold Near at h
    linarith only [abs_sub_abs_le_abs_sub u (Panel.center i),h,(sites i).1]

theorem part_le (o : ℝ) (i : Index) : fixedTerm false i o ≤ fixedTotal false o := by
    simp only [fixedTotal,Bool.false_eq_true,if_false,one_mul]
    have a (j : Fin 5) (_ : j ∈ Finset.univ) :
            0 ≤ fixedTerm false j.succ o + fixedTerm false j.succ (-o) :=
        add_nonneg (CoreStart.term_pos _ _).le (CoreStart.term_pos _ _).le
    cases i using Fin.cases with
    | zero => exact le_add_of_nonneg_right (Finset.sum_nonneg a)
    | succ j =>
        exact le_trans (le_add_of_nonneg_right (CoreStart.term_pos _ _).le)
            ((Finset.single_le_sum a (Finset.mem_univ j)).trans
                (le_add_of_nonneg_left (CoreStart.term_pos _ _).le))

theorem density_lower (o : ℝ) {i : Index} {u : ℝ} (h : Near i u) :
        1e-15 * phi (|o-u| + 0.28) ≤ fixedTotal false o := by
    let a := CoreStart.lower i
    let b := CoreStart.upper i
    have e : a < b := CoreStart.order i
    let f := fun x => phi 0/5 * Real.exp (-(x^2/50)) * (1*phi (o-signal i 0 x))
    have c : Continuous f := by unfold f; fun_prop
    have lo : -40.375 ≤ a ∧ b ≤ 40.375 := by
        have bounds (j : Index) : |Reference.base j| ≤ 40.375 := by
            fin_cases j <;> norm_num [Reference.base,Matrix.cons_val]
        refine ⟨?_,(abs_le.mp (bounds i)).2⟩
        simp only [a,CoreStart.lower,prev,neg_zero,cut_zero]
        split
        · exact neg_le_neg (abs_le.mp (bounds _)).2
        exact (abs_le.mp (bounds _)).1
    have r (x : ℝ) (hx : x ∈ Icc a b) :
            2e-16 * phi (|o-u|+0.28) ≤ f x := by
        have p : 0.39 ≤ phi 0 := by linarith only [phi_zero_gt]
        have q : 5e-15 ≤ Real.exp (-(x^2/50)) := by
            apply le_trans (b := Real.exp (-(40.375^2/50))) (by exp_bound)
            apply Real.exp_le_exp.mpr
            nlinarith only [mul_nonneg (sub_nonneg.mpr (hx.2.trans lo.2))
                (sub_nonneg.mpr (lo.1.trans hx.1))]
        have w := mul_le_mul (show 0.39/5 ≤ phi 0/5 by linarith) q (by norm_num)
            (by linarith : 0 ≤ phi 0/5)
        unfold f
        rw [one_mul]
        refine mul_le_mul (by linarith only [w]) (phi_mono ?_) (phi_pos _).le (by positivity)
        rw [abs_of_nonneg (by positivity : 0 ≤ |o-u|+0.28)]
        unfold Near at h
        linarith only [abs_sub_le o u (signal i 0 x),abs_sub_le u (Panel.center i) (signal i 0 x),
            abs_sub_comm (Panel.center i) (signal i 0 x),range_signal i hx,h,(sites i).2]
    apply le_trans _ (part_le o i)
    rw [CoreStart.term_formula]
    have j : (∫ _ in a..b, 2e-16 * phi (|o-u|+0.28)) ≤ ∫ x in a..b, f x :=
        intervalIntegral.integral_mono_on e.le intervalIntegrable_const
            (c.intervalIntegrable a b) r
    rw [intervalIntegral.integral_const,smul_eq_mul] at j
    refine le_trans ?_ j
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right
        (by have m : 6.5 < b-a := nominal_width i; linarith) (phi_pos _).le

open CoreStartBase.Observation (strip extReceiver re_axis ext_bound)

def gauss (z : ℂ) := (phi 0:ℂ) * Complex.exp (-(z^2/2))

def den (z : ℂ) := gauss z * Frozen.moment law 0 z

theorem gauss_real (x : ℝ) : gauss x = (phi x:ℂ) := by
    rw [gauss,phi_exp x]
    push_cast
    rfl

theorem den_real (x : ℝ) : den x = (fixedTotal false x:ℂ) := by
    have e : fixedTotal false x = model.den x := by
        simp [mirror_total,piece,Model.den,both]
    rw [den,gauss_real,e,← (actual x).1]
    simpa only [pow_zero,one_mul,Cloud.raw,Cloud.den] using real_moment law 0 x

theorem den_lower {z : ℂ} (hz : |z.im| ≤ 0.03) :
        0.05 * fixedTotal false z.re ≤ ‖den z‖ := by
    have e : fixedTotal false z.re = law.den z.re := by
        rw [(actual z.re).1]
        simp [mirror_total,piece,Model.den,both]
    rw [den,norm_mul,gauss,Frozen.size,e,← Frozen.den_eq]
    have a := (mul_le_mul_of_nonneg_right (beam_bound cap.width strip (by norm_num))
        (laplace_pos law z.re).le).trans (cap.lower strip hz)
    rw [mul_left_comm (0.05:ℝ)]
    exact mul_le_mul (le_mul_of_one_le_right (phi_pos _).le
        (Real.one_le_exp (by positivity))) a (by have := laplace_pos law z.re; positivity)
        (by have := phi_pos z.re; positivity)

theorem den_pos {z : ℂ} (hz : |z.im| ≤ 0.03) : 0 < ‖den z‖ :=
    lt_of_lt_of_le (mul_pos (by norm_num) (CoreStart.total_pos _)) (den_lower hz)

theorem den_diff (z : ℂ) : DifferentiableAt ℂ den z := by
    have h : DifferentiableAt ℂ gauss z := by unfold gauss; fun_prop
    exact h.mul (cap.entire 0 z)

def poly : ℕ → ℂ → ℂ
    | 0, _ => 1
    | 1, z => z
    | n+2, z => z * poly (n+1) z - (n+1) * poly n z

theorem poly_diff (n : ℕ) : Differentiable ℂ (poly n) := by
    induction n using Nat.twoStepInduction with
    | zero => exact differentiable_const _
    | one => exact differentiable_id
    | more n p q => exact (differentiable_id.mul q).sub (p.const_mul _)

theorem hermite_real (y x : ℝ) (n : ℕ) :
        (hermite y n x:ℂ) = poly n (↑y-↑x) * gauss (↑y-↑x) := by
    induction n using Nat.twoStepInduction with
    | zero => rw [hermite,poly,one_mul,← Complex.ofReal_sub,gauss_real]
    | one => rw [hermite,poly,← Complex.ofReal_sub,gauss_real,Complex.ofReal_mul]
    | more n p q =>
        rw [hermite,poly,Complex.ofReal_sub,Complex.ofReal_mul,Complex.ofReal_mul,p,q]
        push_cast
        ring

/-- Order zero is one side of a seam. Order n+1 is the nth Taylor
coefficient of the action derivative. -/
def modeAt (n : ℕ) (u : ℝ) (z : ℂ) :=
    let w := z-u
    ((n:ℂ) * poly (n-1) w + (u-extReceiver z) * poly n w) * gauss w /
        ((n-1).factorial:ℂ)

def side (l : Bool) (n : ℕ) (u : ℝ) (z : ℂ) :=
    if l then -modeAt n u (-z) else modeAt n u z

theorem mode_diff (n : ℕ) (u : ℝ) {z : ℂ} (hz : |z.im| ≤ 0.03) :
        DifferentiableAt ℂ (modeAt n u) z := by
    have d : DifferentiableAt ℂ extReceiver z :=
        (cap.entire 1 _).div (cap.entire 0 _) (norm_pos_iff.mp (cap.positive strip hz))
    have g : Differentiable ℂ gauss := by unfold gauss; fun_prop
    have w : DifferentiableAt ℂ (fun x : ℂ => x-u) z := by fun_prop
    have p (k : ℕ) := ((poly_diff k).differentiableAt (x := z-u)).comp z w
    exact ((((p (n-1)).const_mul (n:ℂ)).add ((d.const_sub u).mul (p n))).mul
        ((g (z-u)).comp z w)).div_const _

theorem side_diff (l : Bool) (n : ℕ) (u : ℝ) {z : ℂ} (hz : |z.im| ≤ 0.03) :
        DifferentiableAt ℂ (side l n u) z := by
    cases l
    · exact mode_diff n u hz
    exact ((mode_diff n u (z := -z) (by simpa using hz)).comp z
        (f := fun w => -w) (by fun_prop)).neg

theorem coeff_real (y u : ℝ) (n : ℕ) :
        modeAt (n+1) u y = ↑(rate y (receiver y) n u / n.factorial) := by
    simp only [modeAt,rate,Nat.add_sub_cancel,Complex.ofReal_div,Complex.ofReal_add,
        Complex.ofReal_mul,Complex.ofReal_sub,Complex.ofReal_natCast,Complex.ofReal_one,
        re_axis,hermite_real,Nat.cast_add,Nat.cast_one,add_mul,mul_assoc]

theorem coef_side (l : Bool) (y u : ℝ) (n : ℕ) :
        side l (n+1) u y = ↑(oriented y l n u / n.factorial) := by
    cases l
    · exact coeff_real y u n
    simp only [side,oriented,orient,if_true,neg_div,← Complex.ofReal_neg,coeff_real]

theorem row_real (o u : ℝ) : modeAt 0 u o = (Panel.term o (receiver o) u : ℂ) := by
    simp only [modeAt,poly,Nat.cast_zero,zero_add,zero_tsub,Nat.factorial_zero,
        Nat.cast_one,div_one,mul_one,re_axis,← Complex.ofReal_sub,gauss_real,Panel.term,
        Complex.ofReal_mul]

theorem cut_side (l : Bool) (y u : ℝ) :
        side l 0 u y = ↑(Panel.row y (receiver y) l u) := by
    cases l
    · exact row_real y u
    have e := Bayes.reflect true y
    simp only [orient,if_true] at e
    have p : phi (-y-u) = phi (y- -u) := by rw [show -y-u = -(y- -u) by ring,phi_even]
    rw [side,if_pos rfl,← Complex.ofReal_neg,row_real,← Complex.ofReal_neg,
        Panel.row,orient,if_pos rfl,Panel.term,Panel.term,p,neg_eq_iff_eq_neg.mp e]
    congr 1
    ring

def extension : Slot → ℂ → ℂ
    | (l,.inl (i,k)), z => side l (k.val+1) (Panel.center i) z
    | (l,.inr j), z => side l 0 (Envelope.Baseline.before j) z -
        side l 0 (Envelope.Baseline.after j) z

theorem extension_real (a : Slot) (y : ℝ) : extension a y = ↑(family a y) := by
    rcases a with ⟨l,⟨i,n⟩|j⟩
    · exact coef_side _ _ _ _
    simp only [extension,cut_side,family,Bayes.seam,Complex.ofReal_sub]

theorem extension_diff (a : Slot) {z : ℂ} (hz : |z.im| ≤ 0.03) :
        DifferentiableAt ℂ (extension a) z := by
    rcases a with ⟨l,⟨i,n⟩|j⟩
    · exact side_diff l (n.val+1) (Panel.center i) hz
    exact (side_diff l 0 (Envelope.Baseline.before j) hz).sub
        (side_diff l 0 (Envelope.Baseline.after j) hz)

private theorem poly_bound {z : ℂ} {t : ℝ} (ht : ‖z‖ + 3 ≤ t) {n : ℕ} (hn : n ≤ 8) :
        ‖poly n z‖ ≤ t^n := by
    have p : 3 ≤ t := by linarith only [ht,norm_nonneg z]
    induction n using Nat.twoStepInduction with
    | zero => simp [poly]
    | one => simpa only [poly,pow_one] using (by linarith only [ht] : ‖z‖ ≤ t)
    | more n a b =>
        rw [poly]
        refine (norm_sub_le _ _).trans ?_
        rw [norm_mul,norm_mul,show ‖(n:ℂ)+1‖ = (n:ℝ)+1 by
            rw [← Nat.cast_one (R := ℂ),← Nat.cast_add,Complex.norm_natCast]
            push_cast
            rfl]
        refine (add_le_add (mul_le_mul_of_nonneg_left (b (by omega)) (norm_nonneg _))
            (mul_le_mul_of_nonneg_left (a (by omega)) (by positivity))).trans ?_
        have e : (n:ℝ)+1 ≤ 7 := by exact_mod_cast (show n+1 ≤ 7 by omega)
        rw [pow_succ t n,pow_add]
        have v : 0 ≤ t := by linarith
        nlinarith only [mul_le_mul_of_nonneg_right (show ‖z‖*t+((n:ℝ)+1) ≤ t^2 by
            nlinarith only [p,e,mul_le_mul_of_nonneg_right ht v]) (pow_nonneg v n)]

theorem poly_price {z : ℂ} (hz : |z.im| ≤ 0.03) {n : ℕ} (hn : n ≤ 8) :
        ‖poly n z‖ ≤ 1e8 * Real.exp (z.re^2/20) := by
    have h : ‖z‖ + 3 ≤ 4+|z.re| := by
        linarith only [hz,Complex.norm_le_abs_re_add_abs_im z]
    have w : (4+|z.re|)^2 ≤ 100 * Real.exp (z.re^2/80) := by
        nlinarith only [Real.add_one_le_exp (z.re^2/80),sq_nonneg (|z.re|-16),sq_abs z.re]
    refine (poly_bound h hn).trans ((pow_le_pow_right₀ (by have := norm_nonneg z; linarith)
        hn).trans ?_)
    have a := pow_le_pow_left₀ (sq_nonneg _) w 4
    rw [← pow_mul,mul_pow,← Real.exp_nat_mul] at a
    norm_num at a
    rw [show z.re^2/20 = 4 * (z.re^2/80) by ring]
    norm_num
    exact a

theorem mode_cap {z : ℂ} (hz : |z.im| ≤ 0.03) {n : ℕ} (hn : n ≤ 8)
        {u : ℝ} (hu : |u| ≤ 36.2) :
        ‖modeAt n u z‖ ≤ 2e11 * Real.exp ((z.re-u)^2/20) * phi (z.re-u) := by
    let w := z-u
    have h : |w.im| ≤ 0.03 := by simpa [w] using hz
    have a : ‖(u:ℂ)-extReceiver z‖ ≤ 800 := by
        refine (norm_sub_le _ _).trans ?_
        rw [Complex.norm_real,Real.norm_eq_abs]
        linarith only [hu,ext_bound hz]
    have b : ‖(n:ℂ)‖ ≤ 8 := by rw [Complex.norm_natCast]; exact_mod_cast hn
    have v := poly_price h hn
    have q := poly_price h (show n-1 ≤ 8 by omega)
    have t := (norm_add_le ((n:ℂ)*poly (n-1) w) (((u:ℂ)-extReceiver z)*poly n w)).trans
        (add_le_add ((norm_mul _ _).trans_le (mul_le_mul b q (norm_nonneg _) (by norm_num)))
            ((norm_mul _ _).trans_le (mul_le_mul a v (norm_nonneg _) (by norm_num))))
    have scale : 1 ≤ ‖((n-1).factorial:ℂ)‖ := by
        rw [Complex.norm_natCast]
        exact_mod_cast Nat.factorial_pos _
    have e : Real.exp (w.im^2/2) ≤ 2 := by
        refine (Real.exp_le_exp.mpr (show w.im^2/2 ≤ 0.5 from ?_)).trans (by exp_bound)
        nlinarith only [sq_le_sq.mpr (h.trans (le_abs_self _))]
    simp only [modeAt]
    rw [norm_div]
    refine (div_le_self (norm_nonneg _) scale).trans ?_
    rw [norm_mul]
    refine (mul_le_mul_of_nonneg_right t (norm_nonneg _)).trans ?_
    rw [gauss,Frozen.size]
    have r := mul_le_mul_of_nonneg_left e (phi_pos w.re).le
    rw [show z.re-u = w.re by simp [w]]
    apply le_trans (mul_le_mul_of_nonneg_left r (by positivity))
    linarith only [mul_pos (Real.exp_pos (w.re^2/20)) (phi_pos w.re)]

def gap (x : ℝ) := max (|x|-36.2) 0

def cover (x : ℝ) := 1e40 * phi (0.86*gap x)

private theorem gaussian_cover (d g : ℝ) (hg : 0 ≤ g) (hd : g ≤ |d|) :
        (2e11 * Real.exp (d^2/20) * phi d)^2 ≤
            (1e40 * phi (0.86*g)) * (0.05 * (1e-15 * phi (|d|+0.28))) := by
    have p : d^2/20 + (-(d^2/2)) + (d^2/20 + (-(d^2/2))) ≤
            1 + (-((0.86*g)^2/2) + (-((|d|+0.28)^2/2))) := by
        nlinarith only [pow_le_pow_left₀ hg hd 2,sq_abs d,sq_nonneg (|d|-5)]
    have e := Real.exp_le_exp.mpr p
    rw [Real.exp_add 1] at e
    have a := e.trans (mul_le_mul_of_nonneg_right (show Real.exp 1 ≤ 3 by exp_bound)
        (Real.exp_pos _).le)
    rw [Real.exp_add,Real.exp_add,Real.exp_add] at a
    rw [phi_exp d,phi_exp (0.86*g),phi_exp (|d|+0.28)]
    have b := mul_le_mul_of_nonneg_left a (sq_nonneg (phi 0))
    have q : 0 ≤ phi 0 ^ 2 * (Real.exp (-((0.86*g)^2/2)) *
            Real.exp (-((|d|+0.28)^2/2))) := by positivity
    linarith only [b,q]

theorem mode_sq {z : ℂ} (hz : |z.im| ≤ 0.03) {n : ℕ} (hn : n ≤ 8)
        {i : Index} {u : ℝ} (h : Near i u) :
        ‖modeAt n u z‖^2 ≤ cover z.re * (0.05 * fixedTotal false z.re) := by
    have g : gap z.re ≤ |z.re-u| :=
        max_le (by linarith only [abs_sub_abs_le_abs_sub z.re u,h.abs]) (abs_nonneg _)
    refine (pow_le_pow_left₀ (norm_nonneg _) (mode_cap hz hn h.abs) 2).trans
        ((gaussian_cover _ _ (le_max_right _ _) g).trans ?_)
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
        (density_lower _ h) (by norm_num : (0:ℝ) ≤ 0.05))
        (mul_nonneg (by norm_num) (phi_pos _).le)

private theorem side_sq (l : Bool) {z : ℂ} (hz : |z.im| ≤ 0.03) {n : ℕ} (hn : n ≤ 8)
        {i : Index} {u : ℝ} (h : Near i u) :
        ‖side l n u z‖^2 ≤ cover z.re * ‖den z‖ := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (den_lower hz)
        (show 0 ≤ cover z.re from mul_nonneg (by norm_num) (phi_pos _).le))
    cases l
    · exact mode_sq hz hn h
    simpa only [side,if_true,norm_neg,Complex.neg_re,cover,gap,abs_neg,Bayes.total_neg,
        Bool.false_eq_true,if_false,one_mul] using
        mode_sq (z := -z) (by simpa using hz) hn h

theorem extension_sq (a : Slot) {z : ℂ} (hz : |z.im| ≤ 0.03) :
        ‖extension a z‖^2 ≤ 4 * (cover z.re * ‖den z‖) := by
    have p (i : Index) : prev i 0 ≤ Reference.base i := by linarith only [nominal_width i]
    rcases a with ⟨l,⟨i,k⟩|j⟩
    · have h : Near i (Panel.center i) := by
          rw [Near,sub_self,abs_zero]
          exact (abs_nonneg _).trans (range_signal i ⟨p i,le_rfl⟩)
      apply le_trans (side_sq l hz (n := k.val+1) (by omega) h)
      exact le_mul_of_one_le_left (mul_nonneg
          (mul_nonneg (by norm_num) (phi_pos _).le) (norm_nonneg _)) (by norm_num)
    let x := Envelope.Baseline.before j
    let y := Envelope.Baseline.after j
    have hx : Near j.castSucc x := range_signal _ ⟨p _,le_rfl⟩
    have hy : Near j.succ y := range_signal _ ⟨le_rfl,p _⟩
    refine (pow_le_pow_left₀ (norm_nonneg _)
        (norm_sub_le (side l 0 x z) (side l 0 y z)) 2).trans ?_
    nlinarith only [side_sq l hz (n := 0) (by decide) hx,side_sq l hz (n := 0) (by decide) hy,
        sq_nonneg (‖side l 0 x z‖ - ‖side l 0 y z‖)]

def pair (a b : Slot) (z : ℂ) := extension a z * extension b z / den z

theorem pair_real (a b : Slot) (y : ℝ) : pair a b y = ↑(Gram.kernel family a b y) := by
    rw [pair,extension_real,extension_real,den_real,Gram.kernel]
    push_cast
    rfl

theorem pair_diff (a b : Slot) {z : ℂ} (hz : |z.im| ≤ 0.03) :
        DifferentiableAt ℂ (pair a b) z :=
    ((extension_diff a hz).mul (extension_diff b hz)).div (den_diff _)
        (norm_pos_iff.mp (den_pos hz))

theorem pair_bound (a b : Slot) {z : ℂ} (hz : |z.im| ≤ 0.03) :
        ‖pair a b z‖ ≤ 4 * cover z.re := by
    rw [pair,norm_div,norm_mul,div_le_iff₀ (den_pos hz)]
    nlinarith only [extension_sq a hz,extension_sq b hz,
        sq_nonneg (‖extension a z‖ - ‖extension b z‖)]

theorem cover_bound (x : ℝ) : cover x ≤ 2e40 * phi (x/100) := by
    have h : |x| ≤ gap x + 36.2 := by
        have e : |x|-36.2 ≤ gap x := le_max_left _ _
        linarith
    have k : 0 ≤ gap x := le_max_right _ _
    have t : -((0.86*gap x)^2/2) ≤ 0.5 + -((x/100)^2/2) := by
        nlinarith only [pow_le_pow_left₀ (abs_nonneg x) h 2,sq_abs x,sq_nonneg (gap x - 1),k]
    have e := Real.exp_le_exp.mpr t
    rw [Real.exp_add] at e
    have p := e.trans (mul_le_mul_of_nonneg_right (show Real.exp 0.5 ≤ 2 by exp_bound)
        (Real.exp_pos _).le)
    rw [cover,phi_exp (0.86*gap x),phi_exp (x/100)]
    linarith only [mul_le_mul_of_nonneg_left p (phi_pos 0).le]

open Asymptotics ProbabilityTheory

def pitch : ℝ := 1 / 800

def lattice (a b : Slot) (z : ℂ) := (pitch:ℂ) * pair a b (pitch * z)

def majorant (x : ℝ) := pitch * 8e40 * phi (pitch/100*x)

theorem pitch_pos : 0 < pitch := by norm_num [pitch]

theorem strip_bound (a b : Slot) : Tube (lattice a b) majorant 24 8e42 := by
    have p : 0 < pitch/100 := by norm_num [pitch]
    have h (y : ℝ) (hy : |y| ≤ 24) : |pitch*y| ≤ 0.03 := by
        rw [abs_mul,abs_of_pos pitch_pos]
        unfold pitch
        linarith
    refine ⟨by norm_num,by norm_num,?_,?_,?_,?_,?_⟩
    · intro z hz
      have e := pair_diff a b (z := pitch*z) (by simpa using h z.im hz)
      exact (e.comp z (f := fun w : ℂ => (pitch:ℂ)*w) (by fun_prop)).const_mul _
    · intro y hy x
      have e := pair_bound a b (z := pitch*((x:ℂ)+y*Complex.I)) (by simpa using h y hy)
      simp only [Complex.mul_re,Complex.add_re,Complex.ofReal_re,Complex.ofReal_im,
          Complex.I_re,Complex.I_im,mul_zero,zero_mul,sub_zero,add_zero] at e
      rw [line,lattice,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos pitch_pos,
          majorant,div_mul_eq_mul_div,mul_assoc pitch]
      apply mul_le_mul_of_nonneg_left _ pitch_pos.le
      linarith only [e,cover_bound (pitch*x)]
    · exact ((integrable_comp_mul_left_iff _ p.ne').mpr
          (show Integrable phi volume from integrable_gaussianPDFReal 0 1)).const_mul _
    · rw [show majorant = fun x => pitch * 8e40 * phi (pitch/100*x) from rfl,
          integral_const_mul,Measure.integral_comp_mul_left,abs_of_pos (inv_pos.mpr p),
          smul_eq_mul,show (∫ x, phi x) = 1 from integral_gaussianPDFReal_eq_one 0
              (one_ne_zero : (1:NNReal) ≠ 0)]
      norm_num [pitch]
    unfold majorant
    apply IsBigO.const_mul_left
    refine isBigO_iff.mpr ⟨2*phi 0/(pitch/100)^2,?_⟩
    filter_upwards [tendsto_norm_cocompact_atTop.eventually (eventually_ge_atTop (1:ℝ))]
        with x hx
    have i : 0 < |x| := lt_of_lt_of_le zero_lt_one hx
    simp only [Frozen.span,Real.norm_eq_abs,abs_of_pos (phi_pos _),Real.rpow_neg (abs_nonneg _),
        Real.rpow_two,abs_of_nonneg (by positivity : 0 ≤ (|x|^2)⁻¹)]
    rw [← div_eq_mul_inv,le_div_iff₀ (by positivity),le_div_iff₀ (by positivity),sq_abs]
    linarith only [quadratic (pitch/100*x)]

theorem axis (a b : Slot) (x : ℝ) :
        line (lattice a b) 0 x = ↑(pitch * Gram.kernel family a b (pitch*x)) := by
    simp only [line,lattice,Complex.ofReal_zero,zero_mul,add_zero,← Complex.ofReal_mul,
        pair_real]

theorem alias_bound : aliasLoss 24 8e42 ≤ 1e-18 := by
    have r : aliasRatio 24 ≤ 1e-62 := by
        unfold aliasRatio
        rw [neg_mul,neg_mul]
        exact (decays 144 (by norm_num; linarith [Real.pi_gt_three])).trans (by norm_num)
    rw [aliasLoss,inv_mul_le_iff₀ (by linarith : 0 < 1-aliasRatio 24)]
    linarith

theorem real_bound (a b : Slot) (x : ℝ) :
        |Gram.kernel family a b x| ≤ 4 * cover x := by
    have h := pair_bound a b (z := x) (by norm_num)
    rwa [pair_real,Complex.norm_real,Real.norm_eq_abs,Complex.ofReal_re] at h

theorem far (a b : Slot) {x : ℝ} (hx : 56 ≤ |x|) :
        |Gram.kernel family a b x| ≤ 1e-21 * Real.exp (56-|x|) := by
    apply (real_bound a b x).trans
    rw [cover,gap,max_eq_left (by linarith : 0 ≤ |x|-36.2),phi_exp]
    have k : -((0.86*(|x|-36.2))^2/2) ≤ -144 + (56-|x|) := by
        nlinarith only [hx,sq_nonneg (|x|-56)]
    have p := Real.exp_le_exp.mpr k
    rw [Real.exp_add] at p
    have m := p.trans (mul_le_mul_of_nonneg_right
        (show Real.exp (-144) ≤ 1e-62 by exp_bound) (Real.exp_pos _).le)
    have c : phi 0 ≤ 1 := by linarith only [phi_zero_lt]
    linarith only [mul_le_mul c m (Real.exp_pos _).le (by norm_num),Real.exp_pos (56-|x|)]

theorem window_bound (a b : Slot) :
        |(∫ x, Gram.kernel family a b x) - matrix family a b| ≤ 2e-21 := by
    let f := Gram.kernel family a b
    have cont : Continuous f := ((family_cont a).mul (family_cont b)).div
        (CoreStart.total_cont false) fun x => (CoreStart.total_pos x).ne'
    have i : IntegrableOn f Window := cont.integrableOn_Icc.mono_set Ioc_subset_Icc_self
    have j := i.integrable_indicator measurableSet_Ioc
    have h0 : ∀ᵐ x : ℝ ∂volume, x ≠ -56 := by simp [ae_iff]
    have m : ∀ᵐ x : ℝ ∂volume, |f x - Window.indicator f x| ≤ tail 56 1e-21 x := by
        filter_upwards [h0] with x hx
        by_cases k : x ∈ Window
        · rw [indicator_of_mem k,sub_self,abs_zero,tail,indicator_of_notMem
              (show |x| ∉ Ioi (56:ℝ) from (abs_le.mpr ⟨k.1.le,k.2⟩).not_gt)]
        have p : 56 < |x| := by
            by_contra! q
            exact k ⟨lt_of_le_of_ne (abs_le.mp q).1 (Ne.symm hx),(abs_le.mp q).2⟩
        rw [indicator_of_notMem k,sub_zero,tail,indicator_of_mem (show |x| ∈ Ioi (56:ℝ) from p),
            mul_assoc,← Real.exp_add,← sub_eq_add_neg]
        exact far _ _ p.le
    have h : Integrable (tail 56 1e-21) volume := by
        by_contra hn
        have t := tail_cost (by norm_num : (0:ℝ) ≤ 56) 1e-21
        rw [integral_undef hn] at t
        norm_num at t
    have k := Integrable.mono' h (cont.aestronglyMeasurable.sub j.aestronglyMeasurable) m
    have hf : Integrable f volume := by simpa only [sub_add_cancel] using k.add j
    change |(∫ x, f x) - ∫ x in Window, f x| ≤ _
    rw [← integral_indicator measurableSet_Ioc,← integral_sub' hf j]
    exact abs_integral_le_integral_abs.trans ((integral_mono_ae k.abs h m).trans
        ((tail_cost (by norm_num) 1e-21).trans_le (by norm_num)))

theorem far_sample (a b : Slot) (n : ℕ) (k : ℤ) (hk : |(k:ℝ)| = n+44800+1) :
        ‖line (lattice a b) 0 k‖ ≤ (0.999:ℝ)^n * 2e-24 := by
    have hp : |pitch*k| = pitch*(n+44800+1) := by rw [abs_mul,abs_of_pos pitch_pos,hk]
    have hx : 56 ≤ |pitch*k| := by rw [hp]; unfold pitch; linarith only [Nat.cast_nonneg (α := ℝ) n]
    have q : Real.exp (-pitch) ≤ 0.999 := by unfold pitch; exp_bound
    have h := pow_le_pow_left₀ (Real.exp_pos _).le q n
    rw [← Real.exp_nat_mul] at h
    have e : Real.exp (56-|pitch*k|) ≤ 0.999^n := by
        apply le_trans _ h
        apply Real.exp_le_exp.mpr
        rw [hp]
        unfold pitch
        linarith
    rw [axis,Complex.norm_real,Real.norm_eq_abs,abs_mul,abs_of_pos pitch_pos]
    refine (mul_le_mul_of_nonneg_left ((far a b hx).trans
        (mul_le_mul_of_nonneg_left e (by norm_num))) pitch_pos.le).trans ?_
    unfold pitch
    linarith only [pow_nonneg (by norm_num : (0:ℝ) ≤ 0.999) n]

def sampleSum (a b : Slot) :=
    pitch * (Gram.kernel family a b 0 +
        ∑ n : Fin 44800, (Gram.kernel family a b (pitch*(n.val+1)) +
            Gram.kernel family (flip a) (flip b) (pitch*(n.val+1))))

private theorem sample_eq (a b : Slot) :
        centeredSum 44800 (fun n : ℤ => line (lattice a b) 0 n) = ↑(sampleSum a b) := by
    have e (x : ℝ) : Gram.kernel family a b (-x) =
            Gram.kernel family (flip a) (flip b) x := by
        simpa using (kernel_flip a b (-x)).symm
    simp only [centeredSum,pairAt,sampleSum,axis,Int.cast_zero,mul_zero,Int.cast_add,
        Int.cast_natCast,Int.cast_one,Int.cast_neg,mul_neg,e,Finset.mul_sum,mul_add,
        Complex.ofReal_add,Complex.ofReal_sum]

/-- Each entry uses the same 44,801 observations on the positive
half-line. Reflection supplies the opposite half of the lattice. -/
theorem sample_error (a b : Slot) : |matrix family a b - sampleSum a b| ≤ 2e-18 := by
    have h := strip_bound a b
    have i : (∫ x, line (lattice a b) 0 x) = ↑(∫ x, Gram.kernel family a b x) := by
        rw [← scaled_integral pitch_pos,← integral_complex_ofReal]
        exact integral_congr_ae (.of_forall (axis a b))
    have p := h.poisson.trans alias_bound
    rw [i,norm_sub_rev] at p
    have v : ‖(∑' n : ℤ, line (lattice a b) 0 n) -
            centeredSum 44800 (fun n : ℤ => line (lattice a b) 0 n)‖ ≤ 4e-21 := by
        refine (truncate h.samples 44800 (by norm_num : (0:ℝ) ≤ 0.999)
            (by norm_num) (K := 4e-24) ?_).trans (by norm_num)
        intro n
        refine (norm_add_le _ _).trans ((add_le_add (far_sample a b n _ ?_)
            (far_sample a b n _ ?_)).trans_eq (by ring))
        · push_cast
          exact abs_of_nonneg (by positivity)
        push_cast
        rw [abs_neg,abs_of_nonneg (by positivity)]
    rw [sample_eq] at v
    have r := (norm_add_le _ _).trans (add_le_add p v)
    rw [sub_add_sub_cancel,← Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs] at r
    have w := window_bound a b
    rw [abs_sub_comm] at w
    apply (abs_sub_le _ _ _).trans ((add_le_add w r).trans ?_)
    norm_num

theorem verified_of_samples {E : Slot → Slot → ℝ} (he : ∀ a b, E (flip a) (flip b) = E a b)
        (h : ∀ a b : Slot, a.1 = false →
            2e-18 + |sampleSum a b - s.model.gram (feature a) (feature b)| ≤ E a b) :
        Verified family E := by
    apply verified_of_first he
    intro a b ha
    exact (abs_sub_le _ _ _).trans ((add_le_add (sample_error a b) le_rfl).trans (h a b ha))

end Sampling
end Gram

namespace Secant

variable {t u : Edges} {d : ℝ}

theorem phi_unit (x : ℝ) : phi x ≤ 1 :=
    (phi_le x).trans (by linarith only [phi_zero_lt])

private theorem gaussian_lip (x y : ℝ) : |phi x - phi y| ≤ |x-y| := by
    have b (z : ℝ) (_ : z ∈ (univ : Set ℝ)) : ‖-z * phi z‖ ≤ 1 := by
        rw [Real.norm_eq_abs, abs_mul, abs_neg, abs_of_pos (phi_pos _)]
        exact (phi_weighted z).trans (phi_unit _)
    simpa only [Real.norm_eq_abs, one_mul] using
        (convex_univ : Convex ℝ (univ : Set ℝ)).norm_image_sub_le_of_norm_hasDerivWithin_le
            (fun z _ => (phi_deriv z).hasDerivWithinAt) b (mem_univ y) (mem_univ x)

private theorem density_lip (x y : ℝ) :
        |sourcePDF x - sourcePDF y| ≤ |x-y| := by
    unfold sourcePDF
    rw [source_pdf, source_pdf, ← sub_div, abs_div, abs_of_pos (by norm_num : (0:ℝ) < 5)]
    have h := gaussian_lip (5⁻¹*x) (5⁻¹*y)
    rw [← mul_sub, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 5⁻¹)] at h
    linarith only [h, abs_nonneg (x-y)]

private theorem density_unit (x : ℝ) : sourcePDF x ≤ 1 := by
    unfold sourcePDF
    rw [source_pdf]
    linarith only [phi_unit (5⁻¹*x)]

theorem delta_bound (hd : 0 < d) (i : Inner) : (sec s d).delta.raw i ≤ d := by
    have he : net i ≤ 1 := by fin_cases i <;> norm_num [net, Matrix.cons_val]
    have hu := mul_le_mul_of_nonneg_left ((axes_total i).trans he) hd.le
    change d * weight i.castSucc + d * weight 16 * s.model.tangent i ≤ d
    linarith only [hu]

variable (hd : 0 < d) (e : Endpoints s.model (sec s d) t u)

include hd e in
theorem mid_bound : |mid t-mid u| ≤ d := by
    have h := e.step.1
    change |mid (shifts true t u)| ≤ d * weight 16 at h
    rw [mid_shifts, diff, if_pos rfl] at h
    exact h.trans (mul_le_of_le_one_right hd.le (by change (1.2e-6:ℝ) ≤ 1; norm_num))

include hd e in
private theorem cut_bound (l : Bool) (i : Index) : |t l i - u l i| ≤ d := by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · have k := e.step.2 l
      change |t l 5 - base 5 - (u l 5 - base 5)| ≤ 0.743*d at k
      rw [sub_sub_sub_cancel_right] at k
      exact k.trans (by linarith)
    have k := (e.cuts l j).2.2.1.trans (delta_bound hd _)
    change |t l j.castSucc - base j.castSucc - (u l j.castSucc - base j.castSucc)| ≤ d at k
    rwa [sub_sub_sub_cancel_right] at k

include hd e in
theorem action_delta {l : Bool} {i : Index} {r : Bool} {z : ℝ} {v w : Pair}
        (h : allowed s.model (sec s d) t u l (.face i r z) v w) :
        |(v.1-phaseAt t l)-(w.1-phaseAt u l)| ≤ d ∧ |v.1-w.1| ≤ 2*d := by
    have k := h.2.2.1.trans (delta_bound hd _)
    change |v.1 - phaseAt t l - signal i 0 (coord i r z) -
        (w.1 - phaseAt u l - signal i 0 (coord i r z))| ≤ d at k
    rw [sub_sub_sub_cancel_right] at k
    have hp : |phaseAt t l - phaseAt u l| ≤ d := by
        rw [phaseAt, phaseAt, orient_sub, orient_abs]
        exact mid_bound hd e
    exact ⟨k, by rw [abs_le]; constructor <;>
        linarith only [(abs_le.mp k).1, (abs_le.mp k).2, (abs_le.mp hp).1, (abs_le.mp hp).2]⟩

private theorem span (ht : Basic t) (l : Bool) (i : Index) (r : Bool) :
        stop i r (low t l i) (t l i) - start i r (low t l i) (t l i) ∈ Icc (0:ℝ) 100 := by
    obtain ⟨a,b,c⟩ := (ht.valid l i).range r
    have hb (j : Index) : base j ∈ Icc (0:ℝ) 41 := by
        fin_cases j <;> norm_num [base, Matrix.cons_val]
    have hp : -41 ≤ prev i 0 := by
        simp only [prev, neg_zero, cut_zero]
        split
        · exact neg_le_neg (hb _).2
        linarith only [(hb (i-1)).1]
    exact ⟨sub_nonneg.mpr b.le, by
        linarith only [a, c, (abs_le.mp (ht.limit l i)).2, (abs_le.mp (ht.limits l i)).1,
            hp, (hb i).2]⟩

include hd e in
theorem wt_delta (l : Bool) (i : Index) (r : Bool) {z : ℝ} (hz : z ∈ Icc (0:ℝ) 1) :
        |wt t l i r z - wt u l i r z| ≤ 102*d := by
    have hu := cut_bound hd e l i
    have hl : |low t l i - low u l i| ≤ d := by
        unfold low
        split
        · rw [neg_sub_neg, abs_sub_comm]
          exact cut_bound hd e _ _
        exact cut_bound hd e _ _
    have hm : |splitAt i (low t l i) (t l i) - splitAt i (low u l i) (u l i)| ≤ d := by
        unfold splitAt
        split
        · rw [abs_le]
          constructor <;> linarith only [(abs_le.mp hu).1, (abs_le.mp hu).2,
              (abs_le.mp hl).1, (abs_le.mp hl).2]
        rwa [add_sub_add_right_eq_sub]
    let a (T : Edges) := start i r (low T l i) (T l i)
    let b (T : Edges) := stop i r (low T l i) (T l i)
    have ha : |a t-a u| ≤ d := by cases r; exact hl; exact hm
    have hb : |b t-b u| ≤ d := by cases r; exact hm; exact hu
    have hc : |point t l i r z - point u l i r z| ≤ d := by
        change |mix (a t) (b t) z - mix (a u) (b u) z| ≤ d
        rw [show mix (a t) (b t) z - mix (a u) (b u) z =
            (a t-a u)*(1-z) + (b t-b u)*z by unfold mix; ring]
        refine (abs_add_le _ _).trans ?_
        rw [abs_mul, abs_mul, abs_of_nonneg (sub_nonneg.mpr hz.2), abs_of_nonneg hz.1]
        linarith only [mul_le_mul_of_nonneg_right ha (sub_nonneg.mpr hz.2),
            mul_le_mul_of_nonneg_right hb hz.1]
    have hw : |(b t-a t)-(b u-a u)| ≤ 2*d := by
        rw [abs_le]
        constructor <;> linarith only [(abs_le.mp ha).1, (abs_le.mp ha).2,
            (abs_le.mp hb).1, (abs_le.mp hb).2]
    let P (T : Edges) := sourcePDF (point T l i r z)
    have he : |P t-P u| ≤ d := (density_lip _ _).trans hc
    have hs : b u-a u ∈ Icc (0:ℝ) 100 := span e.right.1 l i r
    change |(b t-a t)*P t - (b u-a u)*P u| ≤ _
    rw [show (b t-a t)*P t - (b u-a u)*P u =
        ((b t-a t)-(b u-a u))*P t + (b u-a u)*(P t-P u) by ring]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_mul, abs_of_pos (show 0 < P t from sourcePDF_pos _),
        abs_of_nonneg hs.1]
    have h1 := mul_le_mul hw (show P t ≤ 1 from density_unit _)
        (sourcePDF_pos _).le (by positivity)
    have h2 := mul_le_mul hs.2 he (abs_nonneg _) (by norm_num)
    linarith only [h1,h2]

variable {l : Bool} {y g G X Y : ℝ}

private theorem pdf_change {a b : ℝ} (hY : 56 ≤ |y|) (ha : |a| ≤ 38) (hb : |b| ≤ 38) :
        |phi (y-a) - phi (y-b)| ≤ 2*|y| * phi (|y|-38) * |a-b| := by
    let T := Icc (y-38) (y+38)
    have mem {v : ℝ} (h : |v| ≤ 38) : y-v ∈ T := by
        constructor <;> linarith only [(abs_le.mp h).1,(abs_le.mp h).2]
    have h (x : ℝ) (hx : x ∈ T) : ‖-x * phi x‖ ≤ 2*|y| * phi (|y|-38) := by
        have hl : |y-x| ≤ 38 := by
            rw [abs_le]
            constructor <;> linarith only [hx.1,hx.2]
        have hp : phi x ≤ phi (|y|-38) := phi_mono (by
            rw [abs_of_nonneg (by linarith : 0 ≤ |y|-38)]
            linarith only [hl,abs_sub_abs_le_abs_sub y x])
        have hq : |x| ≤ 2*|y| := by
            rw [abs_sub_comm] at hl
            linarith only [hl,abs_sub_abs_le_abs_sub x y,hY]
        rw [Real.norm_eq_abs, abs_mul, abs_neg, abs_of_pos (phi_pos _)]
        exact mul_le_mul hq hp (phi_pos _).le (by positivity)
    have hp := (convex_Icc (y-38) (y+38)).norm_image_sub_le_of_norm_hasDerivWithin_le
        (fun z _ => (phi_deriv z).hasDerivWithinAt) h (mem hb) (mem ha)
    rw [Real.norm_eq_abs, Real.norm_eq_abs, show y-a-(y-b) = -(a-b) by ring, abs_neg] at hp
    exact hp

private theorem small_density {v : ℝ} (hy : 56 ≤ |y|) (hv : |v| ≤ 38) :
        phi (y-v) ≤ 1e-70 := by
    have e : phi 18 ≤ 1e-70 := by
        rw [phi_exp 18]
        apply (mul_le_of_le_one_left (Real.exp_pos _).le (phi_unit _)).trans
        norm_num
        exp_bound
    exact (phi_mono (by rw [abs_of_pos (by norm_num : (0:ℝ) < 18)]
                        linarith only [abs_sub_abs_le_abs_sub y v,hy,hv] :
        |(18:ℝ)| ≤ |y-v|)).trans e

private theorem row_gap {α v w : ℝ} (ha : α = 1 ∨ α = -1)
        (hg : 0 ≤ α*(g-G)) (hG : |G| ≤ 3*|y|) (hw : |w| ≤ 39)
        (hy : 56 ≤ |y|) (hv : |v-w| ≤ 2*d)
        (hv' : |v-phaseAt t l| ≤ 38) (hw' : |w-phaseAt u l| ≤ 38)
        (hz : |(v-phaseAt t l)-(w-phaseAt u l)| ≤ d) :
        α * (row (y+mid t) g l v - row (y+mid u) G l w) ≤ 1e-68*|y|^2*d ∧
        |row (y+mid u) G l w| ≤ 4e-70 * |y| := by
    have hd := (abs_nonneg _).trans hz
    let p := orient l v
    let q := orient l w
    let a := p-mid t
    let b := q-mid u
    have shift (T : Edges) (v : ℝ) :
            orient l v-mid T = orient l (v-phaseAt T l) := by
        cases l <;> simp [phaseAt,orient]
        ring
    have h₁ : |a| ≤ 38 := by unfold a p; rwa [shift,orient_abs]
    have h₂ : |b| ≤ 38 := by unfold b q; rwa [shift,orient_abs]
    have h₃ : |a-b| ≤ d := by unfold a p b q; rwa [shift,shift,orient_sub,orient_abs]
    have h₄ : |p-q| ≤ 2*d := by unfold p q; rwa [orient_sub,orient_abs]
    have hk : |q-G| ≤ 4*|y| := by
        have hq : |q| ≤ 39 := by unfold q; rwa [orient_abs]
        linarith only [abs_sub q G, hq, hG, hy]
    have hf : |phi (y-a) - phi (y-b)| ≤ 2*|y| * 1e-70*d := by
        apply (pdf_change hy h₁ h₂).trans
        have hp := small_density (y := |y|) (v := 38) (by rwa [abs_abs]) (by norm_num)
        exact mul_le_mul (mul_le_mul_of_nonneg_left hp (by positivity)) h₃
            (abs_nonneg _) (by positivity)
    have he : |(p-q)*phi (y-a)+(q-G)*(phi (y-a)-phi (y-b))| ≤ 1e-68*|y|^2*d := by
        apply (abs_add_le _ _).trans
        rw [abs_mul, abs_mul, abs_of_pos (phi_pos _)]
        have h1 := mul_le_mul h₄ (small_density hy h₁) (phi_pos _).le (by positivity)
        have h2 := mul_le_mul hk hf (abs_nonneg _) (by positivity)
        linarith only [h1,h2,hd,mul_le_mul_of_nonneg_right
            (show 1 ≤ |y|^2 by nlinarith only [hy]) hd]
    have hn := mul_nonneg hg (phi_pos (y-a)).le
    change α * ((p-g)*phi (y+mid t-p) - (q-G)*phi (y+mid u-q)) ≤ _ ∧
        |(q-G)*phi (y+mid u-q)| ≤ _
    rw [show y+mid t-p = y-a by unfold a; ring, show y+mid u-q = y-b by unfold b; ring]
    constructor
    · rcases ha with rfl | rfl <;> linarith only [hn, (abs_le.mp he).1, (abs_le.mp he).2]
    rw [abs_mul, abs_of_pos (phi_pos _)]
    linarith only [mul_le_mul hk (small_density hy h₂) (phi_pos _).le (by positivity)]

include hd e in
theorem interior {α : ℝ} (ha : α = 1 ∨ α = -1) (hg : 0 ≤ α*(g-G))
        (hG : |G| ≤ 3*|y|) (hy : 56 ≤ |y|) :
        Panels s.model (sec s d) t u (y+mid t) (y+mid u) g G α (-α) 0
            (fun _ _ _ => 2e-66*|y|^2*d) := by
    intro a i r
    refine ⟨fun _ => 2e-66*|y|^2*d, integrable_const _, ?_, ?_⟩
    · filter_upwards [Shape.uniform_ae] with z h
      rintro _ ⟨v, w, hw, rfl⟩
      have h' := Ioo_subset_Icc_self h
      have hw' : |w-phaseAt u a| ≤ 38 := by
          have hs : |w-phaseAt u a-signal i 0 (coord i r z)| ≤ 1 :=
              hw.2.1.1.trans (raw_le_one 12 _)
          have hu := (abs_sub_abs_le_abs_sub _ _).trans hs
          linarith only [hu,signal_bound i (coord_mem i r h')]
      have hb : |phaseAt u a| ≤ 1 := by
          rw [phaseAt, orient_abs]
          exact e.right.2.1.trans (by norm_num)
      have hw₀ : |w| ≤ 39 := by linarith only [hw',hb,abs_sub_abs_le_abs_sub w (phaseAt u a)]
      have ht := weight_bound e.left.1 a i r z
      obtain ⟨h₀,hv⟩ := action_delta hd e hw
      obtain ⟨hr,hp⟩ := row_gap (l := a) ha hg hG hw₀ hy hv
          (action_bound hw h' (raw_le_one 12)) hw' h₀
      have ha' : |α| = 1 := by rcases ha with rfl | rfl <;> norm_num
      have h₁ := (mul_le_mul_of_nonneg_left hr ht.1).trans
          (mul_le_mul_of_nonneg_right ht.2 (by positivity))
      have h₂ : |α*share i*((wt t a i r z-wt u a i r z)*row (y+mid u) G a w)| ≤
              1 * (102*d * (4e-70*|y|)) := by
          have hk : |share i| ≤ 1 := by unfold share; split <;> norm_num
          rw [abs_mul, abs_mul, abs_mul, ha', one_mul]
          exact mul_le_mul hk (mul_le_mul (wt_delta hd e a i r h') hp (abs_nonneg _)
              (by positivity)) (by positivity) (by norm_num)
      simp only [weighted, dot, Pi.zero_apply, zero_mul, Finset.sum_const_zero, add_zero]
      linarith only [h₁, (abs_le.mp h₂).2, mul_nonneg (abs_nonneg y) hd.le,
          mul_le_mul_of_nonneg_right (show |y| ≤ |y|^2 by nlinarith only [hy]) hd.le]
    rw [setIntegral_const, smul_eq_mul, Real.volume_real_Ioc]
    norm_num

private theorem height_bound {x : ℝ} (hY : 56 ≤ Y) (hx : |x| ≤ Y+1)
        (hg : |g| ≤ 3*Y) : gap x + 1 ≤ 2*Y ∧ height x g + 1 ≤ 5*Y := by
    obtain ⟨hl, hu⟩ := abs_le.mp hx
    obtain ⟨ha, hb⟩ := abs_le.mp hg
    unfold height gap edge
    rcases le_total x 44.44 with h | h
    · rw [max_eq_left h]
      constructor
      · linarith
      rw [← le_sub_iff_add_le, abs_le]
      constructor <;> linarith
    rw [max_eq_right h]
    constructor
    · linarith
    rw [← le_sub_iff_add_le, abs_le]
    constructor <;> linarith

private theorem rate_limit (hY : 56 ≤ Y) (hG : |G| ≤ 3*Y) {z : ℝ}
        (hz : |z| ≤ Y+1) :
        obsSlope (-(Y+1)) (Y+1) G ≤ 10*Y^2 ∧ sensitivity z G ≤ 11*Y^2 := by
    have hn : 0 ≤ Y+1 := by linarith
    have l := height_bound hY (x := -(Y+1)) (by rw [abs_neg, abs_of_nonneg hn]) hG
    have r := height_bound hY (x := Y+1) (by rw [abs_of_nonneg hn]) hG
    have c := height_bound hY hz hG
    have bound (x w : ℝ) (ha : gap x + 1 ≤ 2*Y) (hb : w + 1 ≤ 5*Y) (hw : 0 ≤ w) :
            (gap x + 1)*(w+1) ≤ 10*Y^2 := by
        linarith only [mul_le_mul ha hb (by linarith) (by linarith)]
    have h₀ : 0 ≤ height z G := abs_nonneg _
    have h₁ : 0 ≤ height (-(Y+1)) G := abs_nonneg _
    have h₂ := gap_nonneg (-(Y+1))
    have h₃ := gap_nonneg z
    constructor
    · unfold obsSlope
      apply (mul_le_of_le_one_left (by positivity) (phi_unit _)).trans
      exact bound _ _ l.1 (by rw [← max_add_add_right]; exact max_le l.2 r.2)
          (le_max_of_le_left h₁)
    unfold sensitivity
    apply (mul_le_of_le_one_left (by positivity) (phi_unit _)).trans
    nlinarith only [hY, bound _ _ c.1 c.2 h₀]

private def price (i : Bool) (Y X g Z G d α : ℝ) :=
    rayChange i (-(Y+1)) (Y+1) X g Z G α +
        |-α| * (sensitivity (orient i Z) (orient i G) * (d * survival 40.312))

private theorem price_bound {α Z : ℝ} (i : Bool) (hY : 56 ≤ Y)
        (hs : α = 1 ∨ α = -1) (he : α*(g-G) = |g-G|) (hG : |G| ≤ 3*Y)
        (hz : |Z| ≤ Y+1) (hk : |X-Z| ≤ d) :
        price i Y X g Z G d α ≤
            1e-14*Y^2*d - 2.641706e-16*(|g-G| * lowerDensity (orient i X)) := by
    have hn := (abs_nonneg _).trans hk
    have h₁ := rate_limit hY (G := orient i G) (z := orient i Z)
        (by rwa [orient_abs]) (by rwa [orient_abs])
    have ha : |α| = 1 := by rcases hs with rfl | rfl <;> norm_num
    have hr : α*(G-g) = -|g-G| := by linarith only [he]
    have h₂ : d * survival 40.312 ≤ d * 3.740548e-16 :=
        mul_le_mul_of_nonneg_left exterior_mass hn
    have h₃ := mul_le_mul h₁.1 hk (abs_nonneg _) (by positivity)
    have h₄ := mul_le_mul h₁.2 h₂ (mul_nonneg hn (survival_pos _).le) (by positivity)
    simp only [price, rayChange, hr, neg_neg, max_eq_right (neg_nonpos.mpr (abs_nonneg (g-G))),
        max_eq_left (abs_nonneg (g-G)), zero_mul, zero_add, abs_neg, ha, one_mul]
    linarith only [h₃,h₄,mul_nonneg (sq_nonneg Y) hn]

private theorem density_far (hY : 56 ≤ Y) (hx : Y-0.01 ≤ |X|) (hu : |X| ≤ Y+0.01) :
        phi (Y-44.4) ≤ lowerDensity (orient true X) + lowerDensity (orient false X) := by
    have one {x : ℝ} (hl : Y-0.01 ≤ x) (hr : x ≤ Y+0.01) :
            phi (Y-44.4) ≤ lowerDensity x := by
        apply phi_mono
        rw [abs_of_nonneg (by linarith : 0 ≤ Y-44.4), abs_of_nonneg (le_max_of_le_left
            (abs_nonneg _))]
        exact max_le (abs_le.mpr (by constructor <;> linarith))
            (abs_le.mpr (by constructor <;> linarith))
    change _ ≤ lowerDensity (-X) + lowerDensity X
    rcases le_total 0 X with h | h
    · rw [abs_of_nonneg h] at hx hu
      exact (one hx hu).trans (le_add_of_nonneg_left (phi_pos _).le)
    rw [abs_of_nonpos h] at hx hu
    exact (one hx hu).trans (le_add_of_nonneg_right (phi_pos _).le)

include hd e in
theorem receiver_gap (hY : 56 ≤ |y|) (h :
        Receivers s.model (sec s d) t u (obs t l y) (obs u l y) g G) :
        |g-G| * phi (|y|-44.4) ≤ 100*|y|^2*d := by
    let X := obs t l y
    let Z := obs u l y
    have near {T : Edges} (hT : Panel.Starting T) :
            |y|-0.01 ≤ |obs T l y| ∧ |obs T l y| ≤ |y|+0.01 := by
        have k := hT.2.1
        have e₁ := abs_add_le (orient l y) (mid T)
        have e₂ := abs_sub (orient l y + mid T) (mid T)
        rw [add_sub_cancel_right] at e₂
        rw [orient_abs] at e₁ e₂
        unfold obs
        constructor <;> linarith only [e₁,e₂,k]
    have hx : |X| ≤ |y|+1 := by unfold X; linarith only [(near e.left).2]
    have hz : |Z| ≤ |y|+1 := by unfold Z; linarith only [(near e.right).2]
    have hk : |X-Z| ≤ d := by
        unfold X Z obs
        rw [add_sub_add_left_eq_sub]
        exact mid_bound hd e
    have hG : |G| ≤ 3*|y| := by
        linarith only [hY, (near e.right).2, (h.growth e.left e.right).2]
    obtain ⟨α,ha,he⟩ : ∃ α : ℝ, (α = 1 ∨ α = -1) ∧ α*(g-G) = |g-G| := by
        rcases le_total 0 (g-G) with a | a
        · exact ⟨1, .inl rfl, by rw [one_mul, abs_of_nonneg a]⟩
        exact ⟨-1, .inr rfl, by rw [neg_one_mul, abs_of_nonpos a]⟩
    let q (i : Bool) := price i |y| X g Z G d α
    have ext : Exterior (sec s d) t u X Z g G α (-α) q := by
        intro i
        refine Or.inr ⟨rfl, coupled_change ?_ ?_ ?_⟩
        · exact ⟨(by norm_num : (40.312:ℝ) ≤ 40.3123).trans (e.left.2.2 i).1,
              (e.left.2.2 i).2.trans (by norm_num)⟩
        · exact abs_le.mp (by rwa [orient_abs])
        exact abs_le.mp (by rwa [orient_abs])
    have core := interior (y := orient l y) hd e ha (he.symm ▸ abs_nonneg _)
        (by rwa [orient_abs]) (by rwa [orient_abs])
    rw [orient_abs] at core
    have m := h α (-α) _ _ core ext
    norm_num [total, Index, Fintype.sum_bool, q] at m
    rw [← sq_abs y] at m
    have h₁ := price_bound true hY ha he hG hz hk
    have h₂ := price_bound false hY ha he hG hz hk
    have h₃ := mul_le_mul_of_nonneg_left
        (density_far hY (near e.left).1 (near e.left).2) (abs_nonneg (g-G))
    unfold X Z at *
    linarith only [m,h₁,h₂,h₃,mul_nonneg (sq_nonneg |y|) hd.le]

private theorem test_change {z Z a A D : ℝ} (i : Bool) (hY : 56 ≤ Y)
        (hz : |z| ≤ 2*Y) (ha : |a| ≤ 4*Y) (hA : |A| ≤ 4*Y)
        (hdz : |z-Z| ≤ D) (hda : |a-A| ≤ 2*D) :
        |Cal.test i z a - Cal.test i Z A| ≤ 80*Y^2*D := by
    have hD := (abs_nonneg _).trans hdz
    have hy : 0 ≤ Y := by linarith
    have hq : |a^2-A^2| ≤ 16*Y*D := by
        rw [sq_sub_sq, abs_mul]
        have hs : |a+A| ≤ 8*Y := by linarith only [abs_add_le a A, ha, hA]
        linarith only [mul_le_mul hda hs (abs_nonneg _) (by positivity)]
    have hj : D ≤ Y*D := le_mul_of_one_le_left hD (by linarith)
    have hk := mul_le_mul_of_nonneg_right (show Y ≤ Y^2 by nlinarith) hD
    cases i
    · simp only [Cal.test, Bool.false_eq_true, if_false]
      linarith only [hq,hk,hj,hD]
    simp only [Cal.test, if_true]
    rw [show z*a^2-2*a-(Z*A^2-2*A) = z*(a^2-A^2)+(z-Z)*A^2-2*(a-A) by ring]
    apply (abs_sub _ _).trans
    apply (add_le_add (abs_add_le _ _) le_rfl).trans
    rw [abs_mul, abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ)<2), abs_pow]
    have h₁ := mul_le_mul hz hq (abs_nonneg _) (by positivity)
    have h₂ := mul_le_mul hdz (pow_le_pow_left₀ (abs_nonneg _) hA 2) (sq_nonneg _) hD
    linarith only [h₁,h₂,hda,hk,hj,hD]

private theorem half_change {θ Θ v w : ℝ} (i : Bool) (hy : 56 ≤ |y|)
        (ha : |v-θ| ≤ 38) (hb : |w-Θ| ≤ 38) (hg : |g| ≤ 3*|y|) (hG : |G| ≤ 3*|y|)
        (ht : |θ| ≤ 1) (hu : |Θ| ≤ 1) (hv : |v-w| ≤ 2*d)
        (hz : |(v-θ)-(w-Θ)| ≤ d) :
        |Panel.half i θ v y g - Panel.half i Θ w y G| * phi y ≤
            100 * |y|^4 * (|g-G|+d) * phi (|y|-38) := by
    have hd := (abs_nonneg _).trans hz
    let D := |g-G|+d
    let z := y-(v-θ)
    let Z := y-(w-Θ)
    let p := phi (|y|-38)
    have hp : 0 < p := phi_pos _
    have h₁ : |z| ≤ 2*|y| := by unfold z; linarith only [abs_sub y (v-θ),ha,hy]
    have h₂ : |Z| ≤ 2*|y| := by unfold Z; linarith only [abs_sub y (w-Θ),hb,hy]
    have h₃ : |g-v| ≤ 4*|y| := by
        linarith only [abs_sub g v,hg,abs_sub_abs_le_abs_sub v θ,ha,ht,hy]
    have h₄ : |G-w| ≤ 4*|y| := by
        linarith only [abs_sub G w,hG,abs_sub_abs_le_abs_sub w Θ,hb,hu,hy]
    have h₅ : |z-Z| ≤ D := by
        rw [show z-Z = -((v-θ)-(w-Θ)) by unfold z Z; ring, abs_neg]
        exact hz.trans (le_add_of_nonneg_left (abs_nonneg _))
    have h₆ : |g-v-(G-w)| ≤ 2*D := by
        rw [show g-v-(G-w) = g-G-(v-w) by ring]
        unfold D
        linarith only [abs_sub (g-G) (v-w),hv,abs_nonneg (g-G)]
    have hq : phi z ≤ p := phi_mono (by
        rw [abs_of_nonneg (by linarith : 0 ≤ |y|-38)]
        unfold z
        linarith only [abs_sub_abs_le_abs_sub y (v-θ),ha])
    have he := test_change i hy h₁ h₃ h₄ h₅ h₆
    have ht' := test_bound i hy h₂ h₄
    have hz' : |phi z - phi Z| ≤ 2*|y| * p * D :=
        (pdf_change hy ha hb).trans (mul_le_mul_of_nonneg_left
            (hz.trans (le_add_of_nonneg_left (abs_nonneg _))) (by positivity))
    let P := Cal.test i z (g-v)
    let Q := Cal.test i Z (G-w)
    have eq : (Panel.half i θ v y g - Panel.half i Θ w y G) * phi y =
            ((P-Q)*phi z + Q*(phi z-phi Z))/2 := by
        unfold Panel.half P Q z Z
        rw [phi_tilt (v-θ), phi_tilt (w-Θ)]
        ring
    rw [← abs_of_pos (phi_pos y), ← abs_mul, eq, abs_div,
        abs_of_pos (by norm_num : (0:ℝ)<2)]
    apply (div_le_iff₀ (by norm_num : (0:ℝ)<2)).mpr
    apply (abs_add_le _ _).trans
    rw [abs_mul, abs_mul, abs_of_pos (phi_pos _)]
    have h₇ := mul_le_mul he hq (phi_pos _).le (by unfold D; positivity)
    have h₈ := mul_le_mul ht' hz' (abs_nonneg _) (by positivity)
    have h₉ := mul_le_mul_of_nonneg_right
        (pow_le_pow_right₀ (by linarith : 1 ≤ |y|) (by decide : 2 ≤ 4))
        (show 0 ≤ D*p by unfold D; positivity)
    change _ ≤ 100*|y|^4*D*p*2
    unfold P Q
    linarith only [h₇,h₈,h₉,mul_nonneg (sq_nonneg |y|) (show 0 ≤ D*p by unfold D; positivity)]

include hd in
private theorem scale (hy : 56 < |y|) (h : |g-G| * phi (|y|-44.4) ≤ 100*|y|^2*d) :
        200*|y|^4*(|g-G|+d)*phi (|y|-38) ≤ tail 56 (2e-26*d) y := by
    let z := |y|-56
    have hz : 0 ≤ z := sub_nonneg.mpr hy.le
    have hn : |y| ≤ 56*Real.exp (z/2) := by
        have e := Real.add_one_le_exp (z/2)
        unfold z at *
        linarith only [e,hz]
    have hp : (|g-G|+d) * phi (|y|-44.4) ≤ 200*|y|^2*d := by
        have h₁ := mul_le_mul_of_nonneg_left (phi_unit (|y|-44.4)) hd.le
        have h₂ := mul_le_mul_of_nonneg_right
            (show 1 ≤ |y|^2 by nlinarith only [hy]) hd.le
        linarith only [h,h₁,h₂,hd]
    have ratio : phi (|y|-38) ≤ phi (|y|-44.4) * (1e-41 * Real.exp (-6.4*z)) := by
        rw [phi_exp (|y|-38), phi_exp (|y|-44.4), mul_assoc]
        apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
        refine le_trans ?_ (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
            (show Real.exp (-94.7) ≤ 1e-41 by exp_bound) (Real.exp_pos _).le) (Real.exp_pos _).le)
        rw [← Real.exp_add, ← Real.exp_add]
        apply Real.exp_le_exp.mpr
        unfold z
        linarith only [sq_nonneg |y|]
    have hb := (mul_le_mul_of_nonneg_left ratio
        (show 0 ≤ |g-G|+d by positivity))
    rw [← mul_assoc (|g-G|+d)] at hb
    have hc := hb.trans (mul_le_mul_of_nonneg_right hp (by positivity))
    rw [tail, indicator_of_mem (show |y| ∈ Ioi (56:ℝ) from hy),
        mul_assoc (2e-26*d:ℝ), ← Real.exp_add, mul_assoc]
    calc
        _ ≤ 200 * |y|^4 * (200*|y|^2*d * (1e-41*Real.exp (-6.4*z))) :=
            mul_le_mul_of_nonneg_left hc (by positivity)
        _ = |y|^6 * (4e-37*d*Real.exp (-6.4*z)) := by ring
        _ ≤ (56*Real.exp (z/2))^6 * (4e-37*d*Real.exp (-6.4*z)) :=
            mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) hn 6) (by positivity)
        _ = (56^6 * 4e-37*d)*Real.exp (6*(z/2) + -6.4*z) := by
            rw [Real.exp_add, show (6:ℝ)*(z/2) = ((6:ℕ):ℝ)*(z/2) by norm_num, Real.exp_nat_mul]
            ring
        _ ≤ _ := mul_le_mul (by linarith only [hd])
            (Real.exp_le_exp.mpr (by unfold z at *; linarith only [hz]))
            (Real.exp_pos _).le (by positivity)

include hd e in
private theorem score_change {a : Site} {v w : Pair} (hs : a.Valid)
        (hv : sitePair s.model (sec s d) t u l a v w) (hy : 56 < |y|)
        (h : Receivers s.model (sec s d) t u (obs t l y) (obs u l y) g G) :
        |score t l a v y g - score u l a w y G| ≤ tail 56 (2e-26*d) y / phi y := by
    have phase {T : Edges} (ht : Panel.Starting T) : |phaseAt T l| ≤ 1 := by
        rw [phaseAt, orient_abs]
        exact ht.2.1.trans (by norm_num)
    have growth {T : Edges} {x : ℝ} (ht : Panel.Starting T)
            (hx : |x| < 2*|obs T l y|+46) : |orient l x| ≤ 3*|y| := by
        have h₁ := abs_add_le (orient l y) (mid T)
        rw [orient_abs] at h₁ ⊢
        unfold obs at hx
        linarith only [hx,h₁,ht.2.1,hy]
    obtain ⟨hg,hG⟩ := h.growth e.left e.right
    have hm := scale hd hy (receiver_gap hd e hy.le h)
    have bound {i : Index} {r : Bool} {z : ℝ} {v w : Pair} (first : Bool)
            (p : allowed s.model (sec s d) t u l (.face i r z) v w) (hz : z ∈ Icc (0:ℝ) 1) :
            |Panel.half first (phaseAt t l) v.1 y (orient l g) -
                Panel.half first (phaseAt u l) w.1 y (orient l G)| ≤
            tail 56 (2e-26*d) y / phi y / 2 := by
        have hb : |w.1-phaseAt u l| ≤ 38 := by
            have he : |w.1-phaseAt u l-signal i 0 (coord i r z)| ≤ 1 :=
                p.2.1.1.trans (raw_le_one 12 _)
            have hu := (abs_sub_abs_le_abs_sub _ _).trans he
            linarith only [hu,signal_bound i (coord_mem i r hz)]
        obtain ⟨hz',hv'⟩ := action_delta hd e p
        have k := half_change first hy.le (action_bound p hz (raw_le_one 12)) hb
            (growth e.left hg) (growth e.right hG) (phase e.left) (phase e.right) hv' hz'
        rw [orient_sub,orient_abs] at k
        rw [le_div_iff₀ (by norm_num : (0:ℝ)<2), le_div_iff₀ (phi_pos _)]
        linarith only [k,hm]
    cases a with
    | face i r z =>
        have ha := bound true hv.1 hs
        change |Panel.half true _ _ _ _ - Panel.half true _ _ _ _| ≤ _
        exact ha.trans (by linarith only [ha, abs_nonneg (Panel.half true (phaseAt t l) v.1 y
            (orient l g) - Panel.half true (phaseAt u l) w.1 y (orient l G))])
    | seam j =>
        have h₁ := bound false hv.2.1 (by norm_num)
        have h₂ := bound false hv.2.2 (by norm_num)
        rw [score,score, sub_sub_sub_comm]
        exact (abs_sub _ _).trans ((add_le_add h₁ h₂).trans (by linarith))

include hd in
theorem complete (h : CompactBounds s.model (sec s d) (R.times d) 56 (2e-26*d)) :
        Bounds s.model (sec s d) (R.times d) := by
    apply of_compact (by norm_num) (by positivity) h
    intro t u he l a v w hs hv y hy g G h
    exact score_change hd he hs hv hy h

end Secant

/-- The last six passes share the final price vector and have a narrower
input box than pass five. Thus only six absolute estimates are needed. -/
theorem steps_of_bounds
        (h : ∀ j : Fin 12, j.val < 6 →
            CompactBounds s.model (absolute (s.boxes j.castSucc)) (s.rates j) 56 1e-60) :
        ∀ j : Fin 12, RowTests s.model (absolute (s.boxes j.castSucc)) (s.rates j) := by
    have full (j : Fin 12) (hj : j.val < 6) :=
        absolute_of_compact (raw_le_one j.castSucc) (h j hj)
    intro j
    by_cases hj : j.val < 6
    · exact rows_of_bounds (full j hj)
    have last := rows_of_bounds (last_box.restrict (full 5 (by decide)))
    fin_cases j <;> first | exact last | exact False.elim (hj (by decide))

theorem secant_of_bounds
        (h : ∀ t, 0 < t → CompactBounds s.model (sec s t) (R.times t) 56 (2e-26*t)) :
        ∀ t, 0 < t → RowTests s.model (sec s t) (R.times t) :=
    fun t ht => rows_of_bounds (Secant.complete ht (h t ht))

end
end Witsenhausen.Anchor.Discharge.CoreStepsCert

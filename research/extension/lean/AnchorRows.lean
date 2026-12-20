import AnchorSeparation

/-! Normalization of the physical secants by the tail supremum. Each row
orders the two solutions by its own outgoing actions. -/

open MeasureTheory ProbabilityTheory Set

namespace Witsenhausen.Anchor

open Parameters CentralNorm Tail

noncomputable section

/-- The analytic secant estimates before the eliminations in Audit.lean.
The signed cut difference and the unsigned shape are fixed by the policies. -/
structure Secants (u w y S : ℝ) where
    prev : ℝ
    C : ℝ
    d : ℝ
    D : ℝ
    P : ℝ
    Δ : ℝ
    Pavg : ℝ
    c₁ : ℝ
    c₂ : ℝ
    t₁ : ℝ
    t₂ : ℝ
    d₁ : ℝ
    d₂ : ℝ
    ec : ℝ
    eD : ℝ
    em : ℝ
    F : ℝ
    ω : ℝ
    dω : ℝ
    r : ℝ
    A : ℝ
    E : ℝ
    p : ℝ
    e : ℝ
    z : ℝ
    a : ℝ
    b : ℝ
    Q : ℝ
    K : ℝ
    previous : |prev| ≤ 1/24
    gap : 8.4 ≤ d
    logMean : d ≤ D
    arithmetic : d ≤ Δ
    crossing : 2.54 ≤ (c₁+c₂)/2
    mean : d₁+d₂ = 2*Δ
    sum_nonneg : 0 ≤ t₁+t₂
    first : t₁ ≤ 0.60*(d₁-c₁)
    second : t₂ ≤ 0.60*(d₂-c₂)
    first_linear : t₁ ≤ 0.684*d₁-1.315*c₁
    second_linear : t₂ ≤ 0.684*d₂-1.315*c₂
    motion : |(1-(c₁+c₂)/(d₁+d₂))*u-(t₁+t₂)/(d₁+d₂)*w-C| ≤ 0.089+0.006*|C|
    likelihood : (0.08*0.41-0.058/8.4)*D ≤ P ∧ P ≤ (0.08*0.55+0.0014/8.4)*D
    average : |Pavg| ≤ (0.08*0.55+0.0014/8.4)*Δ
    cross_error : ec ≤ 0.03
    gap_error : -0.01 ≤ eD ∧ eD ≤ 0.47
    force : |F| ≤ 0.073
    log : (0.08*(u-w)+F)/P = 2*(u-prev)/D-(c₁+c₂)/2*C+ec*C+eD*(u-prev)/D+em
    mass : |em| ≤ 6.1*(0.75+0.07*|C|)/d^2
    ratio : -0.004 ≤ ω ∧ ω ≤ 0.44
    change : |dω| ≤ 0.17*|d*C|/8.4 + 0.19*(25/24)/8.4 + 4.4*profiles (d*C)/8.4^2
    local_error : |A| ≤ 0.0017
    remote_error : |E| ≤ 0.004
    risk : r = A + E + Pavg*dω + ω*(0.08*(u-w)+F)
    shift : 0.41 ≤ p ∧ p ≤ 0.55
    width : 0 ≤ e ∧ e ≤ 0.054
    tie : |Δ*((1-e)*w-p*u) - r/0.08| ≤ 0.147*Δ
    span : z ≤ y/23
    weight : 0 ≤ Q
    short : y ≤ 8 → a ≤ 0.151*z ∧ b ≤ 0.30*z ∧ Q ≤ 0.24*y ∧ K ≤ strength (d*C)*z
    long : 8 ≤ y → a+b ≤ 0.10+0.20+0.073 ∧ Q ≤ 1 ∧ K ≤ 0.21*strength (d*C)
    shape : 1.85*S ≤ a+b+|0.08*(u-w)+F| * Q+K

theorem Secants.row {u w y S : ℝ} (s : Secants u w y S) (hu : 0 ≤ u ∧ u ≤ 1)
        (hw : |w| ≤ 1) (hy : 0 < y) : Nonempty (Tail.Row u w (S/(0.04*min y 8))) :=
    Audit.row_of_secants u w s.prev s.C s.d s.D s.P s.Δ s.Pavg s.c₁ s.c₂ s.t₁ s.t₂ s.d₁
        s.d₂ s.ec s.eD s.em s.F s.ω s.dω s.r s.A s.E s.p s.e y s.z s.a s.b s.Q s.K S
        hu hw s.previous s.gap s.logMean s.arithmetic s.crossing s.mean s.sum_nonneg
        s.first s.second s.first_linear s.second_linear s.motion s.likelihood s.average
        s.cross_error s.gap_error s.force s.log s.mass s.ratio s.change s.local_error
        s.remote_error s.risk s.shift s.width s.tie hy s.span s.weight s.short s.long s.shape

namespace Distance

variable {p q : Policy} {a b : Chart}

def u (p : Policy) (a : Chart) (q : Policy) (b : Chart) (i : Point) :=
    jumpTerm p a q b i / dist p a q b

def w (p : Policy) (a : Chart) (q : Policy) (b : Chart) (i : Point) :=
    let y := cutTerm a b i / dist p a q b
    if action q b i ≤ action p a i then y else -y

def s (p : Policy) (a : Chart) (q : Policy) (b : Chart) (i : Point) :=
    let x := clip a b i
    |displacement p a i.l i.n x - displacement q b i.l i.n x| / (24^i.n * dist p a q b)

def normalized (p : Policy) (a : Chart) (q : Policy) (b : Chart) (i : Point) :=
    s p a q b i / (0.04 * min (clip a b i) 8)

theorem abs_w (i : Point) (h : 0 < dist p a q b) :
        |w p a q b i| = |cutTerm a b i| / dist p a q b := by
    unfold w
    dsimp only
    split <;> simp only [abs_neg, abs_div, abs_of_pos h]

theorem row_bounds (r : Root p a) (t : Root q b) (i : Point) (h : 0 < dist p a q b) :
        (0 ≤ u p a q b i ∧ u p a q b i ≤ 1) ∧ |w p a q b i| ≤ 1 := by
    have k := le_dist r t i
    rw [term, max_le_iff, max_le_iff] at k
    rw [u, abs_w i h, div_le_iff₀ h, div_le_iff₀ h, one_mul]
    exact ⟨⟨by unfold jumpTerm; positivity, k.1⟩, k.2.1⟩

theorem identity (i : Point) (h : 0 < dist p a q b) :
        dist p a q b * max (u p a q b i) (max |w p a q b i| (normalized p a q b i)) =
            term p a q b i := by
    rw [u, abs_w i h, mul_max_of_nonneg _ _ h.le, mul_max_of_nonneg _ _ h.le,
        mul_div_cancel₀ _ h.ne', mul_div_cancel₀ _ h.ne', term]
    congr 2
    unfold normalized s shapeTerm
    dsimp only
    rw [← mul_div_assoc, ← div_div _ (24^i.n) (dist p a q b), mul_div_cancel₀ _ h.ne',
        div_right_comm]

theorem top (r : Root p a) (t : Root q b) (h : 0 < dist p a q b) :
        IsLUB (range fun i => dist p a q b *
            max (u p a q b i) (max |w p a q b i| (normalized p a q b i))) (dist p a q b) := by
    simp only [identity _ h]
    exact supremum r t

end Distance

open Distance

variable {p q : Policy} {a b : Chart} {book : Scores}

def BaseInput (p : Policy) (a : Chart) : Prop :=
    ∀ l, |a.y l - 31.9720972| < 0.00004 ∧ |a.h l - 40.372| < 0.060 ∧
        |after p l (a.h l) - 44.575| ≤ 0.134 ∧
        |after p l (a.y l) - 35.877725291343689| < 0.00012

def CostChange (p : Policy) (a : Chart) (q : Policy) (b : Chart) : Prop :=
    |(cost p).toReal - (cost q).toReal| ≤ 0.01 * dist p a q b

structure StageG : Prop where
    refineTail : ∀ p a, Regular p → Located p a.toSix → Chain p a → Shrunk p a →
        BaseInput p a → ∀ l n, Geometry p l (a.prev l n) (a.cut l n) (a.cut l (n+1))
    envelope : ∀ p a q b, Root p a → Root q b → 0 < dist p a q b →
        BLBound p a q b (2.68 * dist p a q b)
    costChange : ∀ p a q b, Root p a → Root q b → 0 < dist p a q b →
        Comparison p a q b (2.68 * dist p a q b) → CostChange p a q b
    secants : ∀ p a q b, Root p a → Root q b → 0 < dist p a q b →
        Comparison p a q b (2.68 * dist p a q b) → CostChange p a q b →
        ∀ i, Nonempty (Secants (u p a q b i) (w p a q b i) (clip a b i) (s p a q b i))

theorem first_tie_budget :
        ((0.2 : ℝ) + 0.01/0.08)/8.4 < 0.04 ∧ (0.04 : ℝ) < 0.147 ∧
        (0.08 : ℝ)/1.85 < 1/23 ∧ (0.041 : ℝ) < 1/23 := by norm_num

theorem StageG.include (g : StageG) (f : StageF) (hp : Regular p)
        {side : Bool → ℝ} (h : Calibrated p a side) : Root p a := by
    have out := h.outgoing (f.outgoing p a side hp h)
    have k := f.shrink p a side hp h out (h.sharp.motion h.cap)
        (h.sharp.available h.cap).2.2.2
    exact ⟨hp.toStationary, k.core, h.chain.fifth, fun l n => (h.chain.step l n).density,
        g.refineTail p a hp h.located h.chain k k.base_input⟩

theorem StageG.rows (g : StageG) (f : StageF) (r : Root p a) (t : Root q b)
        (hd : 0 < dist p a q b) (i : Point) :
        Nonempty (Tail.Row (u p a q b i) (w p a q b i) (normalized p a q b i)) := by
    have bl := g.envelope p a q b r t hd
    have core := f.compare r t (by positivity) bl
    obtain ⟨row⟩ := g.secants p a q b r t hd core (g.costChange p a q b r t hd core) i
    obtain ⟨hu,hw⟩ := row_bounds r t i hd
    exact row.row hu hw (clip_pos r t i)

/-- The auxiliary chart contains bookkeeping choices that are not controller
coordinates. Select one witness for each policy in the stationary region. -/
def InRegion (p : Policy) := ∃ a, Root p a

def chartOf (r : Subtype InRegion) : Chart := Classical.choose r.property

theorem rootOf (r : Subtype InRegion) : Root r.val (chartOf r) :=
    Classical.choose_spec r.property

theorem unique_root (f : StageF) (g : StageG) (hp : InRegion p) (hq : InRegion q) : p = q := by
    let δ := fun r t : Subtype InRegion => dist r.val (chartOf r) t.val (chartOf t)
    have sep : ∀ r t : Subtype InRegion, True → True → r ≠ t → 0 < δ r t := by
        intro r t _ _ ne
        exact separation f (rootOf r) (rootOf t) (fun k => ne (Subtype.ext k))
    have k := Tail.unique_of_rows (ι := Point) (fun _ => True) δ sep
        (fun r t _ _ hd => ⟨_, _, _, g.rows f (rootOf r) (rootOf t) hd,
            Distance.top (rootOf r) (rootOf t) hd⟩) ⟨p,hp⟩ ⟨q,hq⟩ trivial trivial
    exact congrArg Subtype.val k

structure ThroughG (book : Scores) : Prop where
    A : StageA
    B : StageB
    C : StageC book
    cells : SixChecks book
    D : StageD
    E : StageE
    F : StageF
    G : StageG

theorem ThroughG.locate (h : ThroughG book) (hp : Minimizes p) :
        ∃ q, Regular q ∧ Agrees p q ∧ ∃ a, Root q a := by
    obtain ⟨r, hr, he, e, rank⟩ := through_C h.A h.B h.C h.cells hp
    have cap := h.A.trial.real_bound hr.minimum
    obtain ⟨v, hv⟩ := h.D.locate hr rank cap
    obtain ⟨z, side, hz⟩ := h.E.apply hr hv cap
    exact ⟨r, hr, he, z, h.G.include h.F hr hz⟩

theorem ThroughG.unique (h : ThroughG book) : UniqueAE := by
    intro p q hp hq
    obtain ⟨r, _, pr, ru⟩ := h.locate hp
    obtain ⟨t, _, qt, tu⟩ := h.locate hq
    have e := unique_root h.F h.G ru tu
    subst t
    exact pr.trans qt.symm

theorem global_solution (h : ThroughG book) : GlobalSolution :=
    unique_odd h.A.attained h.unique

end

end Witsenhausen.Anchor

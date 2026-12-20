import AnchorRankStart

/-! Physical velocities and centered coordinates. A difference can be
taken from the reference, or between two actual solutions. The endpoint
component at index five has no associated tie equation. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Panel

open Reference CentralNorm

def diff (two : Bool) (v w : ℝ) := if two then v-w else v

def shifts (two : Bool) (t u : Edges) : Edges :=
    fun l i => diff two (t l i-base i) (u l i-base i)

def move (D : Edges) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    let a := low D l i
    let b := D l i
    let k := if i = 0 then (a+b)/2 else a
    if r then mix k b z else mix a k z

def slope (i : Index) (x : ℝ) := deriv (signal i 0) x

def displacement (t : Edges) (l : Bool) (s : Site) (v : Pair) :=
    match s with
    | .face i r z => error t l i r z v.1
    | .seam j => t l j.castSucc - base j.castSucc

def conversion (D : Edges) (l : Bool) (s : Site) :=
    match s with
    | .face i r z => phaseAt D l - slope i (coord i r z) * move D l i r z
    | .seam _ => 0

def physical (t : Edges) (l : Bool) (s : Site) (v : Pair) :=
    match s with
    | .face i r z => v.1 - signal i 0 (coord i r z) -
        slope i (coord i r z) * (point t l i r z - coord i r z)
    | .seam j => t l j.castSucc - base j.castSucc

def diag : Site → ℝ
  | .face i r z => 0.04/slope i (coord i r z)
  | .seam j => 0.04 * (signal j.succ 0 (prev j.succ 0) -
        signal j.castSucc 0 (base j.castSucc))

theorem mid_shifts (two : Bool) (t u : Edges) :
        mid (shifts two t u) = diff two (mid t) (mid u) := by
    cases two <;> simp only [mid,shifts,diff,Bool.false_eq_true,if_false,if_true] <;> ring

theorem phase_shifts (two : Bool) (t u : Edges) (l : Bool) :
        phaseAt (shifts two t u) l = diff two (phaseAt t l) (phaseAt u l) := by
    cases l <;> cases two <;> simp [phaseAt,orient,mid_shifts,diff]
    ring

theorem low_shifts (two : Bool) (t u : Edges) (l : Bool) (i : Index) :
        low (shifts two t u) l i = diff two (low t l i-prev i 0) (low u l i-prev i 0) := by
    by_cases e : i = 0
    · cases two <;> simp [low,e,shifts,prev,cut_zero,diff] <;> ring
    simp [low,shifts,prev,e,cut_zero]

theorem movement (two : Bool) (t u : Edges) (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        move (shifts two t u) l i r z =
        diff two (point t l i r z - coord i r z) (point u l i r z - coord i r z) := by
    simp only [move,low_shifts,point,coord,pos,start,stop,splitAt]
    by_cases e : i = 0 <;> cases two <;> cases r <;>
        simp only [e,mix,shifts,diff,Bool.false_eq_true,if_false,if_true] <;> ring

theorem velocity_eq (two : Bool) (t u : Edges) (l : Bool) (s : Site) (v w : Pair) :
        diff two (physical t l s v) (physical u l s w) =
        diff two (displacement t l s v) (displacement u l s w) +
            conversion (shifts two t u) l s := by
    cases s with
    | seam => simp [displacement,physical,conversion]
    | face =>
        simp only [displacement,physical,error,conversion,movement,phase_shifts]
        cases two <;> simp [diff] <;> ring

abbrev Degree := Fin 36
abbrev Feature := Bool × ((Index × Degree) ⊕ Fin 5)
abbrev Moments := Bool → Index → Bool → Degree → ℝ

def basis (i : Index) (x : ℝ) (k : Degree) :=
    (signal i 0 x - center i)^k.val

def refWeight (i : Index) (r : Bool) (z : ℝ) :=
    (if i = 0 then 1/2 else 1)*jac i r (prev i 0) (base i) z

def localMoment (i : Index) (r : Bool) (z : ℝ) (k : Degree) :=
    refWeight i r z * basis i (coord i r z) k

def columns (D : Edges) (M : Moments) : Feature → ℝ
  | (l,.inl (i,k)) => M l i false k + M l i true k
  | (l,.inr j) => sourcePDF (base j.castSucc) * D l j.castSucc

structure Model where
    gram : Feature → Feature → ℝ
    direction : Index → Degree → ℝ
    tiltCuts : Fin 5 → ℝ
    tangent : Inner → ℝ

namespace Model

variable (K : Model)

def field (D : Edges) (M : Moments) (j : Feature) :=
    ∑ k, K.gram j k * columns D M k

def response (D : Edges) (M : Moments) (l : Bool) : Site → ℝ
  | .face i r z => ∑ k, basis i (coord i r z) k * K.field D M (l,.inl (i,k))
  | .seam j => K.field D M (l,.inr j)

def applied (D : Edges) (M : Moments) (l : Bool) (s : Site) (w : ℝ) :=
    diag s * w - K.response D M l s

def tangentCut : Edges := fun l i =>
    orient l (Fin.lastCases 0 (fun j => K.tiltCuts j) i)

def axis : Site → ℝ
  | .face i r z =>
      let x := coord i r z
      (∑ k, basis i x k * K.direction i k) / diag (.face i r z) -
          1 + slope i x * move K.tangentCut false i r z
  | .seam j => K.tiltCuts j

structure Checked : Prop where
    scale : K.tiltCuts 0 = 1
    positive : ∀ s, s.Valid → 0 < diag s
    bounded : ∀ s, s.Valid → |K.axis s| ≤ K.tangent s.row
    nonneg : ∀ i, 0 ≤ K.tangent i
    total : ∀ i, weight i.castSucc + weight 16*K.tangent i ≤ net i

end Model

end Panel

namespace Panel

open Reference CentralNorm

/-! Pointwise bounds used for both passes through the finite matrix.
Each displacement is bounded in raw coordinates and after subtracting
the signed midpoint times the same reference tangent. -/

structure Box where
    raw : Inner → ℝ
    off : Inner → ℝ
    angle : ℝ
    edge : ℝ

def Box.at (B : Box) (K : Model) (D : Edges) (l : Bool) (s : Site) (x : ℝ) :=
    |x| ≤ B.raw s.row ∧ |x - phaseAt D l * K.axis s| ≤ B.off s.row

def Box.onEdges (B : Box) (D : Edges) :=
    |mid D| ≤ B.angle ∧ ∀ l, |D l 5| ≤ B.edge

def relative (t : Edges) : Edges := fun l i => t l i - base i

theorem relative_mid (t : Edges) : mid (relative t) = mid t := by
    unfold relative mid
    ring

theorem relative_phase (t : Edges) (l : Bool) : phaseAt (relative t) l = phaseAt t l := by
    simp only [phaseAt,relative_mid]

structure Request where
    two : Bool
    here : Box
    delta : Box
    ext : ℝ

def delta (two : Bool) (t u : Edges) (l : Bool) (s : Site) (v w : Pair) :=
    diff two (displacement t l s v) (displacement u l s w)

def speeds (two : Bool) (t u : Edges) (l : Bool) (s : Site) (v w : Pair) :=
    diff two (physical t l s v) (physical u l s w)

def allowed (K : Model) (b : Request) (t u : Edges) (l : Bool)
        (s : Site) (v w : Pair) : Prop :=
    b.here.at K (relative t) l s (displacement t l s v) ∧
    b.here.at K (relative u) l s (displacement u l s w) ∧
    b.delta.at K (shifts b.two t u) l s (delta b.two t u l s v w)

def sitePair (K : Model) (b : Request) (t u : Edges) (l : Bool)
        (s : Site) (v w : Pair) : Prop :=
    allowed K b t u l s v w ∧ match s with
    | .face .. => True
    | .seam j =>
        allowed K b t u l (.face j.castSucc true 1) (v.1,0) (w.1,0) ∧
        allowed K b t u l (.face j.succ false 0) (v.2,0) (w.2,0)

structure Endpoints (K : Model) (b : Request) (t u : Edges) : Prop where
    left : Starting t
    right : Starting u
    bounds : b.here.onEdges (relative t) ∧ b.here.onEdges (relative u)
    step : b.delta.onEdges (shifts b.two t u)
    cuts : ∀ l j, allowed K b t u l (.seam j) (0,0) (0,0)

def coordValue (p : Policy) (a : Chart) (l : Bool) (s : Site) :=
    displacement a.atCut l s (atSite p a l s)

def vDiff (two : Bool) (p : Policy) (a : Chart) (q : Policy) (c : Chart)
        (l : Bool) (s : Site) :=
    diff two (coordValue p a l s) (coordValue q c l s)

structure Encloses (K : Model) (B : Box) (p : Policy) (a : Chart) : Prop where
    ends : B.onEdges (relative a.atCut)
    sites : ∀ l s, s.Valid → B.at K (relative a.atCut) l s (coordValue p a l s)

structure Actual (K : Model) (b : Request) (p : Policy) (a : Chart) (q : Policy)
        (c : Chart) : Prop where
    first : Ready p a
    second : Ready q c
    edges : Endpoints K b a.atCut c.atCut
    pointwise : ∀ l s, s.Valid →
        allowed K b a.atCut c.atCut l s (atSite p a l s) (atSite q c l s)
    laws : b.two = true → BLBound p a q c b.ext

variable {K : Model} {b : Request} {p q : Policy} {a c : Chart}

theorem Basic.order {t : Edges} (h : Basic t) (l : Bool) (i : Index) : low t l i < t l i :=
    (h.valid l i).1.trans (h.valid l i).2

theorem to_end (i : Index) (u v : ℝ) : pos i true u v 1 = v := by
    simp [pos,mix,stop]

theorem to_start (i : Index) (u v : ℝ) : pos i false u v 0 = u := by
    simp [pos,mix,start]

theorem lastValue (m : Ready p a) (l : Bool) (i : Index) :
        sample p a l i true 1 = before p l (a.atCut l i) := by
    rw [sample,point,to_end,trace,
        if_neg (show a.atCut l i ≠ a.atPrev l i from (m.basic.order l i).ne'),if_pos rfl]

theorem firstValue (p : Policy) (a : Chart) (l : Bool) (i : Index) :
        sample p a l i false 0 = after p l (a.atPrev l i) := by
    rw [sample,point,to_start,trace,if_pos (show low a.atCut l i = a.atPrev l i from rfl)]

theorem prev_succ (t : Edges) (l : Bool) (i : Fin 5) : low t l i.succ = t l i.castSucc := by
    fin_cases i <;> rfl

theorem Actual.site (h : Actual K b p a q c) (l : Bool) (s : Site) (k : s.Valid) :
        sitePair K b a.atCut c.atCut l s (atSite p a l s) (atSite q c l s) := by
    refine ⟨h.pointwise l s k,?_⟩
    cases s with
    | face => trivial
    | seam j =>
        have a₁ := h.pointwise l (.face j.castSucc true 1) (right_mem_Icc.mpr zero_le_one)
        have a₂ := h.pointwise l (.face j.succ false 0) (left_mem_Icc.mpr zero_le_one)
        simp only [atSite,lastValue h.first,lastValue h.second] at a₁
        have m (d : Chart) : d.atPrev l j.succ = d.atCut l j.castSucc := prev_succ d.atCut l j
        simp only [atSite,firstValue,m] at a₂
        exact ⟨a₁,a₂⟩

theorem Actual.make (f : Ready p a) (g : Ready q c) (u : Encloses K b.here p a)
        (v : Encloses K b.here q c) (e : b.delta.onEdges (shifts b.two a.atCut c.atCut))
        (r : ∀ l s, s.Valid → b.delta.at K (shifts b.two a.atCut c.atCut)
            l s (vDiff b.two p a q c l s))
        (x : |mid a.atCut| ≤ 0.000002326) (y : |mid c.atCut| ≤ 0.000002326)
        (h : b.two = true → BLBound p a q c b.ext) : Actual K b p a q c := by
    have t : ∀ l s, s.Valid →
            allowed K b a.atCut c.atCut l s (atSite p a l s) (atSite q c l s) :=
        fun l s k => ⟨u.sites l s k,v.sites l s k,r l s k⟩
    exact ⟨f,g,⟨⟨f.basic,x,f.outer⟩,⟨g.basic,y,g.outer⟩,⟨u.ends,v.ends⟩,e,
        fun l j => t l (.seam j) trivial⟩,t,h⟩

end Panel

namespace Panel

open Reference

/-! Finite moments of the physical velocity on each nominal panel.
The weights at the middle band are halved in each orientation. All
test coefficients are fixed before integration. -/

theorem smooth_signal (i : Index) (v : ℝ) : ContDiff ℝ 1 (signal i v) := by
    let f (x : ℝ) := 2*(x-prev i v)/(cut i v-prev i v)-1
    have h : ContDiff ℝ 1 f := by
        unfold f
        exact (((contDiff_const.mul (contDiff_id.sub contDiff_const)).div_const _).sub
            contDiff_const)
    exact ContDiff.sum fun j _ => contDiff_const.mul ((Cal.mode_smooth j).comp h)

theorem continuous_slope (i : Index) : Continuous (slope i) :=
    (smooth_signal i 0).continuous_deriv le_rfl

theorem continuous_coord (i : Index) (r : Bool) : Continuous (coord i r) := by
    unfold coord pos mix
    fun_prop

theorem continuous_point (t : Edges) (l : Bool) (i : Index) (r : Bool) :
        Continuous (point t l i r) := by
    unfold point pos mix
    fun_prop

theorem continuous_jac (i : Index) (r : Bool) (u v : ℝ) : Continuous (jac i r u v) :=
    continuous_const.mul (sourcePDF_cont.comp (show Continuous (pos i r u v) by
        unfold pos mix; fun_prop))

theorem continuous_moment (i : Index) (r : Bool) (k : Degree) :
        Continuous (fun z => localMoment i r z k) :=
    (continuous_const.mul (continuous_jac _ _ _ _)).mul
        ((((smooth_signal i 0).continuous.comp (continuous_coord i r)).sub
            continuous_const).pow _)

def speedAt (two : Bool) (p : Policy) (a : Chart) (q : Policy) (c : Chart)
        (l : Bool) (i : Index) (r : Bool) (z : ℝ) :=
    let s := Site.face i r z
    speeds two a.atCut c.atCut l s (atSite p a l s) (atSite q c l s)

def moments (two : Bool) (p : Policy) (a : Chart) (q : Policy) (c : Chart) : Moments :=
    fun l i r k => ∫ z, localMoment i r z k * speedAt two p a q c l i r z ∂Shape.uniform

def dot (a b : Degree → ℝ) := ∑ k, a k * b k

def weighted (i : Index) (r : Bool) (z : ℝ) (A : Degree → ℝ) (v : ℝ) :=
    dot A (fun k => localMoment i r z k * v)

variable {p q : Policy} {a c : Chart} {K : Model} {b : Request} {f : ℝ → ℝ}

theorem integ (h : ContinuousOn f (Icc 0 1)) : Integrable f Shape.uniform :=
    h.integrableOn_Icc.mono_set Ioc_subset_Icc_self

theorem Ready.continuous_phys (m : Ready p a) (l : Bool) (i : Index) (r : Bool) :
        ContinuousOn (fun z => physical a.atCut l (.face i r z)
            (sample p a l i r z,0)) (Icc 0 1) := by
    have x := continuous_coord i r
    exact ((m.cont l i r).sub (((smooth_signal i 0).continuous.comp x).continuousOn)).sub
        (((continuous_slope i).comp x).mul ((continuous_point a.atCut l i r).sub x)).continuousOn

theorem Actual.continuous_speed (h : Actual K b p a q c) (l : Bool) (i : Index) (r : Bool) :
        ContinuousOn (speedAt b.two p a q c l i r) (Icc 0 1) := by
    have j := h.first.continuous_phys l i r
    have k := h.second.continuous_phys l i r
    unfold speedAt speeds diff
    by_cases e : b.two = true
    · simp only [e,if_true]
      exact j.sub k
    simp only [e]
    exact j

theorem Actual.linear (h : Actual K b p a q c) (l : Bool) (i : Index) (r : Bool)
        (A : Degree → ℝ) :
        let g (z : ℝ) := weighted i r z A (speedAt b.two p a q c l i r z)
        Integrable g Shape.uniform ∧
            (∫ z, g z ∂Shape.uniform) = dot A (moments b.two p a q c l i r) := by
    have w (k : Degree) (_ : k ∈ Finset.univ) := (integ
        ((continuous_moment i r k).continuousOn.mul (h.continuous_speed l i r))).const_mul (A k)
    refine ⟨integrable_finset_sum _ w,?_⟩
    simp only [weighted,dot,moments,integral_finset_sum _ w,integral_const_mul]

theorem Ready.observation (m : Ready p a) (l : Bool) (i : Index) (r : Bool) (y : ℝ) :
        Integrable (fun z => wt a.atCut l i r z *
            row y (p.receiver y) l (sample p a l i r z)) Shape.uniform :=
    integ ((continuous_jac _ _ _ _).continuousOn.mul
        ((row_cont _ _ _).comp_continuousOn (m.cont l i r)))

end Panel

namespace Panel

open Reference

/-! The two signed Bayes balances and the finite response moments share
the same two scalar actions in the pointwise support calculation. Taking
separate suprema for these columns would lose the linear cancellation. -/

def Joint (K : Model) (b : Request) (t u : Edges) (M : Moments)
        (l : Bool) (i : Index) (r : Bool) (y g a Y G A : ℝ) : Prop :=
    ∀ (α β : ℝ) (C : Degree → ℝ), Quad.Below Shape.uniform
        (fun z value => ∃ v w : ℝ,
            allowed K b t u l (.face i r z) (v,0) (w,0) ∧
            value = α*(wt t l i r z * row y g l v) +
                β*(wt u l i r z * row Y G l w) +
                weighted i r z C (speeds b.two t u l (.face i r z) (v,0) (w,0)))
        (α*a+β*A+dot C (M l i r))

structure Readings (K : Model) (b : Request) (t u : Edges) (M : Moments)
        (y Y : ℝ) (v w : Reading) : Prop where
    sum : v.Balanced ∧ w.Balanced
    laws : ∀ l, Ray l (t l 5) y v.g (v.ray l) ∧ Ray l (u l 5) Y w.g (w.ray l)
    pair : ∀ l, b.two = true →
        RayGap l (t l 5) y v.g (v.ray l) Y w.g (w.ray l) b.ext
    core : ∀ l i, ∃ f g : Bool → ℝ, v.band l i = ∑ r, f r ∧ w.band l i = ∑ r, g r ∧
        ∀ r, Joint K b t u M l i r y v.g (f r) Y w.g (g r)

def observed (p : Policy) (a : Chart) (l : Bool) (i : Index) (r : Bool) (y : ℝ) :=
    ∫ z, wt a.atCut l i r z * row y (p.receiver y) l (sample p a l i r z) ∂Shape.uniform

variable {p q : Policy} {a c : Chart} {K : Model} {b : Request}

theorem Actual.joint (h : Actual K b p a q c) (l : Bool) (i : Index) (r : Bool)
        (y Y : ℝ) :
        Joint K b a.atCut c.atCut (moments b.two p a q c) l i r
            y (p.receiver y) (observed p a l i r y)
            Y (q.receiver Y) (observed q c l i r Y) := by
    intro α β C
    have u := (h.first.observation l i r y).const_mul α
    have v := (h.second.observation l i r Y).const_mul β
    obtain ⟨w,j⟩ := h.linear l i r C
    refine Quad.below ((u.add v).add w) ?_ ?_
    · filter_upwards [Shape.uniform_ae] with z k
      exact ⟨sample p a l i r z,sample q c l i r z,
          h.pointwise _ _ (show (Site.face i r z).Valid from Ioo_subset_Icc_self k),rfl⟩
    dsimp only at j
    rw [integral_add' (u.add v) w,integral_add' u v,integral_const_mul,integral_const_mul,j]
    exact le_rfl

theorem Actual.readings (h : Actual K b p a q c) (y Y : ℝ) :
        Readings K b a.atCut c.atCut (moments b.two p a q c) y Y
            (read p a y) (read q c Y) := by
    refine ⟨⟨read_balanced h.first _,read_balanced h.second _⟩,
        fun l => ⟨h.first.ray _ _,h.second.ray _ _⟩,
        fun l e => ready_gap h.first h.second (h.laws e) y Y l,?_⟩
    intro l i
    exact ⟨fun r => observed p a l i r y,fun r => observed q c l i r Y,
        pieces h.first.basic l i (row_int h.first.stat y _ l),
        pieces h.second.basic l i (row_int h.second.stat Y _ l),
        fun r => h.joint l i r y Y⟩

end Panel

namespace Panel

open CentralNorm

/-! A scalar residual test at a single site. Both phase coefficients
are fixed before either orientation or any displacement is chosen.
Consequently even the quadratic correction cancels exactly on projection. -/

structure Prices where
    ordinary : Inner → ℝ
    phase : Inner → ℝ

def costs (b : Request) (t u : Edges) (l : Bool) (s : Site) (v w : Pair) :=
    diff b.two (motion t l s v) (motion u l s w)

def possible (K : Model) (b : Request) (t u : Edges) (M : Moments)
        (l : Bool) (s : Site) (v w : Pair) (y z : ℝ) : Prop :=
    ∃ f g : Reading, Readings K b t u M (obs t l y) (obs u l y) f g ∧
        z = diff b.two (score t l s v y f.g) (score u l s w y g.g)

def residual (K : Model) (b : Request) (t u : Edges) (M : Moments)
        (l : Bool) (s : Site) (v w : Pair) (z : ℝ) :=
    K.applied (shifts b.two t u) M l s (speeds b.two t u l s v w) -
        (costs b t u l s v w + z)

def evenPart (two : Bool) (c d x y : ℝ) :=
    diff two (c+d*x^2) (c+d*y^2)

def RowTests (K : Model) (b : Request) (R : Prices) : Prop :=
    ∀ s : Site, s.Valid → ∃ c d : ℝ, ∀ t u, Endpoints K b t u →
        ∀ M l v w, sitePair K b t u l s v w →
        (∀ y, ∃ z, possible K b t u M l s v w y z) →
        ∀ z, Quad.Hull noise (possible K b t u M l s v w) z →
        |residual K b t u M l s v w z| ≤ R.ordinary s.row ∧
        |residual K b t u M l s v w z - evenPart b.two c d (phaseAt t l) (phaseAt u l)| ≤
            R.phase s.row

def Limits (R : Prices) (s : Site) (r : Bool → ℝ) : Prop :=
    (∀ l, |r l| ≤ R.ordinary s.row) ∧ |(r false - r true)/2| ≤ R.phase s.row

theorem remove_common {R : Prices} {s : Site} {r : Bool → ℝ} {two : Bool}
        {c d x y : ℝ} (e : ∀ l, |r l| ≤ R.ordinary s.row ∧
            |r l - evenPart two c d (orient l x) (orient l y)| ≤ R.phase s.row) : Limits R s r := by
    refine ⟨fun l => (e l).1,?_⟩
    have z (l : Bool) : evenPart two c d (orient l x) (orient l y) =
            evenPart two c d x y := by cases l <;> simp [evenPart,orient]
    have k (l : Bool) := abs_le.mp (e l).2
    simp only [z] at k
    have a := k false
    have b := k true
    rw [abs_le]
    constructor <;> linarith only [a.1,a.2,b.1,b.2]

variable {p q : Policy} {a c : Chart} {K : Model} {b : Request} {R : Prices}

theorem Actual.testable (h : Actual K b p a q c) (l : Bool) (s : Site) (y : ℝ) :
        possible K b a.atCut c.atCut (moments b.two p a q c) l s
            (atSite p a l s) (atSite q c l s) y
            (diff b.two (actionScore p a l s y) (actionScore q c l s y)) :=
    ⟨_,_,h.readings (obs a.atCut l y) (obs c.atCut l y),rfl⟩

theorem Actual.integrated (h : Actual K b p a q c) (l : Bool) (s : Site) :
        Quad.Hull noise (possible K b a.atCut c.atCut (moments b.two p a q c) l s
            (atSite p a l s) (atSite q c l s))
            (-costs b a.atCut c.atCut l s (atSite p a l s) (atSite q c l s)) := by
    have j := action_integrable h.first.stat a l s
    have k := action_integrable h.second.stat c l s
    refine Quad.hull (f := fun y =>
        diff b.two (actionScore p a l s y) (actionScore q c l s y)) ?_
        (.of_forall (h.testable l s)) ?_
    · by_cases e : b.two = true
      · simp only [diff,e,if_true]
        exact j.sub k
      simp only [diff,e]
      exact j
    by_cases e : b.two = true
    · simp only [costs,diff,e,if_true,integral_sub j k,equation h.first.stat,
          equation h.second.stat]
      ring
    simp only [costs,diff,e,Bool.false_eq_true,if_false,equation h.first.stat]

def physicalAt (two : Bool) (p : Policy) (a : Chart) (q : Policy) (c : Chart)
        (l : Bool) (s : Site) :=
    speeds two a.atCut c.atCut l s (atSite p a l s) (atSite q c l s)

theorem Actual.limits (h : Actual K b p a q c) (m : RowTests K b R) (s : Site) (k : s.Valid) :
        Limits R s (fun l => K.applied (shifts b.two a.atCut c.atCut)
            (moments b.two p a q c) l s (physicalAt b.two p a q c l s)) := by
    obtain ⟨e,f,w⟩ := m s k
    apply remove_common (two := b.two) (c := e) (d := f) (x := mid a.atCut) (y := mid c.atCut)
    intro l
    have t := w _ _ h.edges _ l _ _ (h.site l s k)
        (fun y => ⟨_,h.testable l s y⟩) _ (h.integrated l s)
    simpa only [residual,add_neg_cancel,sub_zero,physicalAt,phaseAt] using t

end Panel

end

end Witsenhausen.Anchor

import AnchorPanelEntry

/-! Transfer both the uniform matched-rank tube and the mean-square
accounting to signed source order. The finite data in a rank test are
the two physical endpoints and the phase polynomial. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Panel

open Reference

def slotData (t : Edges) (l : Bool) (i : Index) : Cal.Interval where
    P := (Cal.finalFrame (mid t)).long (Cal.slot l i)
    c := if l then -t l i else low t l i
    e := if l then -low t l i else t l i

open Cal Shape

variable {p : Policy} {a : Chart} {side : Bool → ℝ} {u v x : ℝ} {I : Cal.Interval}

theorem slot_eq (q : Six) (l : Bool) (i : Index) :
        slotData q.atCut l i = (movingBoard q).tile (slot l i) := by
    cases l <;> fin_cases i <;> try rfl
    change (⟨_, -q.t true,- -q.t false⟩ : Cal.Interval) = _
    rw [neg_neg]
    rfl

theorem rank_Q (h : u < v) (k : x ∈ Icc (0:ℝ) 1) :
        rank u v (Q u v x) = x := by
    have a := Q_prob h x
    rw [clip_id k,F_tail,F_tail,Cal.mass_tail h.le] at a
    have b : 0 < survival u - survival v := by rw [← Cal.mass_tail h.le]; exact source_Ioo h
    apply (div_eq_iff b.ne').mpr
    linarith only [a]

theorem in_order (h : Calibrated p a side) (j : Repriced p a) (l : Bool) (i : Index) :
        let I := (movingBoard a.toSix).tile (slot l i)
        ∀ x ∈ Ioo I.c I.e, ∀ y ∈ Icc I.P.a I.P.b,
            rank I.c I.e x = rank I.P.a I.P.b y →
            |p.signal x-I.P.physical y| < Reference.uniform i := by
    have v := h.sharp.ranks l i
    have m := (j.board.band (slot l i)).ordered
    have n := ((Sheet.plan j.plan).nominal (slot l i)).ordered
    have d := actual_limits a.toSix l i
    have e := reference_limits a.toSix l i
    cases l
    · simp only [Bool.false_eq_true,if_false,Prod.mk.injEq] at d e
      simp only [d.1,d.2,e.1,e.2,right_value]
      intro x hx y hy eq
      have s := v x (Ioo_subset_Icc_self hx) y hy eq
      rw [trace_inside p false hx] at s
      exact s
    simp only [if_true,Prod.mk.injEq] at d e
    simp only [d.1,d.2,e.1,e.2,neg_lt_neg_iff] at m n
    simp only [d.1,d.2,e.1,e.2]
    intro x hx y hy eq
    have k : -x ∈ Ioo (a.atPrev true i) (a.atCut true i) := by
        exact ⟨lt_neg.mp hx.2,neg_lt.mp hx.1⟩
    have b : -y ∈ Icc (prev i (200*phase a.toSix true)) (cut i (200*phase a.toSix true)) :=
        ⟨le_neg.mp hy.2,neg_le.mp hy.1⟩
    have s := v (-x) (Ioo_subset_Icc_self k) (-y) b (by
        have r₁ := rank_neg m (-x)
        have r₂ := rank_neg n (-y)
        rw [neg_neg] at r₁ r₂
        linarith only [r₁,r₂,eq])
    have z := left_value a.toSix i n (-y)
    rw [neg_neg] at z
    rw [z]
    rw [trace_inside p true k] at s
    simp only [enc,turn,if_true,reflect,neg_neg] at s
    rw [sub_neg_eq_add,← abs_neg,neg_add]
    simpa only [sub_eq_add_neg] using s

theorem rank_uniform (h : Calibrated p a side) (j : Repriced p a) (l : Bool) (i : Index) :
        let I := (movingBoard a.toSix).tile (slot l i)
        ∀ᵐ t ∂Shape.uniform, |I.diff p.signal t| < Reference.uniform i := by
    have m := (j.board.band (slot l i)).ordered
    have n := ((Sheet.plan j.plan).nominal (slot l i)).ordered
    filter_upwards [uniform_ae] with x k
    have s := Ioo_subset_Icc_self k
    exact in_order h j l i _ (Q_interior m k) _ (Q_in n x) ((rank_Q m s).trans (rank_Q n s).symm)

theorem rank_rms (j : Repriced p a) (l : Bool) (i : Index) :
        let I := (movingBoard a.toSix).tile (slot l i)
        0.0019*I.m*avg (fun x => I.diff p.signal x ^ 2) < 5.38e-19 := by
    let I := (movingBoard a.toSix).tile (slot l i)
    have d := j.board.band (slot l i)
    have b := Sheet.plan j.plan
    have e : I.energy p.signal < finalGap := Board.Live.payment j.board b j.savings _
    have k : 0 ≤ I.m*Cal.variance (I.diff p.signal) :=
        mul_nonneg d.pos.le (variance_pos (d.small (b.nominal _)))
    have v : finalGap < 5.38e-19 := by
        norm_num [finalGap,finalBase,trialCap,finalSide,interactionFloor]
    change 0.0019*I.m*avg (fun x => I.diff p.signal x ^ 2) < _
    rw [Interval.energy] at e
    unfold Cal.variance at k e
    linarith only [v,e,k]

end Panel

namespace Panel

open Reference

/-! Two simultaneous scalar columns on the uniform rank interval. One
prices the signed observation, one the squared displacement. -/

def RankTest (I : Cal.Interval) (width y g z : ℝ) : Prop :=
    ∃ e : ℝ, 0.0019*I.m*e < 5.38e-19 ∧ ∀ α β : ℝ, Quad.Below Shape.uniform
        (fun t w => ∃ δ : ℝ, |δ| < width ∧
            w = α*I.m*term y g (δ+I.P.signal t) + β*δ^2) (α*z + β*e)

structure Start (t : Edges) (y : ℝ) (w : Reading) : Prop where
    sum : w.Balanced
    pieces : ∀ l i, RankTest (slotData t l i) (Reference.uniform i) y w.g (w.band l i)
    ext : ∀ l, Ray l (t l 5) y w.g (w.ray l)

variable {p : Policy} {a : Chart} {side : Bool → ℝ}

theorem read_signed (p : Policy) (a : Chart) (y : ℝ) (l : Bool) (i : Index) :
        let I := slotData a.atCut l i
        (read p a y).band l i =
            ∫ x in Ioo I.c I.e, term y (p.receiver y) (p.signal x) ∂source := by
    cases l
    · rfl
    change _ = ∫ x in Ioo (-a.atCut true i) (-a.atPrev true i),
        term y (p.receiver y) (p.signal x) ∂source
    rw [reflect_int p (term_cont _ _).measurable]
    have u : ((-·) ⁻¹' Ioo (-a.atCut true i) (-a.atPrev true i)) =
            Ioo (a.atPrev true i) (a.atCut true i) := by
        ext x
        simp only [mem_preimage,mem_Ioo,neg_lt_neg_iff,and_comm]
    rw [u]
    rfl

open Cal

theorem rank_test (h : Calibrated p a side) (j : Repriced p a)
        (l : Bool) (i : Index) (y : ℝ) :
        RankTest (slotData a.atCut l i) (Reference.uniform i) y (p.receiver y)
            ((read p a y).band l i) := by
    let I := (movingBoard a.toSix).tile (slot l i)
    let D := I.diff p.signal
    let g := p.receiver y
    have b := j.board.band (slot l i)
    have k : Integrable (fun t => term y g (I.signal p.signal t)) Shape.uniform :=
        (b.arc.small.comp (term_cont _ _)).int
    have w : Small D := b.small ((Sheet.plan j.plan).nominal _)
    have d : Integrable (fun t => D t ^ 2) Shape.uniform :=
        (w.comp (show Continuous (fun z : ℝ => z^2) by fun_prop)).int
    have e : (read p a y).band l i = I.m * ∫ t, term y g (I.signal p.signal t)
            ∂Shape.uniform := by
        have v := read_signed p a y l i
        rw [slot_eq] at v
        exact v.trans (Shape.Q_push b.ordered ((term_cont _ _).measurable.comp
            p.measurable_signal))
    rw [slot_eq]
    refine ⟨avg (fun t => D t^2),rank_rms j l i,?_⟩
    intro α β
    have u := k.const_mul (α*I.m)
    have v := d.const_mul β
    refine Quad.below (u.add v) ?_ ?_
    · filter_upwards [rank_uniform h j l i] with t ht
      refine ⟨D t,ht,?_⟩
      change α*I.m*term y g (I.signal p.signal t) + β*D t^2 =
          α*I.m*term y g (D t+I.P.signal t) + β*D t^2
      rw [show D t = I.signal p.signal t-I.P.signal t from rfl,sub_add_cancel]
    simp only [Pi.add_apply]
    rw [integral_add u v,integral_const_mul,integral_const_mul,e,avg,mul_assoc]

theorem read_start (m : Ready p a) (h : Calibrated p a side) (j : Repriced p a)
        (y : ℝ) : Start a.atCut y (read p a y) :=
    ⟨read_balanced m y,fun l i => rank_test h j l i y,m.ray y⟩

end Panel

namespace Panel

open Reference CentralNorm

/-! Half gradients and half ties on one common Gaussian observation axis.
In each equation the translation is undone on both actions and receiver.
This also handles unequal phases in a secant. -/

inductive Site
  | face (i : Index) (r : Bool) (z : ℝ)
  | seam (j : Fin 5)

def Site.Valid : Site → Prop
  | .face _ _ z => z ∈ Icc 0 1
  | .seam _ => True

def Site.row : Site → Inner
  | .face i r z => shapeRow i (coord i r z)
  | .seam j => cutRow j

abbrev Pair := ℝ × ℝ

def phaseAt (t : Edges) (l : Bool) := orient l (mid t)
def obs (t : Edges) (l : Bool) (y : ℝ) := orient l y + mid t

def atSite (p : Policy) (a : Chart) (l : Bool) : Site → Pair
  | .face i r z => (sample p a l i r z,0)
  | .seam j => (before p l (a.atCut l j.castSucc),after p l (a.atCut l j.castSucc))

def motion (t : Edges) (l : Bool) (s : Site) (u : Pair) : ℝ :=
    match s with
    | .face i r z => 0.04*(u.1-point t l i r z)
    | .seam j => ((u.1-t l j.castSucc)^2 - (u.2-t l j.castSucc)^2)/50

def half (first : Bool) (θ u y g : ℝ) :=
    Cal.test first (y-(u-θ)) (g-u) * tilt (u-θ) y / 2

def score (t : Edges) (l : Bool) (s : Site) (u : Pair) (y g : ℝ) : ℝ :=
    let θ := phaseAt t l
    match s with
    | .face .. => half true θ u.1 y (orient l g)
    | .seam _ => half false θ u.1 y (orient l g) - half false θ u.2 y (orient l g)

def actionScore (p : Policy) (a : Chart) (l : Bool) (s : Site) (y : ℝ) :=
    score a.atCut l s (atSite p a l s) y (p.receiver (obs a.atCut l y))

variable {p : Policy} {a : Chart} {g : ℝ → ℝ}

theorem half_integrable (h : Moderate g) (b : Bool) (θ u : ℝ) :
        Integrable (fun y => half b θ u y (g (θ+y))) noise := by
    have e := (h.translate θ).sub (moderate_const u)
    have k := moderate_id.sub (moderate_const (u-θ))
    have m : Moderate (fun y => Cal.test b (y-(u-θ)) (g (θ+y)-u)) := by
        cases b
        · exact e.sq
        exact (k.mul e.sq).sub ((moderate_const 2).mul e)
    exact ((m.mul (moderate_tilt (u-θ))).integrable 0 1).div_const 2

theorem half_value (h : Moderate g) (b : Bool) (θ u : ℝ) :
        (∫ y, half b θ u y (g (θ+y)) ∂noise) = Cal.moment b g u / 2 := by
    let f (y : ℝ) := Cal.test b (y-(u-θ)) (g (θ+y)-u)
    have k : Measurable f := by
        have e := h.measurable
        cases b <;> simp only [f,Cal.test,if_true,Bool.false_eq_true,if_false] <;> fun_prop
    unfold half
    rw [integral_div]
    change smooth f (u-θ) / 2 = _
    rw [smooth_eq k,Cal.moment]
    simp only [f,err,add_sub_cancel_left,show ∀ z, θ+(u-θ+z) = u+z by intro z; ring]

theorem observe (p : Policy) (t : Edges) (l : Bool) (y : ℝ) :
        orient l (p.receiver (obs t l y)) = dec p l (phaseAt t l + y) := by
    cases l <;> simp [dec,turn,reflect,phaseAt,obs,orient,add_comm]

theorem action_integrable (m : Stationary p) (a : Chart) (l : Bool) (s : Site) :
        Integrable (actionScore p a l s) noise := by
    unfold actionScore
    let k := m.side_mod l
    cases s with
    | face i r z =>
        simp only [score,observe]
        exact half_integrable k _ _ _
    | seam j =>
        simp only [score,observe]
        exact (half_integrable k _ _ _).sub (half_integrable k _ _ _)

theorem equation (m : Stationary p) (a : Chart) (l : Bool) (s : Site) :
        (∫ y, actionScore p a l s y ∂noise) = -motion a.atCut l s (atSite p a l s) := by
    have k := m.side_mod l
    cases s with
    | face i r z =>
        simp only [actionScore,score,observe,half_value k,Cal.first_eq k,motion,atSite,sample]
        rw [m.trace_euler]
        ring
    | seam j =>
        simp only [actionScore,score,observe,motion,atSite]
        rw [integral_sub (half_integrable k _ _ _) (half_integrable k _ _ _),
            half_value k,half_value k]
        have e : Cal.moment false (dec p l) = risk (dec p l) := rfl
        rw [e]
        have b := m.side_tie l (a.atCut l j.castSucc)
        unfold conditional at b
        linarith only [b]

end Panel

namespace Panel

open Reference CentralNorm

/-! The absolute initial box. On the rigid piece only the inner cut
moves the source. At the common face the smaller of the two radii
continues to apply, including when the last piece is taken at zero. -/

def direct : Index → ℝ :=
    ![7.64149e-7,8.69566e-7,1.48189e-6,3.97173e-6,4.87106e-5,0.00373561]

def opening : Inner → ℝ :=
    ![8.64354e-7,9.60188e-7,9.63097e-7,1.51976e-6,1.53031e-6,3.79380e-6,
        3.93889e-6,4.46106e-5,6.03670e-5,0.00341210,0.00567610,
         2.34e-6,2.42e-6,2.71e-6,6.70e-6,0.00044]

def drift (i : Index) (x : ℝ) :=
    if i = 0 then initial 0 else if x ≤ base i-1 then initial (i-1) else initial i

theorem previous_radius (i : Index) :
        initial (i-1) = (![0.0627,2.34e-6,2.42e-6,2.71e-6,6.70e-6,0.00044] : Index → ℝ) i := by
    fin_cases i <;> rfl

set_option maxHeartbeats 500000 in
theorem rate (i : Index) (x : ℝ) :
        direct i + 1e-14 + 0.04*(drift i x+0.000002326) ≤ 1.1 * opening (shapeRow i x) ∧
        profileRadius i x ≤ opening (shapeRow i x) := by
    by_cases e : x ≤ base i-1 <;>
        simp only [drift,shapeRow,profileRadius,e,if_false,if_true,previous_radius] <;>
        fin_cases i <;> simp +decide only [ite_true,ite_false] <;>
            norm_num [direct,initial,opening,Matrix.cons_val,Fin.lt_def]

theorem cut_open (i : Fin 5) : initial i.castSucc = opening (cutRow i) := by
    fin_cases i <;> rfl

variable {t : Edges} {i : Index} {z : ℝ} {l : Bool} {r : Bool}

theorem mix_sub {a b c d M : ℝ} (ha : |a-c| ≤ M) (hb : |b-d| ≤ M)
        (k : z ∈ Icc (0:ℝ) 1) : |mix a b z-mix c d z| ≤ M := by
    rw [show mix a b z-mix c d z = (1-z)*(a-c)+z*(b-d) by unfold mix; ring]
    have u := sub_nonneg.mpr k.2
    apply (abs_add_le _ _).trans
    rw [abs_mul,abs_mul,abs_of_nonneg u,abs_of_nonneg k.1]
    exact (add_le_add (mul_le_mul_of_nonneg_left ha u)
        (mul_le_mul_of_nonneg_left hb k.1)).trans_eq (by ring)

theorem Basic.lo (h : Basic t) (l : Bool) (i : Index) (n : i ≠ 0) :
        |low t l i-prev i 0| ≤ initial (i-1) := by
    simp only [low,prev,n,if_false,cut_zero]
    exact h _ _

theorem Basic.travel (h : Basic t) (l : Bool) (i : Index) (r : Bool) (k : z ∈ Icc (0:ℝ) 1) :
        |point t l i r z - coord i r z| ≤ drift i (coord i r z) := by
    by_cases e : i = 0
    · subst i
      have a : |low t l 0-prev 0 0| ≤ initial 0 := by
          simp only [low,prev,if_true,neg_zero,cut_zero,neg_sub_neg,abs_sub_comm (base 0)]
          exact h _ _
      have b := h l 0
      have d : |splitAt 0 (low t l 0) (t l 0) - splitAt 0 (prev 0 0) (base 0)| ≤
              initial 0 := by
          simp only [splitAt,if_true,abs_le]
          constructor <;> linarith only [(abs_le.mp a).1,(abs_le.mp a).2,
            (abs_le.mp b).1,(abs_le.mp b).2]
      cases r
      · exact mix_sub a d k
      exact mix_sub d b k
    have a := h.lo l i e
    have d : |splitAt i (low t l i) (t l i) - splitAt i (prev i 0) (base i)| ≤
            initial (i-1) := by
        simpa only [splitAt,e,if_false,add_sub_add_right_eq_sub] using a
    have m : splitAt i (prev i 0) (base i) = base i-1 := by
        rw [splitAt,if_neg e]
        ring
    rw [drift,if_neg e]
    cases r
    · have u : coord i false z ≤ base i-1 := m ▸ (mix_mem (default_valid i).1.le k).2
      rw [if_pos u]
      exact mix_sub a d k
    have v := (default_valid i).2
    split
    · next j =>
        rw [← m] at j
        change mix (splitAt i (prev i 0) (base i)) (base i) z ≤ _ at j
        have p : z = 0 := by
            rw [mix,add_le_iff_nonpos_right] at j
            exact le_antisymm (nonpos_of_mul_nonpos_right j (sub_pos.mpr v)) k.1
        simpa only [p,point,coord,pos,start,if_true,mix,mul_zero,add_zero] using d
    have s : initial (i-1) ≤ initial i := by
        rw [previous_radius]
        fin_cases i <;> first | contradiction | norm_num [initial,Matrix.cons_val]
    exact mix_sub (d.trans s) (h l i) k

end Panel

namespace Panel

open Reference CentralNorm

/-! The numerical startup tests concern only one translated action, a
fixed reference quadrature, and scalar moment intervals. Stationarity is
used after these tests, to eliminate the unknown derivative. -/

def center (i : Index) := phasePoly (curves i 0) 0

def fixedTerm (first : Bool) (i : Index) (y : ℝ) :=
    ∫ x in Ioo (prev i 0) (base i), (if first then signal i 0 x else 1) *
        phi (y - signal i 0 x) ∂source

def fixedTotal (first : Bool) (y : ℝ) :=
    fixedTerm first 0 y + ∑ j : Fin 5,
        (fixedTerm first j.succ y + (if first then -1 else 1)*fixedTerm first j.succ (-y))

def fixedGrad (u : ℝ) :=
    ∫ y, half true 0 u y (fixedTotal true y / fixedTotal false y) ∂noise

def Offset (t : Edges) (l : Bool) (i : Index) (x u : ℝ) : Prop :=
    let z := 200*phaseAt t l
    ∃ y ∈ Icc (prev i z) (cut i z), rank (low t l i) (t l i) x =
        rank (prev i z) (cut i z) y ∧ |u-signal i z y| < Reference.uniform i

def Starting (t : Edges) :=
    Basic t ∧ |mid t| ≤ 0.000002326 ∧ ∀ l, t l 5 ∈ Icc (40.3123:ℝ) 40.4314

def rangeAt (t : Edges) (l : Bool) (i : Index) (u : ℝ) :=
    |u-phaseAt t l-center i| ≤ 0.35

def firstIntegral (t : Edges) (l : Bool) (u w : ℝ) :=
    Quad.Hull noise (fun y b => ∃ v : Reading,
        Start t (obs t l y) v ∧ b = half true (phaseAt t l) u y (orient l v.g)) w

structure StartCells : Prop where
    tube : ∀ t, Starting t → ∀ l i x u, x ∈ Icc (low t l i) (t l i) →
        Offset t l i x u → rangeAt t l i u
    base : ∀ i x, x ∈ Icc (prev i 0) (Reference.base i) →
        |0.04*(signal i 0 x-x)+fixedGrad (signal i 0 x)| ≤ 1e-14
    slope : ∀ i x v, x ∈ Icc (prev i 0) (Reference.base i) → |v-center i| ≤ 0.35 →
        1.1*|v-signal i 0 x| ≤
            |0.04*(v-signal i 0 x) + (fixedGrad v-fixedGrad (signal i 0 x))|
    price : ∀ t, Starting t → ∀ l i x u w, x ∈ Icc (low t l i) (t l i) →
        Offset t l i x u → firstIntegral t l u w →
        |w-fixedGrad (u-phaseAt t l)| ≤ direct i

variable {p : Policy} {a : Chart} {side : Bool → ℝ}

theorem offset (h : Calibrated p a side) (j : Repriced p a)
        (l : Bool) (i : Index) (x : ℝ) (k : x ∈ Icc (a.atPrev l i) (a.atCut l i)) :
        Offset a.atCut l i x (trace p l (a.atPrev l i) (a.atCut l i) x) := by
    let z := 200*phase a.toSix l
    have u : prev i z < cut i z := by
        have b := ((Cal.Sheet.plan j.plan).nominal (Cal.slot l i)).ordered
        have g := Cal.reference_limits a.toSix l i
        cases l <;> simp only [Bool.false_eq_true,if_false,if_true,Prod.mk.injEq] at g <;>
            simp only [g.1,g.2,neg_lt_neg_iff] at b <;> exact b
    have b := (h.sharp.motion h.cap)
    have d : Basic a.atCut := fun e t => (b e t).le
    have v := d.valid l i
    have t := (Cal.rank_at (v.1.trans v.2) k).1
    have e := (rank_Q u t).symm
    exact ⟨_,Shape.Q_in u _,e,h.sharp.ranks l i x k _ (Shape.Q_in u _) e⟩

theorem first_integral (h : Calibrated p a side) (m : Ready p a) (j : Repriced p a)
        (l : Bool) (i : Index) (r : Bool) (z : ℝ) :
        firstIntegral a.atCut l (sample p a l i r z)
            (-(0.04*(sample p a l i r z-point a.atCut l i r z))) := by
    refine Quad.hull (action_integrable m.stat a l (.face i r z)) ?_
        (equation m.stat a l (.face i r z)).symm
    exact .of_forall fun y => ⟨_,read_start m h j (obs a.atCut l y),rfl⟩

def error (t : Edges) (l : Bool) (i : Index) (r : Bool) (z u : ℝ) :=
    u - phaseAt t l - signal i 0 (coord i r z)

theorem startup (c : StartCells) (h : Calibrated p a side) (m : Ready p a)
        (j : Repriced p a) (l : Bool) (i : Index) (r : Bool)
        (z : ℝ) (k : z ∈ Icc (0:ℝ) 1) :
        |error a.atCut l i r z (sample p a l i r z)| ≤ opening (shapeRow i (coord i r z)) := by
    let u := sample p a l i r z
    let x := coord i r z
    let θ := phaseAt a.atCut l
    have s : Starting a.atCut := ⟨m.basic,(h.sharp.available h.cap).2.2.2.le,m.outer⟩
    have e : |θ| ≤ 0.000002326 := by
        unfold θ phaseAt
        rw [orient_abs]
        exact s.2.1
    have w := cast_mem (m.basic.valid l i) r k
    have o := offset h j l i _ w
    have p : rangeAt a.atCut l i u := c.tube _ s l i _ _ w o
    have b := c.price _ s _ _ _ _ _ w o (first_integral h m j l i r z)
    have d := c.slope i x (u-θ) (coord_mem i r k) p
    have t := c.base i x (coord_mem i r k)
    have g : |point a.atCut l i r z-x| ≤ drift i x := m.basic.travel l i r k
    have a₀ := (rate i x).1
    change |-(0.04*(u-point a.atCut l i r z))-fixedGrad (u-θ)| ≤ direct i at b
    obtain ⟨b₁,b₂⟩ := abs_le.mp b
    obtain ⟨t₁,t₂⟩ := abs_le.mp t
    obtain ⟨g₁,g₂⟩ := abs_le.mp g
    obtain ⟨e₁,e₂⟩ := abs_le.mp e
    change |u-θ-signal i 0 x| ≤ _
    refine le_of_mul_le_mul_left (d.trans ?_) (by norm_num)
    apply le_trans _ a₀
    rw [abs_le]
    constructor <;> linarith only [b₁,b₂,t₁,t₂,g₁,g₂,e₁,e₂]

end Panel

end

end Witsenhausen.Anchor

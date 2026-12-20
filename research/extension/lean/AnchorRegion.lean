import AnchorCalibration

/-! Physical meaning of the stationary comparison. The three kinds of
coordinate are distinguished. The source mapping below is the inverse
piecewise affine map, evaluated at a physical input. -/

open MeasureTheory ProbabilityTheory Set

namespace Witsenhausen.Anchor

open Parameters Reference

noncomputable section

def nominal (i : Index) (u v x : ℝ) :=
    let a := prev i 0
    let b := base i
    let w := u + (b - a - 1)
    if i = 0 then a + (x-u)*(b-a)/(v-u)
    else if x ≤ w then a + (x-u) else b - (v-x)/(v-w)

def mapped (q : Six) (l : Bool) (i : Index) :=
    nominal i (q.atPrev l i) (q.atCut l i)

def centered (p : Policy) (q : Six) (l : Bool) (i : Index) (x : ℝ) :=
    trace p l (q.atPrev l i) (q.atCut l i) x - phase q l

def PhysicalLip (p : Policy) (l : Bool) (u v b : ℝ) : Prop :=
    ∀ x ∈ Icc u v, ∀ y ∈ Icc u v,
        |trace p l u v x - trace p l u v y| ≤ b * |x - y|

def profileRadius (i : Index) (x : ℝ) :=
    if i < 4 then (1e-7 : ℝ) else if i = 4 then 0.000002
    else if x ≤ base i - 1 then 0.00012 else 0.00340

def cutRadius (i : Index) : ℝ := if i < 4 then 1e-7 else if i = 4 then 0.00004 else 0.0627

structure CoreSide (p : Policy) (q : Six) (l : Bool) : Prop where
    cut : ∀ i, |q.atCut l i - base i| ≤ cutRadius i
    sixth : q.h l ∈ Icc (40.3123 : ℝ) 40.4314
    action : after p l (q.h l) ∈ Icc (44.441 : ℝ) 44.709
    profiles : ∀ i x, x ∈ Icc (q.atPrev l i) (q.atCut l i) →
        |centered p q l i x - signal i 0 (mapped q l i x)| ≤ profileRadius i (mapped q l i x)
    lip : ∀ i, PhysicalLip p l (q.atPrev l i) (q.atCut l i) (if i = 5 then 0.041 else 0.05)
    length : ∀ i, 6 ≤ q.atCut l i - q.atPrev l i
    first : q.t l ∈ Icc (3 : ℝ) 4
    fourth : q.w l ∈ Icc (24 : ℝ) 25
    fifth : q.y l ∈ Icc (31.97 : ℝ) 32
    fourth_range : ∀ x ∈ Icc (q.w l) (q.y l), trace p l (q.w l) (q.y l) x ∈
        Icc (27.7 : ℝ) 28.4
    fifth_range : ∀ x ∈ Icc (q.y l) (q.h l), trace p l (q.y l) (q.h l) x ∈
        Icc (35.87 : ℝ) 36.3
    fifth_gap : 7 ≤ gap p l (q.y l)
    sixth_distance : after p l (q.h l) - after p l (q.y l) ≤ 8.84

structure Core (p : Policy) (q : Six) : Prop where
    growth : ∀ x, |p.signal x| ≤ 2*|x| + 6
    sides : ∀ l, CoreSide p q l

def jumpDistance (p : Policy) (l : Bool) (u v : ℝ) := after p l v - after p l u

def crossing (s t d : ℝ) := d/2 - Real.log (survival s / survival t - 1) / d

structure Geometry (p : Policy) (l : Bool) (s t v : ℝ) : Prop where
    distance : 8.4 ≤ jumpDistance p l s t ∧ jumpDistance p l s t ≤ 0.30*s
    scale : 4*jumpDistance p l s t ≤ t ∧ t ≤ 15*jumpDistance p l s t
    step : 0.76*jumpDistance p l s t ≤ t-s ∧ t-s ≤ 1.24*jumpDistance p l s t
    earlier : 0.28*jumpDistance p l s t ≤ after p l s - s ∧
        after p l s - s ≤ 0.65*jumpDistance p l s t
    offset : 0.41*jumpDistance p l s t ≤ after p l t - t ∧
        after p l t - t ≤ 0.55*jumpDistance p l s t
    shift : 0.03*t + 1.9 ≤ after p l t - t ∧ after p l t - t ≤ 0.056*t + 3.5
    risk_le : risk (dec p l) (after p l t) ≤ 0.052*(after p l t - t)
    cross : let d := jumpDistance p l s t
            let c := crossing s t d
            2.6 ≤ c ∧ c ≤ 0.38*d ∧ t/(25*(d-c)) ≤ 0.60
    length : 7.24 ≤ v - t
    probability : survival v / survival t ≤ Real.exp (-13.9)
    spacing : 13.9 ≤ (v-t)*(v+t)/50
    lip : PhysicalLip p l t v (0.08/1.85)

structure Root (p : Policy) (a : Chart) : Prop where
    equations : Stationary p
    core : Core p a.toSix
    fifth : ∀ l, DensityTest p l (a.y l)
    density : ∀ l n, DensityTest p l (a.cut l n)
    geometry : ∀ l n, Geometry p l (a.prev l n) (a.cut l n) (a.cut l (n+1))

variable {p : Policy} {a : Chart} {side : Bool → ℝ}

theorem Core.phase {q : Six} (c : Core p q) : |midpoint q.toFirst| ≤ 1e-7 := by
    have left : |q.t true - base 0| ≤ 1e-7 := (c.sides true).cut 0
    have right : |q.t false - base 0| ≤ 1e-7 := (c.sides false).cut 0
    rw [midpoint, abs_le]
    obtain ⟨u,v⟩ := abs_le.mp left
    obtain ⟨w,x⟩ := abs_le.mp right
    constructor <;> linarith

theorem Core.entry {q : Six} (c : Core p q) (l : Bool) (i : Index) :
        |q.atCut l i - base i| ≤ initial i := by
    refine ((c.sides l).cut i).trans ?_
    fin_cases i <;> simp +decide [cutRadius, initial] <;> norm_num

def OutgoingCell (x : ℝ) (j : ℤ) : Prop :=
    165119 ≤ j ∧ j < 165608 ∧ (j : ℝ)/4096 ≤ x ∧ x ≤ ((j : ℝ)+1)/4096

theorem outgoing_cover {x : ℝ} (h : x ∈ Icc (40.3123 : ℝ) 40.4314) :
        ∃ j, OutgoingCell x j := by
    obtain ⟨lo,hi⟩ := h
    refine ⟨⌊4096*x⌋, Int.le_floor.mpr ?_, Int.floor_lt.mpr ?_, ?_, ?_⟩
    · norm_num
      linarith
    · norm_num
      linarith
    · linarith [Int.floor_le (4096*x)]
    · linarith [Int.lt_floor_add_one (4096*x)]

theorem outgoing_debits :
        (2e-8 : ℝ) + 0.625*0.000002326 < 0.00000148 ∧
        (1e-8 : ℝ) + 2.3*0.000002326 < 0.00000536 ∧
        (2.35644e-16 : ℝ) < 2.351069e-16 + 6.96e-19 ∧
        (0.00187328 : ℝ) + 3e-9 + 1.27*0.000002326 < 0.001878 := by norm_num

def Forbidden (p : Policy) (a : Chart) (l : Bool) : Prop :=
    ¬ stripMean p a l - priorMean p a l ∈ Ioo (8.6 : ℝ) 8.805

def EndpointTest (p : Policy) (a : Chart) : Prop :=
    ∀ l j, OutgoingCell (a.h l) j → Forbidden p a l →
        interiorFloor + sideFloor + (2.351069e-16 + 6.96e-19) ≤ (cost p).toReal

theorem Calibrated.outgoing (h : Calibrated p a side) (f : EndpointTest p a) (l : Bool) :
        after p l (a.h l) ∈ Ioo (44.441 : ℝ) 44.709 := by
    obtain ⟨j, hj⟩ := outgoing_cover (Ioo_subset_Icc_self (h.sharp.outer l).1)
    have d : stripMean p a l - priorMean p a l ∈ Ioo (8.6 : ℝ) 8.805 := by
        by_contra e
        exact (f l j hj e).not_gt (h.cap.trans (by norm_num [trialCap, interiorFloor, sideFloor]))
    have m : |priorMean p a l - 35.89975556| < 0.001878 := by
        refine (h.sharp.mean l).trans_lt ?_
        linarith [(h.sharp.available h.cap).2.2.2]
    obtain ⟨b,c⟩ := abs_lt.mp m
    obtain ⟨u,v⟩ := d
    obtain ⟨i,k⟩ := h.sharp.strip l
    constructor <;> linarith

end

end Witsenhausen.Anchor

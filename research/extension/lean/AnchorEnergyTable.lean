import AnchorFrozenCells

/-! Diagonal weights may change when a specific coordinate is being
priced. The physical displacement vector and the Gram majorant stay fixed. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Frozen

variable {m n : ℕ}

abbrev Gram (n : ℕ) := Fin n → Fin n → ℝ
abbrev Vec (n : ℕ) := Fin n → ℝ

structure Weights (M : Gram n) (margin : ℝ) where
    w : Vec n
    c : Vec n
    positive : ∀ i, 0 < w i
    spare : ∀ i, margin < 1 - c i
    test : ∀ i, ∑ k, M i k * w k ≤ c i * w i

def allowance (r c : Vec n) := ∑ i, r i ^ 2 / (1-c i)

def radius (r c : Vec n) (budget : ℝ) (i : Fin n) :=
    r i/(1-c i) + Real.sqrt ((budget/2 + allowance r c)/(1-c i))

/-- The finite algebra shared by both comparisons. -/
structure Projection (v r : Vec n) (M : Gram n) (J base err : ℝ) (m : ℕ) where
    Z : Fin m → Vec n
    D : Vec m
    nonnegative : ∀ j i, 0 ≤ Z j i
    observation : ∀ j, |D j| ≤ ∑ i, Z j i * v i
    majorant : ∀ i k, ∑ j, Z j i * Z j k ≤ M i k
    loss : (∑ i, debit (r i) (v i)) - ∑ j, (D j)^2 ≤ (J-base+err)/2

namespace Projection

variable {M : Gram n} {margin saving J base err cap : ℝ} {v r : Vec n}

def table (p : Projection v r M J base err m) (z : Weights M margin)
        (k : 2 * allowance r z.c < saving) : Energy n m J base err margin saving where
    Z := p.Z
    w := z.w
    c := z.c
    t i := v i / z.w i
    r := r
    D := p.D
    bound := p.nonnegative
    weights := z.positive
    fractions := z.spare
    observation j := by
        simp only [mul_div_cancel₀ _ (z.positive _).ne']
        exact p.observation j
    rows i := (Finset.sum_le_sum fun k _ =>
        mul_le_mul_of_nonneg_right (p.majorant i k) (z.positive k).le).trans (z.test i)
    allowance := k
    difference := by
        simp only [mul_div_cancel₀ _ (z.positive _).ne']
        exact p.loss

variable (p : Projection v r M J base err m) (w : Weights M margin)

include p w

theorem coordinate (h : 0 ≤ margin) (e : J ≤ cap) (i : Fin n) :
        v i ≤ radius r w.c (cap-base+err) i := by
    let b := 2*allowance r w.c + 1
    let a := p.table w (show 2*allowance r w.c < b by unfold b; linarith)
    have l (j) : 0 < 1-w.c j := h.trans_lt (w.spare j)
    have k := Contact.receiver_energy a.Z a.w a.t a.c a.r a.D J base err
        a.bound a.weights (fun j => by change w.c j < 1; linarith only [l j])
        a.observation a.rows a.difference
    have u := Contact.receiver_coordinate (fun j => a.w j*a.t j) a.r
        (fun j => 1-a.c j) ((cap-base+err)/2 + allowance r w.c)
        l (k.trans (add_le_add (by linarith only [e]) le_rfl)) i
    change w.w i * (v i / w.w i) ≤ radius r w.c (cap-base+err) i at u
    rwa [mul_div_cancel₀ _ (w.positive _).ne'] at u

end Projection

end Frozen

namespace Frozen

variable {A : Cloud} {B a h x y z R u v η : ℝ} {m n : ℕ}
variable {S : Set ℝ} {s : ℝ → ℝ} {p : Policy}

variable {T : Cuts n} {P : Model n m}

variable {X : Layout n} {r : Fees n} {c : Column n} {i : Slot n} {j : Fin m}
variable {W : Windows n}

/-! From scalar cell tests to the exact finite energy object. The
competitor supplies only the physical coordinates and the signed innovations. -/

/-- Joint cells use one cut and start vector for every observation.
The row products are bounded before taking the weighted sum. -/
structure MatrixCells (P : Model n m) (W : Windows n)
        (B base margin saving : ℝ) (r : Fees n) (M : Gram (n+1+n)) : Prop where
    reference : base ≤ P.base
    price : ∀ X, W.accepts X → valid X.cuts P.R → PriceTests P X r B
    matrix : ∀ X, W.accepts X → valid X.cuts P.R → ∃ C : Fin m → Column n,
        (∀ j, ColumnTests P X r j (C j)) ∧
        ∀ i k, (∑ j, (C j).Z r P.h i * (C j).Z r P.h k) ≤ M i k
    rows : ∃ w : Weights M margin, 2 * allowance r.linear w.c < saving

structure Fit (P : Model n m) (W : Windows n) (X : Layout n) (s : ℝ → ℝ)
        : Prop extends Inside P X s where
    within : W.accepts X

variable {M : Gram (n+1+n)} {base margin saving : ℝ}
variable (t : MatrixCells P W B base margin saving r M)
variable (b : 0 < B) (h₀ : 0 < P.R) (vt : valid P.cuts P.R)
variable (g : GridTest m P.h B a η)
variable (d : Fit P W X p.signal) (k : Regular p) (o : OddCanonical p)

include t b h₀ vt g d k o

theorem gram :
        Nonempty (Projection (coordinates P X r p.signal) r.linear M (cost p).toReal base η m) := by
    obtain ⟨C,f,i⟩ := t.matrix X d.within d.pieces
    have l := t.price X d.within d.pieces
    exact ⟨⟨fun j => (C j).Z r P.h,gain (retainedCloud p h₀) P.h P.g,
        fun j => (f j).sign,fun j => projection d.toInside l k o h₀ vt (f j) g.pitch,
        i,difference d.toInside l k o h₀ vt g t.reference b⟩⟩

theorem certified :
        Nonempty (Energy (n+1+n) m (cost p).toReal base η margin saving) := by
    obtain ⟨proof⟩ := gram t b h₀ vt g d k o
    obtain ⟨w,q⟩ := t.rows
    exact ⟨proof.table w q⟩

end Frozen

namespace Frozen

open Reference

variable {p : Policy} {a : Chart} {l : Bool} {x y z : ℝ} {n m : ℕ} {P : Model n m}
variable {X : Layout n} {i : Slot n}

/-! Almost-everywhere reflection forces the first two cuts to agree in
magnitude. The argument needs only the closed region and integer endpoints. -/

theorem middle_height : signal 0 0 (base 0) ≤ 0.12 := by
    have k : Panel.size 0 = 117000121786101 := by
        simp only [Panel.size,Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty,add_zero]
        rfl
    have d := (abs_le.mp (Panel.range_signal 0
        (right_mem_Icc.mpr (show prev 0 0 ≤ base 0 by
            linarith only [Panel.nominal_width 0])))).2
    rw [Panel.amp_scaled,k,Panel.center,Panel.scaled,
        show Panel.coefficient 0 0 = 0 from rfl] at d
    norm_num at d
    linarith

theorem first_height : 6 < signal 1 0 (prev 1 0) := by
    have k : Panel.atLeft 1 = 6451614382698646 := by
        simp only [Panel.atLeft,Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty,
            add_zero]
        rfl
    have l : signal 1 0 (prev 1 0) = (Panel.atLeft 1:ℝ) / 10^15 := by
        rw [Panel.start_signal]
        simp only [Panel.atLeft,Int.cast_sum,Int.cast_mul,Int.cast_pow,Int.cast_neg,
            Int.cast_one,Finset.sum_div,Panel.scaled,div_mul_eq_mul_div]
    rw [l,k]
    norm_num

theorem near_middle (h : Root p a) (l : Bool) :
        before p l (a.t l) < 1 ∧ 5 < after p l (a.t l) := by
    have b := h.core.sides l
    have k : -a.t (!l) < a.t l := by linarith only [b.first.1,(h.core.sides (!l)).first.1]
    have w : a.t l < a.v l := by
        have t : 6 ≤ a.v l - a.t l := b.length 1
        linarith
    have f : |phase a.toSix l| ≤ 1e-7 := by
        unfold phase
        split <;> simpa only [abs_neg] using h.core.phase
    have j : nominal 0 (-a.t (!l)) (a.t l) (a.t l) = base 0 := by
        simp only [nominal,if_true]
        rw [mul_comm, mul_div_cancel_right₀ _ (sub_ne_zero.mpr k.ne')]
        ring
    have r : nominal 1 (a.t l) (a.v l) (a.t l) = prev 1 0 := by
        have e := Panel.nominal_width 1
        simp only [nominal,if_neg (by decide : (1:Index) ≠ 0),if_pos (by linarith :
            a.t l ≤ a.t l+(base 1-prev 1 0-1)),sub_self,add_zero]
    have u : |trace p l (-a.t (!l)) (a.t l) (a.t l)-phase a.toSix l -
            signal 0 0 (nominal 0 (-a.t (!l)) (a.t l) (a.t l))| ≤ 1e-7 :=
        b.profiles 0 _ ⟨k.le,le_rfl⟩
    have v : |trace p l (a.t l) (a.v l) (a.t l)-phase a.toSix l -
            signal 1 0 (nominal 1 (a.t l) (a.v l) (a.t l))| ≤ 1e-7 :=
        b.profiles 1 _ ⟨le_rfl,w.le⟩
    rw [j,trace,if_neg k.ne',if_pos rfl] at u
    rw [r,trace,if_pos rfl] at v
    exact ⟨by linarith only [(abs_le.mp u).2,(abs_le.mp f).2,middle_height],
        by linarith only [(abs_le.mp v).1,(abs_le.mp f).1,first_height]⟩

theorem center_fixed (h : Root p a) (o : OddCanonical p) : a.t true = a.t false := by
    have k (l : Bool) : a.t (!l) ≤ a.t l := by
        by_contra! b
        have d : enc p l =ᵐ[source] enc p (!l) := by
            cases l
            · exact o.1
            exact o.1.symm
        let μ := source.restrict (Ioo (a.t l) (a.t (!l)))
        haveI : NeZero μ := ⟨by
            have t := source_Ioo b
            intro i
            rw [Measure.real_def,← Measure.restrict_apply_univ] at t
            change 0 < (μ univ).toReal at t
            simp [i] at t⟩
        obtain ⟨x,e,f⟩ := ((ae_restrict_mem measurableSet_Ioo).and
            (ae_restrict_of_ae d) : ∀ᵐ x ∂μ, x ∈ Ioo (a.t l) (a.t (!l)) ∧
                enc p l x = enc p (!l) x).exists
        have j : after p l (a.t l) ≤ before p (!l) (a.t (!l)) :=
            ((h.equations.ordered_side l).rightLim_le e.1).trans
                (f.trans_le ((h.equations.ordered_side (!l)).le_leftLim e.2))
        linarith only [(near_middle h l).2,(near_middle h (!l)).1,j]
    exact le_antisymm (k false) (k true)

/-! The two closed position boxes and their outgoing-action cells.
Each start is preserved across the entire observation grid. -/

def innerWindows (k : Fin 5) :=
    (base k.castSucc - cutRadius k.castSucc,base k.castSucc + cutRadius k.castSucc)

def narrow : Windows 6 where
    cuts := Fin.snoc innerWindows (40.312,40.432)
    starts := Fin.snoc (fun _ => (0,0)) (44.441,44.709)

def wider : Windows 7 where
    cuts := Fin.snoc (Fin.snoc innerWindows (40.36884,40.37449)) (49.353,49.534)
    starts := Fin.snoc (Fin.snoc (fun _ => (0,0)) (44.57489,44.60836)) (53.867,54.144)

def front (p : Policy) (a : Chart) : Layout 6 where
    cuts := a.atCut false
    outgoing := Fin.snoc (fun _ => 0) (after p false (a.h false))

def secondView (p : Policy) (a : Chart) : Layout 7 where
    cuts := Fin.snoc (a.atCut false) (seventhCut a)
    outgoing := Fin.snoc (front p a).outgoing (seventhAction p a)

theorem included (h : Root p a) (k : Fin 5) :
        a.atCut false k.castSucc ∈ Icc (innerWindows k).1 (innerWindows k).2 := by
    obtain ⟨l,r⟩ := abs_le.mp ((h.core.sides false).cut k.castSucc)
    unfold innerWindows
    constructor <;> dsimp only <;> linarith

theorem narrow_box (h : Root p a) : narrow.accepts (front p a) := by
    constructor
    · intro k
      cases k using Fin.lastCases with
      | last =>
          obtain ⟨e,f⟩ := (h.core.sides false).sixth
          change a.h false ∈ Icc (40.312:ℝ) 40.432
          constructor <;> linarith
      | cast j => simpa only [front,narrow,Fin.snoc_castSucc] using included h j
    intro i
    cases i using Fin.lastCases with
    | last => exact (h.core.sides false).action
    | cast j => simp [front,narrow]

theorem wide_box (h : Root p a) (k : SeventhInput p a) (e : Seventh p a) :
        wider.accepts (secondView p a) := by
    constructor
    · intro j
      cases j using Fin.lastCases with
      | last => exact Ioo_subset_Icc_self e.cut
      | cast j =>
          simp only [secondView,wider,Fin.snoc_castSucc]
          cases j using Fin.lastCases with
          | last => exact Ioo_subset_Icc_self k.sixth
          | cast i => simpa only [Fin.snoc_castSucc] using included h i
    intro j
    cases j using Fin.lastCases with
    | last => exact Ioo_subset_Icc_self e.action
    | cast j =>
        simp only [secondView,wider,Fin.snoc_castSucc]
        cases j using Fin.lastCases with
        | last => exact Ioo_subset_Icc_self k.action
        | cast i => simp [front]

theorem outer (h : Root p a) (n : ℕ) (k : x ∈ Ioo (a.cut false n) (a.cut false (n+1))) :
        p.signal x ∈ Icc (after p false (a.cut false n))
            (after p false (a.cut false n) + (x-a.cut false n)/23) := by
    have l := (h.geometry false n).lip x ⟨k.1.le,k.2.le⟩ (a.cut false n)
        ⟨le_rfl,(k.1.trans k.2).le⟩
    simp only [trace,if_neg k.1.ne',if_neg k.2.ne,if_true,abs_of_pos (sub_pos.mpr k.1)] at l
    exact ⟨h.equations.ordered.rightLim_le k.1,by
        change enc p false x ≤ _
        linarith only [k.1,(abs_le.mp l).2]⟩

/-! Transport the first six physical intervals into the scalar boxes.
The half-central band still uses the full central normalization. -/

theorem inner (h : Root p a) (o : OddCanonical p) (b : i.val < 6)
        (t : stop X.cuts P.R i = a.atCut false ⟨i.val,b⟩)
        (w : (if i.val = 0 then -stop X.cuts P.R i else start X.cuts i) =
            a.atPrev false ⟨i.val,b⟩) (s : 0 ≤ start X.cuts i)
        (v : x ∈ part X.cuts P.R i) :
        X.box P.R i x (p.signal x) := by
    let k : Index := ⟨i.val,b⟩
    have f : phase a.toSix false = 0 := by simp [phase,midpoint,center_fixed h o]
    have j : a.atPrev false k < x := by
        rw [← w]
        split
        · linarith only [s,v.1,v.2]
        exact v.1
    have p₀ : x < a.atCut false k := v.2.trans_eq t
    have e := (h.core.sides false).profiles k x ⟨j.le,p₀.le⟩
    rw [centered,trace,if_neg j.ne',if_neg p₀.ne,f,sub_zero] at e
    unfold Layout.box
    rw [dif_pos b]
    dsimp only
    rw [w,t]
    exact e

theorem begin_nonneg (h : valid X.cuts P.R) (j : Slot n) :
        0 ≤ start X.cuts j := by
    induction j using Fin.induction with
    | zero => simp [start]
    | succ i k =>
        have e : start X.cuts i.succ = stop X.cuts P.R i.castSucc := by
            simp [start,stop]
        rw [e]
        exact k.trans (h _).le

theorem central_inputs (h : Root p a) (e : 0 < a.t false)
        (b : i.val < 6)
        (t : stop X.cuts P.R i = a.atCut false ⟨i.val,b⟩)
        (w : i.val ≠ 0 → start X.cuts i = a.atPrev false ⟨i.val,b⟩) :
        start X.cuts i < stop X.cuts P.R i := by
    rw [t]
    by_cases u : i.val = 0
    · have z : i = 0 := Fin.ext u
      subst i
      rw [start,Fin.cons_zero]
      exact e
    rw [w u]
    linarith only [(h.core.sides false).length ⟨i.val,b⟩]

theorem left_match (h : Root p a) (o : OddCanonical p) (b : i.val < 6)
        (t : stop X.cuts P.R i = a.atCut false ⟨i.val,b⟩)
        (w : i.val ≠ 0 → start X.cuts i = a.atPrev false ⟨i.val,b⟩) :
        (if i.val = 0 then -stop X.cuts P.R i else start X.cuts i) =
            a.atPrev false ⟨i.val,b⟩ := by
    split
    · rename_i q
      have j : (⟨i.val,b⟩ : Index) = 0 := Fin.ext q
      rw [t,j]
      change -a.t false = -a.t true
      rw [center_fixed h o]
    exact w ‹_›

theorem six_left (a : Chart) (T : Cuts n) (r : ℝ)
        (h : ∀ i : Slot n, ∀ b : i.val < 6, stop T r i = a.atCut false ⟨i.val,b⟩)
        (i : Slot n) (b : i.val < 6) :
        i.val ≠ 0 → start T i = a.atPrev false ⟨i.val,b⟩ := by
    intro u
    cases i using Fin.cases with
    | zero => exact False.elim (u rfl)
    | succ i =>
        rw [show start T i.succ = stop T r i.castSucc by simp [start,stop],
            h i.castSucc (by change i.val < 6; change i.val + 1 < 6 at b; omega),Six.atPrev,
            if_neg (show (⟨i.succ.val,b⟩ : Index) ≠ 0 from fun q =>
                u (congrArg Fin.val q))]
        congr 1
        apply Fin.ext
        change i.val = (6-1+(i.val+1))%6
        change i.val + 1 < 6 at b
        omega

/-! Odd canonical roots give the smaller partition. The seventh
localization and the strict eighth-cut bound give the larger one. -/

def Aligned (a : Chart) (P : Model n m) (X : Layout n) :=
    ∀ i : Slot n, ∀ b : i.val < 6, stop X.cuts P.R i = a.atCut false ⟨i.val,b⟩

theorem Aligned.order (w : Aligned a P X) (h : Root p a) (b : i.val < 6) :
        start X.cuts i < stop X.cuts P.R i :=
    central_inputs (X := X) (P := P) h (by linarith only [(h.core.sides false).first.1])
        b (w i b) (six_left a X.cuts P.R w i b)

theorem Aligned.enter (w : Aligned a P X) (h : Root p a) (o : OddCanonical p)
        (d : valid X.cuts P.R) (b : i.val < 6)
        (v : x ∈ part X.cuts P.R i) : X.box P.R i x (p.signal x) :=
    inner (P := P) h o b (w i b)
        (left_match (P := P) (X := X) h o b (w i b) (six_left a X.cuts P.R w i b))
        (begin_nonneg (P := P) (X := X) d i) v

theorem fit_small (h : Root p a) (o : OddCanonical p)
        (k : a.h false < 47.55 ∧ 47.55 < a.cut false 1) :
        Fit small narrow (front p a) p.signal := by
    have j : Aligned a small (front p a) := by
        intro i b
        cases i using Fin.lastCases with
        | last => exact False.elim (Nat.lt_irrefl _ b)
        | cast i => rw [stop,Fin.snoc_castSucc]; rfl
    have e : valid (front p a).cuts small.R := by
        intro i
        cases i using Fin.lastCases with
        | last => exact k.1
        | cast i => exact j.order h i.isLt
    refine ⟨⟨e,?_⟩,narrow_box h⟩
    intro i x v
    cases i using Fin.lastCases with
    | cast i => exact j.enter h o e i.isLt v
    | last =>
        change x ∈ Ioo (a.h false) 47.55 at v
        have y := outer h 0 (x := x)
        rw [a.start] at y
        exact y ⟨v.1,v.2.trans k.2⟩

theorem fit_large (h : Root p a) (o : OddCanonical p)
        (v : SeventhInput p a) (w : Seventh p a) (s : 57.55 < a.cut false 2) :
        Fit large wider (secondView p a) p.signal := by
    have j : Aligned a large (secondView p a) := by
        intro i b
        cases i using Fin.lastCases with
        | last => exact False.elim (by change 7 < 6 at b; omega)
        | cast i =>
            cases i using Fin.lastCases with
            | last => exact False.elim (Nat.lt_irrefl _ b)
            | cast i =>
                simp only [stop,secondView,Fin.snoc_castSucc]
                rfl
    have e : valid (secondView p a).cuts large.R := by
        intro i
        cases i using Fin.lastCases with
        | last => change seventhCut a < 57.55; linarith only [w.cut.2]
        | cast i =>
            cases i using Fin.lastCases with
            | last => change a.h false < seventhCut a; linarith only [v.sixth.2,w.cut.1]
            | cast i => exact j.order h i.isLt
    refine ⟨⟨e,?_⟩,wide_box h v w⟩
    intro i x m
    cases i using Fin.lastCases with
    | last =>
        change x ∈ Ioo (seventhCut a) 57.55 at m
        exact outer h 1 ⟨m.1,m.2.trans s⟩
    | cast i =>
        cases i using Fin.lastCases with
        | last =>
            have y := outer h 0 (x := x)
            rw [a.start] at y
            exact y m
        | cast i => exact j.enter h o e i.isLt m

end Frozen

end

end Witsenhausen.Anchor

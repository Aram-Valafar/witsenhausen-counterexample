import AnchorFlux
import AnchorTripleData

/-! Uniform physical speeds at a common fractional input. Matching
through the nominal coordinates costs a separate Lipschitz error. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Distant

open Ribbon Occupied Panel Distance Reference

variable {p q : Policy} {a b : Chart} {l r : Bool} {n m : ℕ}
variable {d t x y z u v w c X Y : ℝ} {F G : Family}

open CentralNorm

theorem mix_close {k : ℝ} (a : |x-X| ≤ k) (b : |y-Y| ≤ k)
        (e : z ∈ Icc (0:ℝ) 1) : |mix x y z-mix X Y z| ≤ k := by
    rw [mix_alt,mix_alt X,add_sub_add_comm,← mul_sub,← mul_sub]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul,abs_mul,abs_of_nonneg (sub_nonneg.mpr e.2),abs_of_nonneg e.1]
    exact (add_le_add (mul_le_mul_of_nonneg_left a (sub_nonneg.mpr e.2))
        (mul_le_mul_of_nonneg_left b e.1)).trans_eq (by ring)

theorem place_close (h : Paired p a q b d) (l : Bool) (i : Index) :
        |a.atPrev l i-b.atPrev l i| ≤ d ∧ |a.atCut l i-b.atCut l i| ≤ d := by
    have s (l : Bool) (i : Index) : |a.atCut l i-b.atCut l i| ≤ d := by
        refine Fin.lastCases ?_ (fun k => ?_) i
        · exact h.edges.end_le l
        have m : 2.68*net (cutRow k) ≤ 1 := by
            fin_cases k <;> norm_num [net,cutRow,Matrix.cons_val]
        exact (h.edges.small l k).trans (by linarith only [mul_le_mul_of_nonneg_right m h.pos.le])
    refine ⟨?_,s l i⟩
    simp only [Six.atPrev]
    split
    · rw [neg_sub_neg,abs_sub_comm]
      exact s (!l) 0
    exact s l _

theorem pos_close (i : Index) (r : Bool) (k : |x-X| ≤ d) (m : |y-Y| ≤ d)
        (e : z ∈ Icc (0:ℝ) 1) : |pos i r x y z-pos i r X Y z| ≤ d := by
    have j : |splitAt i x y-splitAt i X Y| ≤ d := by
        simp only [splitAt]
        split
        · rw [← sub_div,abs_div,abs_of_pos (by norm_num : (0:ℝ) < 2),add_sub_add_comm]
          linarith only [abs_add_le (x-X) (y-Y),k,m]
        rwa [add_sub_add_right_eq_sub]
    cases r
    · exact mix_close k j e
    exact mix_close j m e

def coreNode (p : Policy) (a : Chart) (l r : Bool) (i : Index) (c : ℝ) :=
    sideNode p l r (a.atPrev (lane l r) i) (a.atCut (lane l r) i) c

theorem core_speed (h : Paired p a q b d) (l : Bool) (i : Index) (e : z ∈ Icc (0:ℝ) 1) :
        |trace p l (a.atPrev l i) (a.atCut l i) (mix (a.atPrev l i) (a.atCut l i) z)-
         trace q l (b.atPrev l i) (b.atCut l i) (mix (b.atPrev l i) (b.atCut l i) z)| ≤
         (if i = 5 then 0.192 else 0.211)*d := by
    have u : Valid i (a.atPrev l i) (a.atCut l i) := h.edges.one.valid l i
    have v : Valid i (b.atPrev l i) (b.atCut l i) := h.edges.two.valid l i
    have m := mix_mem (u.1.trans u.2).le e
    have k := mix_mem (v.1.trans v.2).le e
    obtain ⟨r,y,w,g⟩ := u.cover m
    obtain ⟨j,o⟩ := place_close h l i
    have f := pos_close i r j o w
    have s := mix_close j o e
    rw [g] at f
    have n := (h.two.core.sides l).lip i _ (cast_mem v r w) _ k
    have b₀ : |pos i r (b.atPrev l i) (b.atCut l i) y-
            mix (b.atPrev l i) (b.atCut l i) z| ≤ 2*d := by
        rw [abs_le]
        constructor <;> linarith only [(abs_le.mp s).1,(abs_le.mp s).2,
            (abs_le.mp f).1,(abs_le.mp f).2]
    have c : net (shapeRow i (coord i r y)) ≤ 0.041001 := by
        have y (j : Inner) : net j ≤ 0.041001 := by
            fin_cases j <;> norm_num [net,Matrix.cons_val]
        exact y _
    have a₀ := (h.close l i r w).trans
        (mul_le_mul_of_nonneg_left (add_le_add_right c _) (show 0 ≤ 2.68*d by
            have := h.pos; positivity))
    change |trace p l (a.atPrev l i) (a.atCut l i) (pos i r (a.atPrev l i) (a.atCut l i) y)-
        trace q l (b.atPrev l i) (b.atCut l i) (pos i r (b.atPrev l i) (b.atCut l i) y)| ≤ _
        at a₀
    rw [g] at a₀
    exact (abs_sub_le _ _ _).trans ((add_le_add a₀ n).trans (by
        split <;> linarith only [h.pos,b₀]))

end Lateral.Distant

namespace Lateral.Distant

open Ribbon Occupied Panel Distance Reference

variable {p q : Policy} {a b : Chart} {l r : Bool} {n m : ℕ}
variable {d t x y z u v w c X Y : ℝ} {F G : Family}

/-! The three nearest intervals are specified by four physical cuts
and the outgoing actions. The endpoints have separate scales. -/

structure View extends Triple where
    W : ℝ

def view (p : Policy) (a : Chart) (l : Bool) (n : ℕ) : View :=
    ⟨band p a l n,a.cut l (n+2)⟩

structure Exact (j : View) : Prop where
    zone : Zone j.toTriple
    past : 7.24 ≤ j.T-j.S
    after : 7.24 ≤ j.W-j.V
    span : j.W ≤ 1.372*j.V
    width : j.W-j.V ≤ 1.24*1.97*j.E
    decay : 13.9 ≤ exponent j.V j.W

structure Travel (j k : View) (t : ℝ) : Prop where
    lhs : Exact j
    rhs : Exact k
    pos : 0 < t
    S : |j.S-k.S| ≤ t/24
    T : |j.T-k.T| ≤ t
    V : |j.V-k.V| ≤ 24*t
    W : |j.W-k.W| ≤ 576*t
    prior : |j.B-k.B| ≤ t/24
    current : |j.b-k.b| ≤ t
    next : |j.next-k.next| ≤ 24*t

theorem focus (h : Root p a) (l : Bool) (n : ℕ) : Exact (view p a l n) := by
    let j := band p a l n
    let k := band p a l (n+1)
    have u := root_zone h l n
    have v : Zone k := root_zone h l (n+1)
    have i := region h l n (c := j.c)
        ⟨le_trans (by norm_num) u.here.cross.1,le_rfl⟩
    refine ⟨u,i.past,v.length,?_,?_,v.fall⟩
    · change k.V ≤ 1.372*k.T
      linarith only [v.next.step.2,v.next.distance.2]
    change k.V-k.T ≤ 1.24*1.97*k.D
    linarith only [v.next.step.2,v.next.earlier.1,v.here.offset.2,v.here.distance.1]

theorem steps (h : Paired p a q b d) (l : Bool) (n : ℕ) :
        Travel (view p a l n) (view q b l n) (Distance.scale d n) := by
    have s := scale_pos h.pos n
    obtain ⟨i,j⟩ := past_rates h l n
    obtain ⟨k,g⟩ := h.bounds l (n+1)
    have o := (h.bounds l (n+2)).2
    rw [scale_succ] at k g
    rw [scale_succ,scale_succ] at o
    refine ⟨focus h.one l n,focus h.two l n,s,?_,(h.bounds l n).2,g,?_,?_,
        (h.bounds l n).1,k⟩
    · unfold view
      split at j <;> linarith only [j,s]
    · exact o.trans_eq (by ring)
    unfold view
    split at i <;> linarith only [i,s]

inductive Part
    | previous | current | next

structure Strip where
    L : ℝ
    R : ℝ
    offset : ℝ

namespace View

def strip (j : View) : Part → Strip
    | .previous => ⟨j.S,j.T,-j.D⟩
    | .current => ⟨j.T,j.V,0⟩
    | .next => ⟨j.V,j.W,j.E⟩

def Permit (j : View) (u : ℝ) := 0 ≤ u ∧ u ≤ (j.V-j.T)/23

end View

/-- The affine next-band comparison pays for the width change only
at the fraction of the interval already traversed. -/
def Part.cap : Part → ℝ → ℝ
    | .previous,_ => 1.192
    | .current,_ => 1.42
    | .next,z => 32.68+600*z/23

def Strip.node (s : Strip) (x v : ℝ) : Node :=
    ⟨mix s.L s.R x,v,s.R-s.L⟩

def Strip.probe (s : Strip) (r a x v : ℝ) : Prop :=
    v ∈ Icc s.offset (s.offset+(s.R-s.L)*x/23) ∧
    |v-a| ≤ |(s.R-s.L)*(x-r)|/23 ∧ (x ≤ r → v ≤ a) ∧ (r ≤ x → a ≤ v)

def Strip.length (s : Strip) := s.R-s.L

def Strip.along (s r : Strip) (t z : ℝ) : Strip :=
    ⟨cast t s.L r.L z,cast t s.R r.R z,cast t s.offset r.offset z⟩

def Strip.decay (s : Strip) (y : ℝ) :=
    (s.L/25-max (y-s.offset) 0/23)*s.length

/-- Include the fractional first moment in the same supporting inequality
as the four flux components. This retains correlation with the velocities
of the moving strip, including the Jacobian. -/
def support (i : Part) (s r : Strip) (t z y : ℝ) (f : Flux) :=
    ∃ M : ℝ, (0 < t → z ∈ Icc 0 t → 0 < (s.along r t z).decay y →
        (s.along r t z).decay y*M ≤ f.mass) ∧
    ∀ x ∈ Icc (0:ℝ) 1, ∃ a b : ℝ, ∀ (k : Flux) (c : ℝ),
        Quad.Below Shape.uniform (fun w h => ∃ v u : ℝ, s.probe x a w v ∧ r.probe x b w u ∧
            |v-u| ≤ i.cap w*t ∧
            let F := flow (s.node w v) (r.node w u) t z y
            h = k.dot F+c*(w*F.mass)) (k.dot f+c*M)

end Lateral.Distant

namespace Lateral.Distant

open Ribbon Occupied Panel Distance Reference

variable {p q : Policy} {a b : Chart} {l r : Bool} {n m : ℕ}
variable {d t x y z u v w c X Y : ℝ} {F G : Family}

variable {j k : View} {i : Part} {f g : Flux}

/-! A common reference point couples two traces under all four tests.
Each trace stays monotone with slope at most one twenty-third. -/

def track (p : Policy) (a : Chart) (l : Bool) (n : ℕ) (i : Part) :=
    let j := view p a l n
    sideNode p l false (j.strip i).L (j.strip i).R j.b

def nearby (p : Policy) (a : Chart) (q : Policy) (b : Chart)
        (l : Bool) (n : ℕ) (t : ℝ) (i : Part) :=
    feed (track p a l n i) (track q b l n i) t

theorem track_facts (h : Root p a) (l : Bool) (n : ℕ) (i : Part) :
        let j := view p a l n
        let s := j.strip i
        s.L < s.R ∧ PhysicalLip p l s.L s.R (1/23) ∧
            after p l s.L-j.b = s.offset := by
    cases i
    · exact ⟨root_ord h l n,root_lip h l n,(neg_sub _ _).symm⟩
    · exact ⟨(physical_root h l n).hi,(physical_root h l n).here,sub_self _⟩
    exact ⟨(physical_root h l (n+1)).hi,(physical_root h l (n+1)).here,rfl⟩

theorem track_arc (h : Root p a) (l : Bool) (n : ℕ) (i : Part) :
        Arc (track p a l n i) :=
    have k := track_facts h l n i
    side_arc (r := false) (l := l) k.2.1 k.1 _

theorem nearby_join (h : Paired p a q b d) (l : Bool) (n : ℕ) (i : Part) (e : 0 < t) :
        let j := view p a l n
        let k := view q b l n
        Joined p q l j.b k.b t (j.strip i).L (j.strip i).R (k.strip i).L (k.strip i).R
            (nearby p a q b l n t i) :=
    have x := track_facts h.one l n i
    have y := track_facts h.two l n i
    panel_join (r := false) (l := l) h.one.equations h.two.equations e x.2.1 y.2.1 x.1 y.1 _ _

theorem track_at (h : Root p a) (l : Bool) (n : ℕ) (i : Part) (x : ℝ) :
        let s := (view p a l n).strip i
        (track p a l n i x).v = s.offset + rel p l s.L s.R ((s.R-s.L)*x) := by
    obtain ⟨_,_,k⟩ := track_facts h l n i
    dsimp only
    rw [← k]
    simp only [track,sideNode,orient,lane,Bool.false_eq_true,if_false,rel]
    ring

theorem probe_track (h : Root p a) (l : Bool) (n : ℕ) (i : Part)
        (_e : x ∈ Icc (0:ℝ) 1) (w : u ∈ Icc (0:ℝ) 1) :
        ((view p a l n).strip i).probe x (track p a l n i x).v u (track p a l n i u).v := by
    let s := (view p a l n).strip i
    obtain ⟨o,m,_⟩ := track_facts h l n i
    have f := flat (h.equations.ordered_side l) m o
    have g : 0 ≤ s.R-s.L := sub_nonneg.mpr o.le
    have b := f.cap (mul_nonneg g w.1)
    rw [track_at h l n i x,track_at h l n i u]
    refine ⟨⟨le_add_of_nonneg_right b.1,add_le_add le_rfl b.2⟩,?_,?_,?_⟩
    · rw [add_sub_add_left_eq_sub,mul_sub]
      exact f.slope _ _
    · exact fun k => add_le_add le_rfl (f.ordered (mul_le_mul_of_nonneg_left k g))
    exact fun k => add_le_add le_rfl (f.ordered (mul_le_mul_of_nonneg_left k g))

/-! The current-band speed cancels the velocity of its outgoing
action. The other two bounds keep that term and their own scale ratios. -/

theorem local_relative (h : Paired p a q b d) (l : Bool) (n : ℕ)
        (e : z ∈ Icc (0:ℝ) 1) :
        |displacement p a l n (a.len l n*z) - displacement q b l n (b.len l n*z)| ≤
            1.42 * Distance.scale d n := by
    let x := a.len l n*z
    let y := b.len l n*z
    let r := min x y
    have i := relpos h.one l n e
    have j := relpos h.two l n e
    have g : r ≤ x := min_le_left _ _
    have k : r ≤ y := min_le_right _ _
    have w : 0 ≤ r := le_min i.1 j.1
    have s := h.shape w l n (g.trans i.2) (k.trans j.2)
    have u := disp_lip h.one i ⟨w,g.trans i.2⟩
    have v := disp_lip h.two j ⟨w,k.trans j.2⟩
    have b₀ := scale_pos h.pos n
    have m := mul_le_mul_of_nonneg_right (min_le_right r 8) b₀.le
    have f : |x-y| ≤ 25*Distance.scale d n := by
        unfold x y
        rw [← sub_mul,abs_mul,abs_of_nonneg e.1]
        exact (mul_le_of_le_one_right (abs_nonneg _) e.2).trans (h.length l n)
    have a₀ : |x-r|+|y-r| = |x-y| := by
        unfold r
        rcases le_total x y with o|o
        · simp [min_eq_left o,abs_sub_comm y x]
        simp [min_eq_right o]
    change |displacement p a l n x-displacement q b l n y| ≤ _
    rw [abs_le]
    constructor <;> linarith only [a₀,(abs_le.mp s).1,(abs_le.mp s).2,
        (abs_le.mp u).1,(abs_le.mp u).2,(abs_le.mp v).1,(abs_le.mp v).2,b₀,m,f]

theorem outer_track (h : Root p a) (l : Bool) (n : ℕ) (e : z ∈ Icc (0:ℝ) 1) :
        let A := layer p a l n z
        (track p a l n .current z).v = displacement p a l n (a.len l n*z) ∧
        (track p a l n .next z).v = (layer p a l (n+1) z).v-after p l (a.cut l n) ∧
        (track p a l (n+1) .previous z).v = A.v-after p l (a.cut l (n+1)) := by
    dsimp only [track,view,View.strip,band,atCuts,sideNode,lane,orient,Chart.prev,
        Bool.false_eq_true,if_false,layer,nodeAt,Distance.displacement,Chart.len]
    rw [locate (advancing h l (Nat.lt_succ_self n)) e,
        locate (advancing h l (Nat.lt_succ_self (n+1))) e]
    exact ⟨rfl,rfl,rfl⟩

theorem track_speed (h : Paired p a q b d) (l : Bool) (n : ℕ) (i : Part)
        (e : z ∈ Icc (0:ℝ) 1) :
        |(track p a l n i z).v-(track q b l n i z).v| ≤ i.cap z*Distance.scale d n := by
    have m := (h.bounds l n).1
    have v := scale_pos h.pos n
    cases i with
    | current =>
        rw [(outer_track h.one l n e).1,(outer_track h.two l n e).1]
        exact local_relative h l n e
    | next =>
        rw [(outer_track h.one l n e).2.1,(outer_track h.two l n e).2.1,sub_sub_sub_comm]
        have i := relpos h.one l (n+1) e
        have j := relpos h.two l (n+1) e
        have a₀ := h.traces i j
        have b₀ := mul_le_mul_of_nonneg_right (h.length l (n+1)) e.1
        have c₀ := mul_le_mul_of_nonneg_right
            (min_le_right (min (a.len l (n+1)*z) (b.len l (n+1)*z)) 8) v.le
        rw [← sub_mul,abs_mul,abs_of_nonneg e.1,scale_succ] at a₀
        rw [scale_succ] at b₀
        apply (abs_sub _ _).trans
        apply (add_le_add a₀ m).trans
        rw [Part.cap]
        linarith only [b₀,c₀]
    | previous =>
        cases n with
        | succ n =>
            rw [(outer_track h.one l n e).2.2,(outer_track h.two l n e).2.2,sub_sub_sub_comm]
            rw [scale_succ] at m v ⊢
            exact (abs_sub _ _).trans (by rw [Part.cap]; linarith only
                [(layer_speed h l n e).2.1,m,v])
        | zero =>
            simp only [track,view,View.strip,band,atCuts,sideNode,lane,orient,Chart.prev,
                Bool.false_eq_true,if_false,a.start,b.start,Distance.scale,pow_zero,one_mul] at m ⊢
            have k := fifth_valid h.one l
            have w := fifth_valid h.two l
            rw [locate (k.1.trans k.2) e,locate (w.1.trans w.2) e,sub_sub_sub_comm]
            have g := core_speed h l 5 e
            rw [if_pos rfl] at g
            exact (abs_sub _ _).trans ((add_le_add g m).trans (by rw [Part.cap]; linarith))

end Lateral.Distant

namespace Lateral.Distant

open Ribbon Occupied Panel Distance Reference

variable {p q : Policy} {a b : Chart} {l r : Bool} {n m : ℕ}
variable {d t x y z u v w c X Y : ℝ} {F G : Family}
variable {j k : View} {i : Part} {f g : Flux}

/-! Exponential domination of the conditional source coordinate on
an affine path. Only two ordered values of the signal are compared. -/

structure Strip.ArcAt (s : Strip) (P : ℝ → Node) : Prop where
    pos : 0 < s.length
    loc : ∀ x, (P x).x = s.L+s.length*x
    span : ∀ x, (P x).w = s.length
    above : ∀ x ∈ Icc (0:ℝ) 1, s.offset ≤ (P x).v
    inc : ∀ x ∈ Icc (0:ℝ) 1, ∀ y ∈ Icc (0:ℝ) 1, x ≤ y →
        (P y).v-(P x).v ∈ Icc (0:ℝ) (s.length*(y-x)/23)

namespace Strip

variable {s r : Strip} {P Q : ℝ → Node}

theorem track_shape (h : Root p a) (l : Bool) (n : ℕ) (i : Part) :
        ((view p a l n).strip i).ArcAt (track p a l n i) := by
    let j := (view p a l n).strip i
    have u : 0 < j.length := sub_pos.mpr (track_facts h l n i).1
    refine ⟨u,fun _ => rfl,fun _ => rfl,fun x e => (probe_track h l n i e e).1.1,?_⟩
    intro x hx y hy o
    obtain ⟨_,k,_,w⟩ := probe_track h l n i hx hy
    change |(track p a l n i y).v-(track p a l n i x).v| ≤ |j.length*(y-x)|/23 at k
    rw [abs_of_nonneg (sub_nonneg.mpr (w o)),
        abs_of_nonneg (mul_nonneg u.le (sub_nonneg.mpr o))] at k
    exact ⟨sub_nonneg.mpr (w o),k⟩

theorem length_along (s r : Strip) (t z : ℝ) :
        (s.along r t z).length = Ribbon.cast t s.length r.length z := by
    unfold length along Ribbon.cast Delta
    dsimp only
    ring

theorem ArcAt.along (p : s.ArcAt P) (q : r.ArcAt Q) (h : 0 < t) (e : z ∈ Icc 0 t) :
        (s.along r t z).ArcAt (fun x => mixNode (P x) (Q x) t z) := by
    obtain ⟨a,b⟩ := cast_coeff h e
    constructor
    · rw [length_along]
      exact blend_pos h e p.pos q.pos
    · intro x
      rw [length_along]
      simp only [mixNode,p.loc,q.loc,Strip.along,Ribbon.cast_eq]
      ring
    · intro x
      simp only [mixNode,p.span,q.span,length_along]
    · intro x m
      simp only [Strip.along,mixNode,Ribbon.cast_eq]
      exact add_le_add (mul_le_mul_of_nonneg_left (p.above _ m) a)
          (mul_le_mul_of_nonneg_left (q.above _ m) b)
    intro x m y k o
    have u := p.inc x m y k o
    have v := q.inc x m y k o
    simp only [mixNode,length_along,Ribbon.cast_eq]
    constructor <;> linarith only [mul_le_mul_of_nonneg_left u.1 a,
        mul_le_mul_of_nonneg_left u.2 a,mul_le_mul_of_nonneg_left v.1 b,
        mul_le_mul_of_nonneg_left v.2 b]

theorem ArcAt.fade (h : s.ArcAt P) (a : x ∈ Ioo (0:ℝ) 1)
        (b : v ∈ Ioo (0:ℝ) 1) (o : x ≤ v) (y : ℝ) :
        intensity (P v) y ≤ intensity (P x) y*Real.exp (-s.decay y*(v-x)) := by
    let r := s.L/25-max (y-s.offset) 0/23
    have q := h.pos
    have d : (P v).x-(P x).x = s.length*(v-x) := by rw [h.loc,h.loc]; ring
    have u : (P x).x ≤ (P v).x := sub_nonneg.mp (d.symm ▸ mul_nonneg q.le (sub_nonneg.mpr o))
    have e : s.L ≤ (P x).x := by
        rw [h.loc]
        exact le_add_of_nonneg_right (mul_nonneg q.le a.1.le)
    have j := Ioo_subset_Icc_self a
    have w := h.inc x j v (Ioo_subset_Icc_self b) o
    rw [← d] at w
    have k := GaussianOrder.kernel_rate u e (h.above x j) w (le_refl r)
    rw [d,show -r*(s.length*(v-x)) = -s.decay y*(v-x) by
        unfold r decay; ring] at k
    simp only [intensity,h.span]
    simp only [mul_assoc] at k ⊢
    exact mul_le_mul_of_nonneg_left k q.le

theorem ArcAt.firstMoment (h : s.ArcAt P) {w : ℝ → ℝ} (m : Continuous w)
        (b : ∀ x, w x = intensity (P x) y) (e : 0 < s.decay y) :
        s.decay y*(∫ x, x*w x ∂Shape.uniform) ≤ ∫ x, w x ∂Shape.uniform := by
    have d (x : ℝ) (a : x ∈ Ioo (0:ℝ) 1) (v : ℝ) (c : v ∈ Ioo (0:ℝ) 1) (r : x ≤ v) :
            w v ≤ w x*Real.exp (-s.decay y*(v-x)) := by
        rw [b,b x]
        exact h.fade a c r y
    have p (x : ℝ) (_ : x ∈ Ioo (0:ℝ) 1) : 0 ≤ w x := by
        rw [b,intensity,h.span]
        exact mul_nonneg (mul_nonneg h.pos.le (sourcePDF_pos _).le) (phi_pos _).le
    have j := integ (f := fun x => x*w x) (continuous_id.mul m).continuousOn
    have k := (integ m.continuousOn).const_mul (1/s.decay y)
    have l := j.sub' k
    have a := GaussianOrder.exponential_order (f := fun x => x*w x-1/s.decay y*w x)
        zero_lt_one e p d (by rwa [IntegrableOn,Measure.restrict_congr_set Ioo_ae_eq_Ioc])
        (fun x _ => by ring_nf; exact le_rfl)
    rw [setIntegral_congr_set Ioo_ae_eq_Ioc,integral_sub j k,integral_const_mul,
        one_div,← div_eq_inv_mul] at a
    rw [mul_comm,← le_div_iff₀ e]
    exact sub_nonpos.mp a

end Strip

end Lateral.Distant

namespace Lateral.Distant

open Ribbon Occupied Panel Distance Reference

variable {p q : Policy} {a b : Chart} {l r : Bool} {n m : ℕ}
variable {d t x y z u v w c X Y : ℝ} {F G : Family}

variable {j k : View} {i : Part} {f g : Flux}

/-! Finite-dimensional observation tests realized by the actual
three adjacent bands on each interpolated interval. -/

def Near (j k : View) (t z y : ℝ) (i : Part) :=
    support i (j.strip i) (k.strip i) t z y

theorem in_support (h : Paired p a q b d) (l : Bool) (n : ℕ) (z y : ℝ) (i : Part) :
        let t := Distance.scale d n
        Near (view p a l n) (view q b l n) t z y i (nearby p a q b l n t i z y) := by
    intro t
    let P := track p a l n i
    let Q := track q b l n i
    let f := fun x => flow (P x) (Q x) t z y
    have j : Continuous f := flowing (track_arc h.one l n i) (track_arc h.two l n i) t z y
    have m : Continuous (fun x => (f x).mass) := j.fst
    refine ⟨∫ x, x*(f x).mass ∂Shape.uniform,?_,?_⟩
    · intro u k d
      have w := (Strip.track_shape h.one l n i).along (Strip.track_shape h.two l n i) u k
      exact w.firstMoment m (fun _ => rfl) d
    intro x e
    refine ⟨(P x).v,(Q x).v,fun c g => ?_⟩
    obtain ⟨u,k⟩ := pool_dot j c
    have w := (integ (f := fun x => x*(f x).mass)
        (continuous_id.mul m).continuousOn).const_mul g
    refine Quad.below (u.add w) ?_ ?_
    · filter_upwards [open_ae] with v hv
      have a₀ := Ioo_subset_Icc_self hv
      exact ⟨_,_,probe_track h.one l n i e a₀,probe_track h.two l n i e a₀,
          track_speed h l n i a₀,rfl⟩
    rw [integral_add' u w,integral_const_mul]
    exact add_le_add k.le le_rfl

def three (p : Policy) (a : Chart) (q : Policy) (b : Chart)
        (l : Bool) (n : ℕ) (t : ℝ) :=
    let h := nearby p a q b l n t
    h .previous+h .current+h .next

def Three (j k : View) (t z y : ℝ) (f : Flux) :=
    ∃ a b c, Near j k t z y .previous a ∧ Near j k t z y .current b ∧
        Near j k t z y .next c ∧ f = a+b+c

theorem in_three (h : Paired p a q b d) (l : Bool) (n : ℕ) (z y : ℝ) :
        let t := Distance.scale d n
        Three (view p a l n) (view q b l n) t z y (three p a q b l n t z y) :=
    ⟨_,_,_,in_support h l n z y _,in_support h l n z y _,in_support h l n z y _,rfl⟩

theorem three_join (h : Paired p a q b d) (l : Bool) (n : ℕ) (e : 0 < t) :
        let j := view p a l n
        let k := view q b l n
        Joined p q l j.b k.b t j.S j.W k.S k.W (three p a q b l n t) :=
    ((nearby_join h l n .previous e).add (nearby_join h l n .current e)
        h.one.equations h.two.equations).add (nearby_join h l n .next e)
            h.one.equations h.two.equations

end Lateral.Distant

end

end Witsenhausen.Anchor

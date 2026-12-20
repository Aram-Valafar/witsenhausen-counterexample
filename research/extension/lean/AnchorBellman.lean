import AnchorBlocks

/-! Local certificate for the integer center search. Every check below involves
one cell or two cells. The previous price is fixed before the corner tests. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace CGrid

open Tariff Mesh

structure EndTests (r v : Tariff) (l d D : ℝ) : Prop where
    thin : -5 ≤ l → r.hi ≤ 0.08
    lower : r.hi + 2.7^2/25 < v.lo + v.branch*(d-2.7)^2
    upper : v.hi + (D-3.85)^2/25 < r.lo + r.branch*3.85^2
    inner : -2.5 ≤ l → l < 1.25 → v.hi + (D-3.75)^2/25 < r.lo + r.branch*3.75^2

structure RetainedPair (D : Table) (i j : Cell) : Prop where
    least : 187/32 ≤ j.left-i.right
    most : j.right-i.left ≤ 239/32
    small : max (D.row i.j).hi (D.row j.j).hi ≤ 0.14
    nearest : max (D.row i.j).hi (D.row j.j).hi + (j.right-i.left)^2/100 < 0.59
    left : EndTests (D.row i.j) (D.row j.j) i.left (j.left-i.right) (j.right-i.left)
    right : EndTests (D.row j.j) (D.row i.j) (-j.right) (j.left-i.right) (j.right-i.left)

def Passes (D : Table) (i j : Cell) : Prop :=
    ∀ p q : Tag, ∃ x y : Corner, baseline +
        (D.L i p x + D.R j q y + D.link i j x y + D.Q i j p q x y) < 0.166923

structure Checks (D : Table) : Prop where
    mesh : Mesh.Verified D.w
    rows : ∀ j, (D.row j).Valid
    cover : ∀ h ∈ Icc (0:ℝ) 0.305, ∃ j, h ∈ Icc (D.row j).lo (D.row j).hi
    binary : BinaryChecks D
    start : ∀ i p x, D.L i p x ≤ D.inRay i x - D.p i p * D.h i x
    finish : ∀ i p x, D.R i p x ≤ D.outRay i x - D.p i p * D.h i x
    stepL : ∀ i j : Cell, i.follows j → ∀ q, ∃ p, ∀ x y,
        D.L j q y ≤ D.L i p x + D.link i j x y + D.Q i j p q x y - D.p j q * D.h j y
    stepR : ∀ i j : Cell, i.follows j → ∀ p, ∃ q, ∀ y x,
        D.R i p x ≤ D.R j q y + D.link i j x y + D.Q i j p q x y - D.p i p * D.h i x
    endL : ∀ i : Cell, i.left < 2.5 → ∃ p, ∀ x,
        0.166923 - baseline ≤ D.L i p x + D.outRay i x
    endR : ∀ i : Cell, -2.5 < i.right → ∃ p, ∀ x,
        0.166923 - baseline ≤ D.R i p x + D.inRay i x
    pair : ∀ i j : Cell, i.follows j → i.left < 2.5 → -2.5 < j.right →
        Passes D i j → RetainedPair D i j

variable {D : Table} {a b : ℝ} {s g : ℝ → ℝ}

theorem position (a : ℝ) (ha : a ∈ Icc (-26:ℝ) 26) :
        ∃ n : Fin 1664, ((n.val:ℝ)-832)/32 ≤ a ∧ a ≤ ((n.val:ℝ)-832)/32 + 1/32 := by
    let n := ⌊32*a+832⌋₊
    have y : (n:ℝ) ≤ 32*a+832 := Nat.floor_le (by linarith [ha.1])
    have z : 32*a+832 < (n:ℝ)+1 := Nat.lt_floor_add_one _
    rcases lt_or_ge n 1664 with l|l
    · exact ⟨⟨n,l⟩,by dsimp; linarith,by dsimp; linarith⟩
    · have t : (1664:ℝ) ≤ n := by exact_mod_cast l
      exact ⟨⟨1663,by decide⟩,by norm_num; linarith,by norm_num; linarith [ha.2]⟩

theorem Checks.locate (v : Checks D) (u : Retained g a) : Nonempty (Located D g a) := by
    obtain ⟨i,hi⟩ := position _ u.2
    obtain ⟨j,hj⟩ := v.cover _ ⟨risk_nonneg _ _,u.1.height⟩
    have y : Box D ⟨i,j⟩ a (risk g a) := ⟨hi,hj⟩
    obtain ⟨m,e⟩ := y.mix_exists (v.rows j)
    exact ⟨⟨⟨i,j⟩,m,u,v.rows j,e⟩⟩

def Located.lnode (u : Located D g a) (s : ℝ → ℝ) (m : Moderate g) : CenterNode where
    mix := u.m
    T := leftSum D u.i (adjusted s g)
    incoming := underRisk g a
    outgoing := overRisk g a
    height := D.h u.i
    price k := D.p u.i (tag k)
    W k := D.L u.i (tag k)
    in_nonneg := underRisk_nonneg _ _
    out_nonneg := overRisk_nonneg _ _
    price_nonneg k := D.p_nn _ (tag k)
    height_exact := by
        rw [u.interp.ht_eq,add_comm]
        exact (split_risk m _).symm

def Located.rnode (u : Located D g a) (s : ℝ → ℝ) (m : Moderate g) : CenterNode where
    mix := u.m
    T := rightSum D u.i (adjusted s g)
    incoming := overRisk g a
    outgoing := underRisk g a
    height := D.h u.i
    price k := D.p u.i (tag k)
    W k := D.R u.i (tag k)
    in_nonneg := overRisk_nonneg _ _
    out_nonneg := underRisk_nonneg _ _
    price_nonneg k := D.p_nn _ (tag k)
    height_exact := u.interp.ht_eq.trans (split_risk m _).symm

theorem reverse_pair (m n : Center.Mix Corner) (f : Corner → Corner → ℝ) :
        n.pair m (fun y x => f x y) = m.pair n f := by
    unfold Center.Mix.pair Center.Mix.avg
    simp only [Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro x _
    apply Finset.sum_congr rfl
    intro y _
    ring

theorem Located.binary (u : Located D g a) (v : Located D g b) (f : FloorCells)
        (m : Moderate g) (z : Checks D) (l : a < b) (p q : Tag) :
        u.m.pair v.m (D.Q u.i v.i p q) ≤
        D.p u.i p * overRisk g a + D.p v.i q * underRisk g b :=
    (u.interp.binary v.interp z.binary (u.follows v f m l) p q).trans
        (signed_price m l.le (D.p_nn _ _) (D.p_nn _ _))

theorem first_prefix (v : Checks D) (f : FloorCells) (h : Moderate g) (r : Response s g)
        (u : Located D g a) (first : ∀ t, Retained g t → a ≤ t) :
        Center.Node.Prefix (u.lnode s h) := by
    apply Center.Node.Prefix.ray _ (D.inRay u.i)
    · simp only [Located.lnode]
      exact u.start f h r first
    · simp only [Located.lnode]
      exact fun k => v.start u.i (tag k)

theorem last_prefix (v : Checks D) (f : FloorCells) (h : Moderate g) (r : Response s g)
        (u : Located D g a) (last : ∀ t, Retained g t → t ≤ a) :
        Center.Node.Prefix (u.rnode s h) := by
    apply Center.Node.Prefix.ray _ (D.outRay u.i)
    · simp only [Located.rnode]
      exact u.finish f h r last
    · simp only [Located.rnode]
      exact fun k => v.finish u.i (tag k)

def leftEdge (z : Checks D) (f : FloorCells) (h : Moderate g) (s : ℝ → ℝ)
        (u : Located D g a) (v : Located D g b) (l : a < b) :
        (u.lnode s h).Edge (v.lnode s h) where
    gap := D.link u.i v.i
    binary p q := D.Q u.i v.i (tag p) (tag q)
    charge p q := u.binary v f h z l (tag p) (tag q)

def rightEdge (z : Checks D) (f : FloorCells) (h : Moderate g) (s : ℝ → ℝ)
        (u : Located D g a) (v : Located D g b) (l : a < b) :
        (v.rnode s h).Edge (u.rnode s h) where
    gap y x := D.link u.i v.i x y
    binary q p y x := D.Q u.i v.i (tag p) (tag q) x y
    charge q p := by
        rw [reverse_pair,add_comm]
        exact u.binary v f h z l (tag p) (tag q)

theorem advance_left (z : Checks D) (f : FloorCells) (h : Moderate g) (r : Response s g)
        (u : Located D g a) (v : Located D g b) (l : a < b)
        (empty : ∀ y ∈ Ioo a b, ¬Well g y) (prev : Center.Node.Prefix (u.lnode s h)) :
        Center.Node.Prefix (v.lnode s h) := by
    have ord := u.follows v f h l
    apply Center.Node.Prefix.next _ _ (leftEdge z f h s u v l) prev
    · simp only [Located.lnode,leftEdge]
      exact (u.gap v f h r empty).trans_eq (left_extend D ord _)
    · intro q
      obtain ⟨p,t⟩ := z.stepL u.i v.i ord (tag q)
      refine ⟨p.val,?_⟩
      simpa only [Located.lnode,leftEdge,tag_val] using t

theorem advance_right (z : Checks D) (f : FloorCells) (h : Moderate g) (r : Response s g)
        (u : Located D g a) (v : Located D g b) (l : a < b)
        (empty : ∀ y ∈ Ioo a b, ¬Well g y) (prev : Center.Node.Prefix (v.rnode s h)) :
        Center.Node.Prefix (u.rnode s h) := by
    have ord := u.follows v f h l
    apply Center.Node.Prefix.next _ _ (rightEdge z f h s u v l) prev
    · simp only [Located.rnode,rightEdge]
      exact (reverse_pair u.m v.m (D.link u.i v.i)).le.trans
          ((u.gap v f h r empty).trans_eq (right_extend D ord _))
    · intro p
      obtain ⟨q,t⟩ := z.stepR u.i v.i ord (tag p)
      refine ⟨q.val,?_⟩
      simpa only [Located.rnode,rightEdge,tag_val] using t

theorem compact_centers (h : Moderate g) : IsCompact {t | Retained g t} := by
    have cv : Continuous (velocity g) :=
        continuous_iff_continuousAt.mpr fun x => (velocity_deriv h x).continuousAt
    have e : {t | Retained g t} =
            ({t | risk g t ≤ 0.305} ∩ {t | velocity g t = 0}) ∩ Icc (-26:ℝ) 26 := by
        ext t
        exact ⟨fun r => ⟨⟨r.1.height,r.1.flat⟩,r.2⟩, fun r => ⟨⟨r.1.1,r.1.2⟩,r.2⟩⟩
    rw [e]
    exact isCompact_Icc.inter_left
        ((isClosed_le (risk_differentiable h).continuous continuous_const).inter
            (isClosed_eq cv continuous_const))

def Adjacent (g : ℝ → ℝ) (a b : ℝ) :=
    a < b ∧ ∀ y ∈ Ioo a b, ¬Well g y

theorem predecessor (h : Moderate g) (f : FloorCells) (u : Retained g a)
        (p : ∃ y, Retained g y ∧ y < a) :
        ∃ x, Retained g x ∧ Adjacent g x a := by
    obtain ⟨y,hy,ly⟩ := p
    have c := (compact_centers h).inter_right (isClosed_Iic (a := a-61/16))
    obtain ⟨x,⟨hx,lx⟩,e⟩ := c.exists_isGreatest
        ⟨y,hy,show y ≤ a-61/16 by linarith [hy.1.separated f h u.1 ly]⟩
    have l : x ≤ a-61/16 := lx
    refine ⟨x,hx,by linarith,?_⟩
    intro b hb w
    exact hb.1.not_ge (e ⟨⟨w,hx.2.1.trans hb.1.le,hb.2.le.trans u.2.2⟩,
        show b ≤ a-61/16 by linarith [w.separated f h u.1 hb.2]⟩)

theorem successor (h : Moderate g) (f : FloorCells) (u : Retained g a)
        (p : ∃ y, Retained g y ∧ a < y) :
        ∃ x, Retained g x ∧ Adjacent g a x := by
    obtain ⟨y,hy,ly⟩ := p
    have c := (compact_centers h).inter_right (isClosed_Ici (a := a+61/16))
    obtain ⟨x,⟨hx,lx⟩,e⟩ := c.exists_isLeast
        ⟨y,hy,show a+61/16 ≤ y by linarith [u.1.separated f h hy.1 ly]⟩
    have l : a+61/16 ≤ x := lx
    refine ⟨x,hx,by linarith,?_⟩
    intro b hb w
    exact hb.2.not_ge (e ⟨⟨w,u.2.1.trans hb.1.le,hb.2.le.trans hx.2.2⟩,
        show a+61/16 ≤ b by linarith [u.1.separated f h w hb.1]⟩)

theorem prefix_left (v : Checks D) (f : FloorCells) (h : Moderate g) (r : Response s g)
        (u : Located D g a) : Center.Node.Prefix (u.lnode s h) := by
    suffices ∀ n : ℕ, ∀ a (u : Located D g a), u.i.i.val < n →
            Center.Node.Prefix (u.lnode s h) from this 1664 a u u.i.i.isLt
    intro n
    induction n with
    | zero => exact fun _ _ l => (Nat.not_lt_zero _ l).elim
    | succ n ih =>
        intro a u hu
        by_cases first : ∀ y, Retained g y → a ≤ y
        · exact first_prefix v f h r u first
        push Not at first
        obtain ⟨b,hb,adj⟩ := predecessor h f u.retained first
        obtain ⟨w⟩ := v.locate hb
        have o := w.follows u f h adj.1
        unfold Cell.follows at o
        exact advance_left v f h r w u adj.1 adj.2 (ih b w (by omega))

theorem prefix_right (v : Checks D) (f : FloorCells) (h : Moderate g) (r : Response s g)
        (u : Located D g a) : Center.Node.Prefix (u.rnode s h) := by
    suffices ∀ n : ℕ, ∀ a (u : Located D g a), 1663-u.i.i.val < n →
            Center.Node.Prefix (u.rnode s h) from this 1664 a u (by omega)
    intro n
    induction n with
    | zero => exact fun _ _ l => (Nat.not_lt_zero _ l).elim
    | succ n ih =>
        intro a u hu
        by_cases last : ∀ y, Retained g y → y ≤ a
        · exact last_prefix v f h r u last
        push Not at last
        obtain ⟨b,hb,adj⟩ := successor h f u.retained last
        obtain ⟨w⟩ := v.locate hb
        have o := u.follows w f h adj.1
        unfold Cell.follows at o
        have := w.i.i.isLt
        exact advance_right v f h r u w adj.1 adj.2 (ih b w (by omega))

end CGrid

end

end Witsenhausen.Anchor

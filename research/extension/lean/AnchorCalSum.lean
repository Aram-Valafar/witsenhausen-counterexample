import AnchorCalBoard

/-! Sum all bands and all incident edges. The signed secant points
are chosen only after applying the rank identity. Their full endpoint
intervals are required by the finite matrix test. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

variable {n : ℕ}

theorem adjacent_sum (f g : Fin (n+1) → ℝ) :
        (∑ i, f i) + (∑ i, g i) =
        f 0 + g (Fin.last n) + ∑ j : Fin n, (g j.castSucc + f j.succ) := by
    rw [Fin.sum_univ_succ f,Fin.sum_univ_castSucc g,Finset.sum_add_distrib]
    ring

namespace Board

variable (P : Board n)

def mean (X Y : Vec (n+1)) (i : Fin (n+1)) :=
    let I := P.tile i
    let a := P.left i
    let b := P.right i
    meanCharge I.P.a I.P.b I.c I.e a.factor b.factor (avg a.H) (avg b.H) (X i) (Y i)

def Secants (X Y : Vec (n+1)) : Prop :=
    ∀ i, X i ∈ uIcc (P.tile i).P.a (P.tile i).c ∧ Y i ∈ uIcc (P.tile i).P.b (P.tile i).e

def dueL (s : ℝ → ℝ) (i : Fin (n+1)) := (P.left i).due (P.tile i) s
def dueR (s : ℝ → ℝ) (i : Fin (n+1)) := (P.right i).due (P.tile i) s

def maxShape (i : Fin (n+1)) (W : ℝ) :=
    |(P.left i).factor| * (P.left i).dev + |(P.right i).factor| * (P.right i).dev + W/25

structure Speeds (κ W S : Vec (n+1)) : Prop where
    pos : ∀ i, 0 < κ i
    transport : ∀ i, Transport (P.tile i).P.a (P.tile i).P.b (P.tile i).c (P.tile i).e (W i)
    shape : ∀ i, P.maxShape i (W i) ≤ S i

def movement (s : ℝ → ℝ) (i : Fin (n+1)) :=
    let I := P.tile i
    I.m*walk I.c I.e (I.signal s)

def expense (κ S X Y : Vec (n+1)) (i : Fin (n+1)) :=
    absorb (P.tile i).m (κ i) (P.mean X Y i) (S i)

variable {P} {s : ℝ → ℝ} {l r : Vec (n+1)}

def Live.pop (a : P.Live s l r) (i : Fin (n+1)) := (a.band i).pop
def Live.edge (a : P.Live s l r) (j : Fin n) := (a.pop j.castSucc).C (a.pop j.succ)

def Live.ordered (a : P.Live s l r) :=
    (∑ i, P.movement s i) + (a.pop 0).D/2 + (a.pop (Fin.last n)).D/2 + ∑ j, a.edge j

variable {E : ℝ} {κ W S : Vec (n+1)}

theorem Plan.band (p : P.Plan E) (a : P.Live s l r) (b : P.Speeds κ W S) (i : Fin (n+1)) :
        ∃ X ∈ uIcc (P.tile i).P.a (P.tile i).c, ∃ Y ∈ uIcc (P.tile i).P.b (P.tile i).e,
        P.anchor i E + P.kept κ s i - P.expense κ S (fun _ => X) (fun _ => Y) i ≤
            P.movement s i + P.dueL s i + P.dueR s i := by
    have k := p.nominal i
    have z := a.band i
    obtain ⟨u,v⟩ := p.slots a i
    have j : |(P.left i).factor| * sd (P.left i).H +
            |(P.right i).factor| * sd (P.right i).H + W i/25 ≤ S i :=
        le_trans (add_le_add (add_le_add (mul_le_mul_of_nonneg_left u.limit (abs_nonneg _))
            (mul_le_mul_of_nonneg_left v.limit (abs_nonneg _))) le_rfl) (b.shape i)
    exact band_lower k.ordered z.ordered k.arc z.arc k.smooth (fun t _ => k.slope t)
        u.mod v.mod (p.residual i) u.small v.small (b.pos i) (b.transport i) j

theorem Plan.edge (p : P.Plan E) (a : P.Live s l r) (cells : Cells) (j : Fin n) :
        P.dueR s j.castSucc + P.dueL s j.succ - (P.link j).fee ≤ a.edge j := by
    rw [dueR,dueL,right_cast,left_succ]
    exact (P.link j).charge cells (p.pair j) (p.nominal _) (p.nominal _)
        (a.band _) (a.band _) (a.pair j)

theorem Plan.account (p : P.Plan E) (a : P.Live s l r) (cells : Cells)
        (b : P.Speeds κ W S) :
        ∃ X Y, P.Secants X Y ∧
            (∑ i, P.anchor i E) + (∑ i, P.kept κ s i) -
            ((∑ j, (P.link j).fee) + ∑ i, P.expense κ S X Y i) ≤ a.ordered := by
    have k (i : Fin (n+1)) :
            ∃ z : ℝ × ℝ, (z.1 ∈ uIcc (P.tile i).P.a (P.tile i).c ∧
            z.2 ∈ uIcc (P.tile i).P.b (P.tile i).e) ∧
            P.anchor i E + P.kept κ s i - P.expense κ S (fun _ => z.1) (fun _ => z.2) i ≤
                P.movement s i + P.dueL s i + P.dueR s i := by
        obtain ⟨x,h,y,w,j⟩ := p.band a b i
        exact ⟨(x,y),⟨h,w⟩,j⟩
    choose z h using k
    let X := fun i => (z i).1
    let Y := fun i => (z i).2
    refine ⟨X,Y,fun i => (h i).1,?_⟩
    have j (i : Fin (n+1)) :
            P.anchor i E + P.kept κ s i - P.expense κ S X Y i ≤
            P.movement s i + P.dueL s i + P.dueR s i := (h i).2
    have d := Finset.sum_le_sum (s := Finset.univ) fun i _ => j i
    have e := Finset.sum_le_sum (s := Finset.univ) fun i _ => p.edge a cells i
    have l0 : P.dueL s 0 ≤ (a.pop 0).D/2 :=
        Slot.last_bound (a.band _) (p.nominal _)
    have r0 : P.dueR s (Fin.last n) ≤ (a.pop (Fin.last n)).D/2 := by
        rw [dueR,right_last]
        exact Slot.last_bound (a.band _) (p.nominal _)
    rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,Finset.sum_add_distrib,
        Finset.sum_add_distrib,add_assoc (∑ i, P.movement s i),
        adjacent_sum (P.dueL s) (P.dueR s)] at d
    rw [Finset.sum_sub_distrib] at e
    unfold Live.ordered
    linarith only [d,e,l0,r0]

end Board

end Cal

end

end Witsenhausen.Anchor

import AnchorCalWeights
import AnchorCalFringe

/-! Scalar, matrix and quadrature inputs common to the three
calibrations. The coordinates, witness vectors and transport forms
are finite. Receiver costs enter only after the numerical tests. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

variable {m n d : ℕ}

namespace Board

variable (P : Board n)

def profiles (s : ℝ → ℝ) (i : Fin (n+1)) := P.kept (reserve false) s i
def profileCost (s : ℝ → ℝ) := ∑ i, P.profiles s i

def endpoint (s : ℝ → ℝ) (i : Fin (n+1)) :=
    0.01*(P.tile i).m*avg ((P.tile i).diff s)^2

def extras (s : ℝ → ℝ) (moving : Bool) :=
    if moving then P.endpoint s 0 + P.endpoint s (Fin.last n) else 0

theorem retain (s : ℝ → ℝ) (moving : Bool) (h : 0 < n) :
        (∑ i, P.kept (reserve moving) s i) = P.profileCost s + P.extras s moving := by
    cases moving
    · simp [profileCost,profiles,extras]
    have t (i : Fin (n+1)) :
            P.kept (reserve true) s i = P.profiles s i +
            (if i = 0 then P.endpoint s i else 0) +
            (if i = Fin.last n then P.endpoint s i else 0) := by
        have e : (0 : Fin (n+1)) ≠ Fin.last n := by
            intro j
            have := congrArg Fin.val j
            simp only [Fin.val_zero,Fin.val_last] at this
            omega
        simp only [profiles,endpoint,kept,retained,reserve,endBand,Bool.false_eq_true,
            false_and,if_false,true_and]
        by_cases a : i = 0
        · simp only [a,e,if_true,if_false,true_or]
          ring
        by_cases b : i = Fin.last n <;> simp only [a,b,e.symm,if_true,if_false,false_or] <;> ring
    simp_rw [t]
    rw [Finset.sum_add_distrib,Finset.sum_add_distrib]
    simp [extras,profileCost,add_assoc]

variable {P} {E : ℝ} {l r : Vec (n+1)} {s : ℝ → ℝ}

theorem profile_eq (i : Fin (n+1)) :
        P.profiles s i = (P.tile i).m * (0.0019*avg ((P.tile i).diff s)^2 +
            0.0399*variance ((P.tile i).diff s)) := by
    norm_num [profiles,kept,retained,reserve]

theorem Live.profile_pos (h : P.Live s l r) (u : P.Plan E) (i : Fin (n+1)) :
        0 ≤ P.profiles s i := by
    have a := (h.band i).pos
    have b := variance_pos ((h.band i).small (u.nominal i))
    rw [profile_eq]
    positivity

theorem Live.profile_total (h : P.Live s l r) (u : P.Plan E) :
        0 ≤ P.profileCost s := Finset.sum_nonneg fun i _ => h.profile_pos u i

theorem Live.single (h : P.Live s l r) (u : P.Plan E) (i : Fin (n+1)) :
        P.profiles s i ≤ P.profileCost s :=
    Finset.single_le_sum (fun i _ => h.profile_pos u i) (Finset.mem_univ i)

end Board

structure Sheet (P : Board n) (w : CutWeights m) (x : Bool → Vec (m+1)) (d : ℕ)
        (moving : Bool) (E base D : ℝ) : Prop where
    plan : P.Plan E
    numeric : ∃ (C : P.Coordinates d) (T : Fin (n+1) → Form d) (A B : Vec d),
        C.Valid ∧ C.Tangent E A B ∧ C.Comparison moving T D ∧
        base ≤ (∑ i, P.principal E i) - C.priceOfLinear A B ∧ w.Stiff x (energy C.Q C.x)

variable {P : Board n} {w : CutWeights m} {x : Bool → Vec (m+1)} {moving : Bool}
    {E base D gap : ℝ} {s : ℝ → ℝ} {l r : Vec (n+1)}

structure Residue (w : CutWeights m) (x : Bool → Vec (m+1)) (gap R : ℝ) : Prop where
    nonneg : 0 ≤ R
    bounds : R < gap → ∀ l i, |x l i| < w.limit i

theorem Sheet.use (z : Sheet P w x d moving E base D) (h : P.Live s l r)
        (c : Cells) (k : w.Limits gap) (hn : 0 < n) :
        ∃ R, Residue w x gap R ∧ base + (P.outsideL E + P.outsideR E - D) +
            (w.last x false + w.last x true) + R + P.profileCost s + P.extras s moving
            ≤ h.ordered := by
    obtain ⟨C,T,A,B,y,v,f,j,a⟩ := z.numeric
    have t := Board.Coordinates.calibrate f y z.plan v h c
    rw [P.retain s moving hn] at t
    refine ⟨w.balance x (energy C.Q C.x),⟨a.nonneg k,a.bounds k⟩,?_⟩
    unfold CutWeights.balance
    linarith only [t,j]

end Cal

end

end Witsenhausen.Anchor

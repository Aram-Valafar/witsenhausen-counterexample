import AnchorCertificate

/-! Finite signed-tick data for the six searches. Each lookup uses the
first matching record. Missing scores stay absent. Every required ledger
value, including a default, still has to pass the original cost tests. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

structure Replay where
    mesh : Mesh Bin
    book : Book Bin
    prices : Pass → List (ℤ × Prices)
    rows : Pass → Tag → List ((ℤ × ℤ) × Entry)
    joints : Pass → Tag → Tag → List ((ℤ × ℤ × ℤ) × ℤ)
    totals : Pass → Layer → List ((ℤ × ℤ) × ℤ)

namespace Replay

variable (r : Replay)

def ledger : Ledger where
    mesh := r.mesh
    book := r.book
    prices g i := ((r.prices g).lookup i).getD ⟨0,fun _ => 0,fun _ => 0⟩
    row g t i j := ((r.rows g t).lookup (i,j)).getD ⟨0,0,0⟩
    joint g t u i j k := ((r.joints g t u).lookup (i,j,k)).getD 0

def scores : Scores := fun g k i j => (r.totals g k).lookup (i,j)

def ceilings : Prop :=
    ∀ g k, ∀ v ∈ r.totals g k,
        g.minimum ≤ v.2 ∧ (v.2 ≤ ceiling → (g.live k).tick v.1.1 v.1.2)

theorem checked (s : r.ceilings) (g : Pass) : Checked r.scores g := by
    intro k i j z h
    obtain ⟨l,q,e,_⟩ := List.lookup_eq_some_iff.mp
        (show (r.totals g k).lookup (i,j) = some z from h)
    exact s g k ((i,j),z) (by rw [e]; simp)

theorem six (s : r.ceilings) : SixChecks r.scores :=
    ⟨r.checked s _,r.checked s _,r.checked s _,r.checked s _,r.checked s _,r.checked s _⟩

end Replay

end Shape

end

end Witsenhausen.Anchor

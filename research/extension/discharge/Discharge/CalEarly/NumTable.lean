import Discharge.CalEarly.NumS0
import Discharge.CalEarly.NumS1
import Discharge.CalEarly.NumS2
import Discharge.CalEarly.NumS3
import Discharge.CalEarly.NumS4
import Discharge.CalEarly.NumS5
import Discharge.CalEarly.NumS6
import Discharge.CalEarly.NumS7
import Discharge.CalEarly.NumS8
import Discharge.CalEarly.NumS9
import Discharge.CalEarly.NumS10
import Discharge.CalEarly.NumS11
import Discharge.CalEarly.NumS12
import Discharge.CalEarly.NumS13
import Discharge.CalEarly.NumS14
import Discharge.CalEarly.NumS15
import Discharge.CalEarly.NumS16
import Discharge.CalEarly.NumS17
import Discharge.CalEarly.NumS18
import Discharge.CalEarly.NumS19
import Discharge.CalEarly.NumS20
import Discharge.CalEarly.NumS21
import Discharge.CalEarly.NumS22
import Discharge.CalEarly.NumS23
import Discharge.CalEarly.NumS24
import Discharge.CalEarly.NumS25
import Discharge.CalEarly.NumS26
import Discharge.CalEarly.NumS27
import Discharge.CalEarly.NumS28
import Discharge.CalEarly.NumS29
import Discharge.CalEarly.NumS30
import Discharge.CalEarly.NumS31
import Discharge.CalEarly.NumS32
import Discharge.CalEarly.NumS33
import Discharge.CalEarly.NumS34
import Discharge.CalEarly.NumS35
import Discharge.CalEarly.NumS36
import Discharge.CalEarly.NumS37
import Discharge.CalEarly.NumS38

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Tabulate
open CalSheetResidual.Interpolate.Cosine (S transform)

variable {k r : ℕ}

def batch (b : Bool) (u a : Fin (k*r) → ℤ) (i : Fin k) :=
    ∑ l : Fin r, let j := finProdFinEquiv (i,l)
                 if b ∧ j.val = 0 then transform u a j else -|transform u a j|

theorem pass_of_batch {b : Bool} {u a : Fin (k*r) → ℤ} {l : ℤ}
        (v : Fin k → ℤ) (h : ∀ i, batch (r := r) b u a i = v i)
        (p : (∀ i, |a i| ≤ 10^55) ∧ l * (S*(k*r:ℕ)*precision) ≤ (∑ i, v i)*10^24) :
        Pass b u a l := by
    let f := fun j : Fin (k*r) =>
        if b ∧ j.val = 0 then transform u a j else -|transform u a j|
    have z : score b u a = ∑ i, v i := by
        change ∑ i, f i = _
        rw [← Equiv.sum_comp finProdFinEquiv f,Fintype.sum_prod_type]
        exact Finset.sum_congr rfl fun i _ => h i
    exact ⟨p.1,by rw [z]; exact p.2⟩

end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Tabulate

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Early

open Cal Tabulate

set_option maxHeartbeats 4000000
set_option maxRecDepth 48000

def receipts (i : Fin 39) : Snapshot 8 :=
    let rows : List (Snapshot 8) := [
        S0.receipts 0, S1.receipts 0, S2.receipts 0, S3.receipts 0,
        S4.receipts 0, S5.receipts 0, S6.receipts 0, S7.receipts 0,
        S8.receipts 0, S9.receipts 0, S10.receipts 0, S11.receipts 0,
        S12.receipts 0, S13.receipts 0, S14.receipts 0, S15.receipts 0,
        S16.receipts 0, S17.receipts 0, S18.receipts 0, S19.receipts 0,
        S20.receipts 0, S21.receipts 0, S22.receipts 0, S23.receipts 0,
        S24.receipts 0, S25.receipts 0, S26.receipts 0, S27.receipts 0,
        S28.receipts 0, S29.receipts 0, S30.receipts 0, S31.receipts 0,
        S32.receipts 0, S33.receipts 0, S34.receipts 0, S35.receipts 0,
        S36.receipts 0, S37.receipts 0, S38.receipts 0]
    rows.get ⟨i.val,i.isLt⟩

theorem recorded (i : Fin 39) :
        Recorded (earlyScheme.frame (i.castAdd 39)) (receipts i) := by
    fin_cases i
    · exact S0.recorded 0
    · exact S1.recorded 0
    · exact S2.recorded 0
    · exact S3.recorded 0
    · exact S4.recorded 0
    · exact S5.recorded 0
    · exact S6.recorded 0
    · exact S7.recorded 0
    · exact S8.recorded 0
    · exact S9.recorded 0
    · exact S10.recorded 0
    · exact S11.recorded 0
    · exact S12.recorded 0
    · exact S13.recorded 0
    · exact S14.recorded 0
    · exact S15.recorded 0
    · exact S16.recorded 0
    · exact S17.recorded 0
    · exact S18.recorded 0
    · exact S19.recorded 0
    · exact S20.recorded 0
    · exact S21.recorded 0
    · exact S22.recorded 0
    · exact S23.recorded 0
    · exact S24.recorded 0
    · exact S25.recorded 0
    · exact S26.recorded 0
    · exact S27.recorded 0
    · exact S28.recorded 0
    · exact S29.recorded 0
    · exact S30.recorded 0
    · exact S31.recorded 0
    · exact S32.recorded 0
    · exact S33.recorded 0
    · exact S34.recorded 0
    · exact S35.recorded 0
    · exact S36.recorded 0
    · exact S37.recorded 0
    · exact S38.recorded 0

def earlyData := Reflection.extend id receipts

def earlyPrice (i : Fin 78) := (earlyData i).cost - (earlyScheme.target i).round precision

open Lean Elab Command in
def verifyColumn (b : Bool) (a : Fin 78 → ℤ)
        (expr limit : Term) (label : String) : CommandElabM Unit := do
    let nodes := Vector.ofFn earlyScheme.points
    let mut terms : Array Term := #[]
    let mut checks : Array (TSyntax `tactic) := #[]
    let col := Vector.ofFn a
    for i in [:39] do
        let x := batch (k:=39) (r:=2) b nodes.get col.get (Fin.ofNat 39 i)
        let c ← if x < 0 then `(-$(quote x.natAbs)) else `($(quote x.natAbs))
        terms := terms.push c
        let nm := mkIdent (.mkSimple s!"{label}Mode{i}")
        elabCommand (← `(theorem $nm :
            batch (k:=39) (r:=2) $(quote b) earlyScheme.points $expr $(quote i) =
                $c := by decide +kernel))
        checks := checks.push (← `(tactic| exact $nm))
    let nm := mkIdent (.mkSimple label)
    elabCommand (← `(theorem $nm :
            Tabulate.Pass $(quote b) earlyScheme.points $expr $limit := by
        refine pass_of_batch (k:=39) (r:=2) ![$terms,*] ?_ (by decide +kernel)
        intro i
        fin_cases i
        $checks:tactic*))

end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Early

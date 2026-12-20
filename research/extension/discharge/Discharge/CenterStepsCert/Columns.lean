import Discharge.CenterStepsCert.Packing

/-! Integer columns for all center positions. The elaborator constructs only
natural literals and a balanced lookup tree. The kernel verifies the columns
against the original table, moments and charges independently. -/

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

open CenterTable

def point (rev : Bool) (x : ℕ) : ℕ :=
    if rev then Nat.sub 1 (Nat.div x 2) else Nat.div x 2

def tableValue (inc : Bool) (r p x i : ℕ) :=
    let l := leftShiftNat i r p x
    if inc then Nat.add l (phUpInt i (rowH r (Nat.mod x 2)) p) else l

def rayValue (rev : Bool) (r x i : ℕ) :=
    outRayWordFast (if rev then Nat.sub 1663 i else i) (point rev x) r (Nat.mod x 2)

def qValue (d p q z i : ℕ) :=
    let j := Nat.add i d
    exactQLb i j p q z (knot i j p q)

def mass (rev : Bool) (i t : ℕ) :=
    siteMassShift (Nat.add (Nat.mul 2 (if rev then Nat.sub 1663 i else i)) t)

section

private def pack (n : Nat) (f : Nat → Nat) : Nat := Id.run do
    let mut out := 0
    for j in [0:n] do
        out := (out <<< 80) + f (n - 1 - j)
    return out

private def sharedColumns : Array Nat := Id.run do
    let mut out := #[]
    for b in [false, true] do
        for r in [0:29] do
            for p in [0:12] do
                for x in [0:4] do
                    out := out.push (pack 912 (tableValue b r p x))
    for b in [false, true] do
        let weights := Array.ofFn fun t : Fin 736 => pack 912 (fun i => mass b i t.val)
        for k in [0:3] do
            let mut acc := 0
            out := out.push acc
            for t in [0:736] do
                acc := acc + weights[t]! * (if k = 0 then 1 else xSqNat (k - 1) t)
                out := out.push acc
        for r in [0:29] do
            for x in [0:4] do
                out := out.push (pack 912 (rayValue b r x))
    return out

private def chargeColumns (d : Nat) : Array Nat := Id.run do
    let mut out := #[]
    for p in [0:12] do
        for q in [0:12] do
            for z in [0:3] do
                out := out.push (pack (912-d) (qValue d p q z))
    return out

open Lean Elab Term Meta

private def columnTree (values : Array Nat) : MetaM Expr := do
    let rows := values.size
    let mut level := values.map fun v => mkApp (mkConst ``NatTree.leaf) (mkRawNatLit v)
    for _ in [rows:2 ^ (Nat.log2 (rows - 1) + 1)] do
        level := level.push (mkApp (mkConst ``NatTree.leaf) (mkRawNatLit 0))
    for _ in [0:Nat.log2 (rows - 1) + 1] do
        let mut next := #[]
        for k in [0:level.size / 2] do
            next := next.push (mkApp2 (mkConst ``NatTree.node) level[2*k]! level[2*k+1]!)
        level := next
    return level[0]!

elab "centerColumns% " d:num : term => do
    let gap := d.getNat
    columnTree (if gap == 0 then sharedColumns else chargeColumns gap)

end

noncomputable section

set_option maxRecDepth 16384 in
set_option maxHeartbeats 0 in
def columns : NatTree := centerColumns% 0

def table (incoming : Bool) (r p x : ℕ) : ℕ :=
    let idx := Nat.add (Nat.mul 4 (Nat.add (Nat.mul 12 r) p)) x
    columns.get 4096 (if incoming then Nat.add 1392 idx else idx)

def total (rev : Bool) (k n : ℕ) : ℕ :=
    columns.get 4096 (Nat.add (if rev then 5111 else 2784) (Nat.add (Nat.mul k 737) n))

def ray (rev : Bool) (r x : ℕ) : ℕ :=
    columns.get 4096 (Nat.add (if rev then 7322 else 4995) (Nat.add (Nat.mul 4 r) x))

def qcol (Q : NatTree) (p q z : ℕ) : ℕ :=
    Q.get 256 (Nat.add (Nat.mul 3 (Nat.add (Nat.mul 12 p) q)) z)

def flags (n : ℕ) : ℕ :=
    Nat.mul half (Nat.div (Nat.sub (Nat.shiftLeft 1 (Nat.mul n 80)) 1) (Nat.sub radix 1))

def active (d : ℕ) : ℕ :=
    shift (Nat.sub (flags 912) (flags 192)) d

end

end Witsenhausen.Anchor.Discharge.CenterStepsCert

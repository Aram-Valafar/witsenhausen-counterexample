import Discharge.CenterStepsCert.Columns

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

noncomputable section

open CenterTable

def ones := Nat.div (Nat.sub (Nat.shiftLeft 1 72960) 1) (Nat.sub radix 1)

def curve (rev : Bool) (r x n : ℕ) : ℕ :=
    curveZPos (point rev x) r (Nat.mod x 2) n

def crossing (d r s x y : ℕ) : ℕ :=
    splitAt (fun z => Nat.ble (curve false r x z)
        (curve true s y (Nat.sub (Nat.sub (Nat.mul 2 d) 1) z))) 10 0 (Nat.mul 2 d)

def goodCut (d r s x y : ℕ) : Bool :=
    let n := Nat.mul 2 d
    let c := crossing d r s x y
    Nat.ble c n &&
        (Nat.beq c 0 || Nat.ble (curve false r x (Nat.sub c 1)) (curve true s y (Nat.sub n c))) &&
        (Nat.beq c n || Nat.ble (curve true s y (Nat.sub (Nat.sub n 1) c)) (curve false r x c))

def short (d r s : ℕ) : Bool :=
    Nat.ble (Nat.mul 4 (Nat.add d 1)) (Nat.add (rowReachFlat r) (rowReachFlat s))

/-- Separate positive and negative terms to use only linear arithmetic until
the final subtraction. For short gaps the cap contributes on [t,n). -/
def side (rev near : Bool) (r x n : ℕ) : ℕ × ℕ :=
    if near then
        let a := point rev x
        let cap := nearSCap r a (Nat.mod x 2)
        let t := if Nat.ble n cap then n else cap
        let m := total rev 0 t
        let h := Nat.mul 16384000 (height r x)
        let q := rowQUFlat r
        (Nat.add (Nat.add (Nat.mul h m) (Nat.mul q (total rev (Nat.add a 1) t)))
            (Nat.mul 2867200000 (total rev 0 n)), Nat.mul 7864320000 m)
    else
        (Nat.mul 1000000 (ray rev r x), Nat.mul 4000000000000000000 ones)

def linkTerms (d r s x y : ℕ) : ℕ × ℕ :=
    let near := short d r s
    let c := crossing d r s x y
    let l := side false near r x c
    let z := side true near s y (Nat.sub (Nat.mul 2 d) c)
    (Nat.add l.1 (shift z.1 d), Nat.add l.2 (shift z.2 d))

def costColumn (d s q y : ℕ) : ℕ :=
    Nat.mul 1000000 (shift (table true s q y) d)

def income (Q : NatTree) (r p q x y : ℕ) : ℕ :=
    let z := Nat.sub (Nat.add 1 (Nat.div y 2)) (Nat.div x 2)
    Nat.add (flags 912) (Nat.mul 1000000 (Nat.add (table false r p x) (qcol Q p q z)))

def passes (Q : NatTree) (d r s q p x y : ℕ) : ℕ :=
    let link := linkTerms d r s x y
    Nat.sub (Nat.add (income Q r p q x y) link.1) (Nat.add (costColumn d s q y) link.2)

def meet4 (f : ℕ → ℕ) : ℕ :=
    Nat.land (Nat.land (f 0) (f 1)) (Nat.land (f 2) (f 3))

def cover (target : ℕ) (f : ℕ → ℕ) : ℕ → ℕ
    | 0 => 0
    | n + 1 =>
        let m := cover target f n
        if Nat.beq m target then m else Nat.lor m (Nat.land target (f n))

def checkTags (Q : NatTree) (d r s q : ℕ) : Bool :=
    let goal := active d
    Nat.beq (cover goal (fun p => meet4 (fun x => meet4 (passes Q d r s q p x))) 12) goal

def checkBand (Q : NatTree) (d r s : ℕ) : Bool :=
    (!short d r s || every (fun x => every (goodCut d r s x) 4) 4) &&
        every (checkTags Q d r s) 12

end

end Witsenhausen.Anchor.Discharge.CenterStepsCert

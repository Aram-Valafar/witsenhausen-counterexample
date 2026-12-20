import Discharge.ShapeCert.Income.Stream
import Discharge.ShapeCert.Income.Scan

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.Stream

open Regions Shape Cal Gauss Wide Set Transform.Fixed.Debit

set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 1024

def gain (p μ r v : Wide) :=
    intervalOps% (p*μ - (times 25 (p*p)*r).per 4 + v.per 25)

def loss (v m s u t a : Wide) :=
    intervalOps% ((times 4 v).per 625 + m*s - (times 4 (u-t*a)).per 25)

def bonusTerm (k m d : Wide) :=
    intervalOps% (((k-(Wide.nat 100).per 101)*m*d).per 625)

def varianceTerm (v m μ : Wide) := intervalOps% (v - m * (μ*μ))

def charge (p k m t v a s u d : Wide) :=
    let μ := t*m.inv
    let z := varianceTerm v m μ
    gain p μ m.inv z - loss z m s u t a * (k.inv.per 4) + bonusTerm k.inv m d

theorem gain_eq (p μ r v : Wide) :
        gain p μ r v = p*μ - (times 25 (p*p)*r).per 4 + v.per 25 := rfl

theorem loss_eq (v m s u t a : Wide) :
        loss v m s u t a = (times 4 v).per 625 + m*s - (times 4 (u-t*a)).per 25 := rfl

theorem bonusTerm_eq (k m d : Wide) :
        bonusTerm k m d = ((k-(Wide.nat 100).per 101)*m*d).per 625 := rfl

theorem varianceTerm_eq (v m μ : Wide) :
        varianceTerm v m μ = v - m * (μ*μ) := rfl

theorem charge_eq (p k m t v a s u d : Wide) :
        charge p k m t v a s u d = risk p k m t v a s u d := by
    rw [charge, risk]
    rw [gain_eq, loss_eq, bonusTerm_eq, varianceTerm_eq]

def mixed (l r x y : ℕ → Wide) :=
    intervalOps% (Wide.sum (fun k => l k * y k + r k * x k) 6)

theorem mixed_eq (l r x y : ℕ → Wide) :
        mixed l r x y = Wide.sum (fun k => l k * y k + r k * x k) 6 := rfl

def planeTerm (p : Plane) (m x y : Wide) :=
    intervalOps% (m*m*(p.c+p.x*x+p.y*y))

theorem planeTerm_eq (p : Plane) (m x y : Wide) :
        planeTerm p m x y = m*m*(p.c+p.x*x+p.y*y) := rfl
def price (C : ℕ → ℕ → ℕ) (A : Plane) (p q : PriceData) (x y : Wide)
        (i j : ℤ) (jump k toll : Wide) : Wide :=
    let l := atTick i
    let r := atTick j
    let a := times 25 (pdf l)
    let b := times 25 (pdf r)
    let m := probability i j
    let t := (a-b).clean
    let v := times 25 ((cdf r - loc j*pdf r) - (cdf l - loc i*pdf l))
    let h := mixed (pivot C true p x) (pivot C false q y) x.power y.power
    let u := (edge p 1023 + edge q 1023)*a - (edge p 0 + edge q 0)*b + h
    let d := planeTerm A m x y
    charge jump k m t v (Wide.int (p.total+q.total) |>.per (2^39))
        (Wide.int (squareSum p q) |>.per (2^57)) u d + toll

def quick (g : Pass) (last : Bool) (dx dy i j : ℤ) (D : Ledger) (m n : ℤ) (p q : Table) :=
    price D.columns D.residual p.right (rightPrice last q)
        (position i (axis m)) (position j (axis n)) i j (jump last p q) (slope last)
        (toll g last dx dy i j)

noncomputable def single (D : Ledger) (m n : ℤ) (f : Extra) (g : Pass)
        (k : Layer) (last : Bool) (i j : ℤ) : Bool :=
    let dx := (direct k last).dx g
    let dy := (direct k last).dy g
    let c := probability i j
    let w := quick g last dx dy i j D m n (KnotTree.table i) (KnotTree.table j)
    KnotTree.needed i && KnotTree.needed j && decide (conditions last dx dy i j) &&
        f g k last i j (lower c) (upper c) (lower w)

noncomputable def scanFast (D : Ledger) (f : Extra) (g : Pass) (k : Layer) (last : Bool)
        (m n lo hi : ℤ) : Bool :=
    let a := direct k last
    let b := frame g k last
    (firstTicks b m n lo hi (a.dx g)).all fun i =>
        (nextTicks b n i (a.dy g)).all fun j =>
            onTick j fun y => decide (i < y) && single D m n f g k last i y

theorem scanFast_eq (D : Ledger) (f : Extra) (g : Pass) (k : Layer) (last : Bool)
        (m n lo hi : ℤ) : scanFast D f g k last m n lo hi = scan D f g k last m n lo hi := by
    simp only [scanFast, scan, single, checkOne, quick, rate, price, payment, height, mixed_eq,
        charge_eq, planeTerm_eq]
end Witsenhausen.Anchor.Discharge.ShapeCert.Income.Stream

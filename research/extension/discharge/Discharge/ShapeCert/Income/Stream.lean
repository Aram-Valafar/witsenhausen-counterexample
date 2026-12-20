import Discharge.ShapeCert.Income.Ledger

/-! Specialize fixed interval expressions to primitive arithmetic. The proofs
below establish exact equality, including all directed rounding operations. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.Stream

open Lean Elab Term Meta Wide Gauss Shape

set_option maxRecDepth 1024
set_option maxHeartbeats 4000000
set_option exponentiation.threshold 1024

/-- Partially evaluate projections through the fixed interval operations.
Leaves whose heads depend on variables remain symbolic. Every use is
checked for definitional equality to its original expression. -/
private def expand : ℕ → Expr → StateT (Std.HashMap Expr Expr) MetaM Expr
    | 0, _ => throwError "arithmetic expression too deep"
    | fuel+1, x => do
        if !x.hasFVar then
            return x
        if let some y := (← get)[x]? then
            return y
        let mut result := x
        let head := x.getAppFn.constName?.getD .anonymous
        let proj := #[``Wide.a, ``Wide.b, ``Wide.c, ``Wide.d]
        let ops := [(``HAdd.hAdd, ``Nat.add), (``HMul.hMul, ``Nat.mul),
            (``HSub.hSub, ``Nat.sub), (``HDiv.hDiv, ``Nat.div), (``HPow.hPow, ``Nat.pow)]
        if let some i := proj.idxOf? head then
            let p ← whnf x.appArg!
            if p.isAppOfArity ``Wide.mk 4 then
                result ← expand fuel p.getAppArgs[i]!
        else if let some (_, op) := ops.find? (fun (n,m) => head == n || head == m) then
            let a ← expand fuel x.appFn!.appArg!
            let b ← expand fuel x.appArg!
            result := mkApp2 (mkConst op) a b
        else if [``Wide.up, ``Wide.lo, ``Wide.hi].contains head then
            if let some y ← unfoldDefinition? x then
                result ← expand fuel y
        else if x.isLet then
            result ← expand fuel (← zetaReduce x)
        modify (·.insert x result)
        return result

elab "intervalOps% " e:term : term => do
    let x ← elabTermEnsuringType e (mkConst ``Wide)
    let args ← #[``Wide.a, ``Wide.b, ``Wide.c, ``Wide.d].mapM fun n => do
        let (v, _) ← (expand 128 (mkApp (mkConst n) x)).run {}
        return v
    return mkAppN (mkConst ``Wide.mk) args

elab "scalarOps% " e:term : term => do
    let x ← elabTermEnsuringType e (mkConst ``Nat)
    let (v, _) ← (expand 128 x).run {}
    return v

def mul (a b : Wide) := intervalOps% (a*b)

theorem mul_eq (a b : Wide) : mul a b = a*b := rfl

def power (a : Wide) : ℕ → Wide
    | 0 => Wide.nat 1
    | n+1 => mul (power a n) a

theorem power_eq (a : Wide) (n : ℕ) : power a n = a.power n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [power, mul_eq, ih, Wide.power]

def encode (v : Wide) :=
    scalarOps% (((v.a*2^46 + bias*S)-(v.d*2^46))/S)

theorem encode_eq (v : Wide) : encode v = code v := rfl

def scaleProduct (c : ℕ) (a b d : Wide) :=
    intervalOps% (times c (a * b * d))

theorem scaleProduct_eq (c : ℕ) (a b d : Wide) :
        scaleProduct c a b d = times c (a*b*d) := rfl

def scaled (c : ℕ) (a b : Wide) := intervalOps% (times c (a*b))

theorem scaled_eq (c : ℕ) (a b : Wide) : scaled c a b = times c (a*b) := rfl

def sum6 (f : ℕ → Wide) := intervalOps% (Wide.sum f 6)

theorem sum6_eq (f : ℕ → Wide) : sum6 f = Wide.sum f 6 := rfl

def translated (f : ℕ → Wide) (a : Wide) (n : ℕ) :=
    sum6 fun k => if n ≤ k then scaled (k.choose n) (f k) (power a (k-n)) else Wide.nat 0

theorem translated_eq (f : ℕ → Wide) (a : Wide) (n : ℕ) :
        translated f a n = shifted f a n := by
    simp only [translated, shifted, sum6_eq, scaled_eq, power_eq]

def coefficient (t : Tile) (r : Wide) (j : ℤ) (n k : ℕ) :=
    let p := atTick j
    let f := pdf p
    let D := quad t r p
    let err := remCost t.rad (floorPDF t r p) (gap t r p)
    let c := translated (heightTerms (loc j) f err) (D.c*f.inv) n
    scaleProduct (n.choose k) c (power (D.x*f.inv) k) (power (D.y*f.inv) (n-k))

theorem coefficient_eq (t : Tile) (r : Wide) (j : ℤ) (n k : ℕ) :
        coefficient t r j n k = form t r j n k := by
    simp only [coefficient, form, scaleProduct_eq, translated_eq, power_eq]

def packed (t : Tile) (z : ℕ → ℤ) (n k i : ℕ) :=
    encode (coefficient t (place i) (z i) n k)

def tested (t : Tile) (K : ℤ) (C : ℕ → ℕ → ℕ) (z : ℕ → ℤ) : Bool :=
    checkBlock (fun i => if i < 1023 then decide (ValidRank t K i (z i)) else true) 10 0 &&
        (List.range 6).all fun n => (List.range (n+1)).all fun k =>
            decide (column (packed t z n k) = C n k + 1)

theorem tested_eq (t : Tile) (K : ℤ) (C : ℕ → ℕ → ℕ) (z : ℕ → ℤ) :
        tested t K C z = checkHeight t K C z := by
    have u : packed t z = codes t z := by
        funext n k i
        simp only [packed, codes, encode_eq, coefficient_eq]
    rw [tested, checkHeight, u]

def varianceAt (t : Tile) (i : ℕ) (j : ℤ) : Plane :=
    let p := atTick j
    let inv := (pdf p).inv
    let m := (mul (power (width i) 3) (mul inv inv)).per 12
    let g := (scaleProduct 2 m (loc j) inv).per 25
    let a := quad t (midpoint i) p
    ⟨m + mul g a.c, mul g a.x, mul g a.y⟩

theorem varianceAt_eq (t : Tile) (i : ℕ) (j : ℤ) : varianceAt t i j = variance t i j := by
    simp only [varianceAt, variance, mul_eq, scaleProduct_eq, power_eq]

def varianceTest (t : Tile) (D : Plane) (v : ℕ → ℤ) : Bool :=
    checkBlock (fun i => decide (probeOK (v i))) 10 0 &&
        decide (D = totalPlane (fun i => varianceAt t i (v i)) 10 0)

theorem varianceTest_eq (t : Tile) (D : Plane) (v : ℕ → ℤ) :
        varianceTest t D v = checkVariance t D v := by
    simp only [varianceTest, checkVariance, varianceAt_eq]
end Witsenhausen.Anchor.Discharge.ShapeCert.Income.Stream

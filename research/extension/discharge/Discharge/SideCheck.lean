import Discharge.SideMass
import Discharge.Fix

/-! A kernel-checkable certificate for `SideOK` on `t ∈ [t0, t1]`.

The certificate is a tree of boxes in `(t, x)`. Each box lists breakpoints of
the distance `s = |z - t|`: gain cells `[a, b)` from `0` to `SG` and debit
cells `(a, b]` from `0` to `SD`. Per cell the checker bounds the side score
(`gain_cell`, `debit_cell`) and the cell's mass over `φ(t)` (`SideMass`), in
fixed point rounded the safe way (`Fix`). Past `SG` the score must be
nonnegative; past `SD` the far debit is a quartic (`far_debit`). A box passes
when `far + φ(t0)·max(0, -Σ) ≤ loss`. -/

namespace Witsenhausen.Anchor.Discharge.SideCheck

open Real Set Cloud Fix

def halfDn (a : ℤ) : ℤ := a / 2
def halfUp (a : ℤ) : ℤ := -((-a) / 2)

/-- `0.0001`, rounded up. -/
def EPS : ℤ := 109951163
/-- `0.398942281 > φ(0)`, rounded up. -/
def PHI0 : ℤ := 438641676771

/-- Constants of one side as fixed-point bounds: `G ∈ [Glo, Ghi]`, `Dmin ∈ [Dlo, Dhi]`,
`V ∈ [Vlo, Vhi]`, `cut ∈ [cutlo, cuthi]`, `loss ≥ loss`; cells cover `s < SG` and `s ≤ SD`. -/
structure Side where
    Glo : ℤ
    Ghi : ℤ
    Dlo : ℤ
    Dhi : ℤ
    Vlo : ℤ
    Vhi : ℤ
    cutlo : ℤ
    cuthi : ℤ
    loss : ℤ
    SG : ℤ
    SD : ℤ

/-- A box `t ∈ [t0, t1]`, `x ∈ [x0, x1]` with its derived bounds. -/
structure Box where
    t0 : ℤ
    t1 : ℤ
    x0 : ℤ
    x1 : ℤ
    /-- `≤ D` -/
    D0 : ℤ
    /-- `≤ D - x` -/
    mlo : ℤ
    /-- `≥ D - x` -/
    mhi : ℤ

def Box.mk' (S : Side) (t0 t1 x0 x1 : ℤ) : Box :=
    let D0 := max S.Dlo (S.Glo + max x0 0)
    let D1 := max S.Dhi (S.Ghi + max x1 0)
    ⟨t0, t1, x0, x1, D0, max (D0 - x1) S.Glo, D1 - x0⟩

/-! ### Gain side -/

/-- Lower bound on `(z²-1)k/2 - 2z` for `z ≥ z0`, with `c0 ≤ z0² - 1`. -/
def quadDn (c0 k z0 : ℤ) : ℤ :=
    if 2*one ≤ mulDn k z0 then halfDn (mulDn c0 k) - 2*z0 else -(divUp (2*one) k) + halfDn (-k)

/-- The corner `(gl - w)·H`, if valid. -/
def corner (c0 gl z0 w : ℤ) : Option ℤ :=
    if w ≤ gl ∧ 0 < gl + w then some (mulDn (gl - w) (quadDn c0 (gl + w) z0)) else none

/-- Lower bound on the score at `z = t + s`, for all `s ≥ a`. -/
def gainVal (S : Side) (B : Box) (a : ℤ) : Option ℤ :=
    let z0 := B.t0 + a
    let σ0 := divDn one (one + expUpN (-(mulDn S.Glo a)))
    let gl := B.x0 + mulDn (B.D0 - B.x0) σ0 - EPS
    let c0 := mulDn z0 z0 - one
    if 0 ≤ a ∧ one ≤ z0 ∧ 0 ≤ c0 ∧ 0 ≤ gl ∧ 2*z0 ≤ mulDn c0 gl ∧ B.x0 ≤ B.D0 then
        match corner c0 gl z0 B.x0, corner c0 gl z0 B.x1, corner c0 gl z0 one with
        | some u, some v, some w => some (min u (min v w))
        | _, _, _ => none
    else none

/-- The net of the gain cell `s ∈ [a, b)`, over `φ(t)`. -/
def gainCell (S : Side) (B : Box) (a b : ℤ) : Option ℤ :=
    match gainVal S B a with
    | none => none
    | some v =>
        if 0 ≤ v then
            let k1 := B.t1 + halfUp (a + b)
            let num := expDnN (-(mulUp B.t1 a) + halfDn (-(mulUp a a))) -
                expUpN (-(mulDn B.t1 b) + halfUp (-(mulDn b b)))
            if 0 < k1 then some (mulDn v (if 0 ≤ num then divDn num k1 else 0)) else none
        else
            let p := halfDn (a + b)
            let k0 := B.t0 + p
            let num := expUpN (halfUp (mulUp p p) - mulDn k0 a) - expDnN (halfDn (mulDn p p) - mulUp k0 b)
            if 0 < k0 then some (-(mulUp (-v) (divUp num k0))) else none

/-- The gain cells `[a, b₁), [b₁, b₂), …` ending at `SG`. -/
def gainChain (S : Side) (B : Box) : ℤ → List ℤ → Option ℤ
    | a, [] => if a = S.SG then some 0 else none
    | a, b :: rest =>
        if a < b then
            match gainCell S B a b, gainChain S B b rest with
            | some r, some R => some (r + R)
            | _, _ => none
        else none

/-! ### Debit side -/

/-- The free branch (`s < cut`): `B²/(2c)`. -/
def debitFree (S : Side) (a clo Bhi : ℤ) : Option ℤ :=
    if a < S.cuthi then (if 0 < clo then some (divUp (mulUp Bhi Bhi) (2*clo)) else none) else some 0

/-- The capped branch (`s ≥ cut`), from bounds on the cap. -/
def debitCap (S : Side) (B : Box) (a b clo chi Bhi Blo : ℤ) : Option ℤ :=
    if S.cutlo ≤ b then
        let sa := max a S.cutlo
        let Elo := expDnN (mulDn sa B.mlo)
        let Ehi := expUpN (mulUp b B.mhi)
        let caphi := divUp (B.mlo + mulUp b S.Vhi) (one + Elo)
        let caplo := divDn (B.mhi + mulDn sa S.Vlo) (one + Ehi)
        if 0 ≤ Elo then
            if 0 < clo then
                let L := min caplo (divDn Blo chi)
                if 0 ≤ L then
                    some (mulUp (min caphi (divUp Bhi clo)) Bhi - halfDn (mulDn clo (mulDn L L)))
                else none
            else some (mulUp caphi Bhi + halfUp (mulUp (max 0 (-clo)) (mulUp caphi caphi)))
        else none
    else some 0

/-- Upper bound on the drop over the debit cell `s ∈ (a, b]`. -/
def debitDrop (S : Side) (B : Box) (a b : ℤ) : Option ℤ :=
    let zl := B.t0 - b
    let zh := B.t1 - a
    let zm := max zl (max (-zh) 0)
    let clo := mulDn zm zm - one
    let chi := max (mulUp zl zl) (mulUp zh zh) - one
    let alo := max (-one) (B.x0 - mulUp b S.Vhi)
    let ahi := max (-one) (B.x1 - mulDn a S.Vlo)
    let lo := min (min (min (mulDn clo alo) (mulDn clo ahi)) (min (mulDn chi alo) (mulDn chi ahi))) clo
    let hi := max (max (mulUp clo alo) (mulUp clo ahi)) (max (mulUp chi alo) (mulUp chi ahi))
    let Bhi := max 0 (2*zh - lo)
    let Blo := max 0 (2*zl - hi)
    match debitFree S a clo Bhi, debitCap S B a b clo chi Bhi Blo with
    | some f, some c => some (max 0 (max f c))
    | _, _ => none

/-- The net of the debit cell `s ∈ (a, b]`, over `φ(t)`. -/
def debitCell (S : Side) (B : Box) (a b : ℤ) : Option ℤ :=
    match debitDrop S B a b with
    | none => none
    | some d =>
        let p := halfDn (a + b)
        let κ := B.t1 - p
        let h := halfUp (mulUp p p)
        let trap := halfUp (mulUp (b - a) (expUpN (h + mulUp κ a) + expUpN (h + mulUp κ b)))
        some (-(mulUp d trap))

/-- The debit cells `(a, b₁], (b₁, b₂], …` ending at `SD`. -/
def debitChain (S : Side) (B : Box) : ℤ → List ℤ → Option ℤ
    | a, [] => if a = S.SD then some 0 else none
    | a, b :: rest =>
        if a < b then
            match debitCell S B a b, debitChain S B b rest with
            | some r, some R => some (r + R)
            | _, _ => none
        else none

/-! ### Boxes and the tree -/

/-- Global conditions on a side. -/
def Side.ok (S : Side) : Bool :=
    decide (0 ≤ S.Glo ∧ 0 ≤ S.Vlo ∧ 0 ≤ S.cutlo ∧ 0 ≤ S.loss ∧ 0 < S.SG ∧ one ≤ S.SD ∧
        S.cuthi ≤ S.SD ∧ 2*S.Vhi ≤ mulDn S.SD (mulDn S.Glo S.Glo) ∧
        one + expUpN (-(mulDn S.cutlo S.Glo)) ≤ mulDn S.cutlo S.Glo)

/-- One box: every cell valid, the tail past `SG` nonnegative, and the total paid. -/
def boxOK (S : Side) (t0 t1 x0 x1 : ℤ) (gs ds : List ℤ) : Bool :=
    let B := Box.mk' S t0 t1 x0 x1
    let far := mulUp (expUpN (-(mulDn S.SD S.Glo))) (5*(B.mhi + mulUp t1 S.Vhi) + 8*S.Vhi)
    let phi := mulUp PHI0 (expUpN (halfUp (-(mulDn t0 t0))))
    decide (0 ≤ t0 ∧ t0 ≤ t1 ∧ -one ≤ x0 ∧ x0 ≤ x1 ∧ x1 ≤ one) &&
    match gainChain S B 0 gs, debitChain S B 0 ds, gainVal S B S.SG with
    | some g, some d, some v => decide (0 ≤ v ∧ far + mulUp phi (max 0 (-(g + d))) ≤ S.loss)
    | _, _, _ => false

inductive Cert where
    | box (gs ds : List ℤ)
    | splitT (m : ℤ) (l r : Cert)
    | splitX (m : ℤ) (l r : Cert)

def Cert.check (S : Side) : ℤ → ℤ → ℤ → ℤ → Cert → Bool
    | t0, t1, x0, x1, .box gs ds => boxOK S t0 t1 x0 x1 gs ds
    | t0, t1, x0, x1, .splitT m l r => l.check S t0 m x0 x1 && r.check S m t1 x0 x1
    | t0, t1, x0, x1, .splitX m l r => l.check S t0 t1 x0 m && r.check S t0 t1 m x1

/-! ### Tail `t ≥ T`

No gains are counted (`z ≥ t` must score `≥ 0`). The debit at `z < 2t/3` is
`far_debit` with `SD = t/3`, worst at `t = T`; at `2t/3 ≤ z < t` it is at
most `z²`, paid by the moment `E[r^(2j) Z^(2j+2)]` with `r ≥ 3/(2T)`. -/

def powUp (r : ℤ) : ℕ → ℤ
    | 0 => one
    | n + 1 => mulUp r (powUp r n)

def dfact : ℕ → ℕ
    | 0 => 1
    | 1 => 1
    | n + 2 => (n + 2) * dfact n

def tailOK (S : Side) (T x0 x1 r : ℤ) (j : ℕ) : Bool :=
    let B := Box.mk' S T T x0 x1
    let far := mulUp (expUpN (-(mulDn (T / 3) S.Glo))) (5*B.mhi + 5*mulUp T S.Vhi + 8*S.Vhi)
    let near := (dfact (2*j + 1) : ℤ) * powUp r (2*j)
    decide (15*one ≤ 2*T ∧ x1 ≤ one ∧ 0 ≤ r ∧ 3*one ≤ 2*mulDn T r ∧ 3*S.cuthi ≤ T ∧
        6*S.Vhi ≤ mulDn T (mulDn S.Glo S.Glo) ∧ 15*S.Vhi ≤ mulDn (5*B.mhi) S.Glo) &&
    match gainVal S B 0 with
    | some v => decide (0 ≤ v ∧ far + near ≤ S.loss)
    | none => false

end Witsenhausen.Anchor.Discharge.SideCheck

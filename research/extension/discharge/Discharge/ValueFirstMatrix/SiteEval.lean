import Discharge.ValueFirstMatrix.Data

/-! Directed interval evaluation at the first grid. The interior and cut
coordinates are common to all sixteen exterior phases. The Gram accumulator
stores every common product, every mixed product and the sixteen phase squares. -/

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.SiteEval

open Witsenhausen.Anchor.Discharge.ValueFirstSheetR
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.NatKernel
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Data

def SC64Z : ℤ := 18446744073709551616
def SC64Z_M1 : ℤ := 18446744073709551615
def P014_UP : ℕ := (14 * SC64 + 99) / 100
def P015_UP : ℕ := (15 * SC64 + 99) / 100
def P028_UP : ℕ := (28 * SC64 + 99) / 100
def P030_UP : ℕ := (30 * SC64 + 99) / 100
def P050_UP : ℕ := (50 * SC64 + 99) / 100
def FLOOR6_64 : ℕ := 44 * SC64
def CEIL6_64 : ℕ := 46 * SC64
def EIGHT64 : ℕ := 8 * SC64
def NINE64 : ℕ := 9 * SC64
def TEN64 : ℕ := 10 * SC64
def TWELVE64 : ℕ := 12 * SC64
def THIRTYFIVE64 : ℕ := 35 * SC64
def FIFTYFIVE64 : ℕ := 55 * SC64
def DEN2000 : ℕ := 2000 * SC64

def MREF0 : ℕ := (4454 * SC64) / 100
def MREF1 : ℕ := (4462 * SC64) / 100
def MREF2 : ℕ := (4470 * SC64) / 100
def MREF3 : ℕ := (4478 * SC64) / 100
def MREF4 : ℕ := (4486 * SC64) / 100
def MREF5 : ℕ := (4494 * SC64) / 100
def MREF6 : ℕ := (4502 * SC64) / 100
def MREF7 : ℕ := (4510 * SC64) / 100
def MREF8 : ℕ := (4518 * SC64) / 100
def MREF_CUT0 : ℕ := (4458 * SC64) / 100
def MREF_CUT1 : ℕ := (4466 * SC64) / 100
def MREF_CUT2 : ℕ := (4474 * SC64) / 100
def MREF_CUT3 : ℕ := (4482 * SC64) / 100
def MREF_CUT4 : ℕ := (4490 * SC64) / 100
def MREF_CUT5 : ℕ := (4498 * SC64) / 100
def MREF_CUT6 : ℕ := (4506 * SC64) / 100
def MREF_CUT7 : ℕ := (4514 * SC64) / 100

def mrefOfMid (mm : ℕ) : ℕ :=
  if mm < MREF_CUT3 then
    if mm < MREF_CUT1 then
      if mm < MREF_CUT0 then MREF0 else MREF1
    else
      if mm < MREF_CUT2 then MREF2 else MREF3
  else
    if mm < MREF_CUT5 then
      if mm < MREF_CUT4 then MREF4 else MREF5
    else
      if mm < MREF_CUT6 then MREF6
      else if mm < MREF_CUT7 then MREF7 else MREF8

def erefOfMid (mm e0 e1 e2 e3 e4 e5 e6 e7 e8 : ℕ) : ℕ :=
  if mm < MREF_CUT3 then
    if mm < MREF_CUT1 then
      if mm < MREF_CUT0 then e0 else e1
    else
      if mm < MREF_CUT2 then e2 else e3
  else
    if mm < MREF_CUT5 then
      if mm < MREF_CUT4 then e4 else e5
    else
      if mm < MREF_CUT6 then e6
      else if mm < MREF_CUT7 then e7 else e8

def natAbsDiff (a b : ℕ) : ℕ := if a ≥ b then a - b else b - a

/-! Fast `ℤ × ℤ` Interval Arithmetic (SC64 fixed-point) -/

def snatToZ (s : SNat) : ℤ := if s.isNeg then -(s.mag : ℤ) else (s.mag : ℤ)
def sivToZiv (a : SIv) : ℤ × ℤ := (snatToZ a.lo, snatToZ a.hi)

def zivZero : ℤ × ℤ := (0, 0)
def zivOne : ℤ × ℤ := (SC64Z, SC64Z)
def zivAdd (a b : ℤ × ℤ) : ℤ × ℤ := (a.1 + b.1, a.2 + b.2)
def zivSub (a b : ℤ × ℤ) : ℤ × ℤ := (a.1 - b.2, a.2 - b.1)
def zivNeg (a : ℤ × ℤ) : ℤ × ℤ := (-a.2, -a.1)
def zivScale2 (a : ℤ × ℤ) : ℤ × ℤ := (2 * a.1, 2 * a.2)
def zivDiv2 (a : ℤ × ℤ) : ℤ × ℤ := (a.1 / 2, (a.2 + 1) / 2)
def zivWiden (a : ℤ × ℤ) (r : ℕ) : ℤ × ℤ := (a.1 - (r : ℤ), a.2 + (r : ℤ))
def zivAbsUp (a : ℤ × ℤ) : ℕ := max a.1.natAbs a.2.natAbs
def zivPosDn (a : ℤ × ℤ) : ℕ := if 0 ≤ a.1 then a.1.toNat else 0
def zivPosUp (a : ℤ × ℤ) : ℕ := if 0 ≤ a.2 then a.2.toNat else 0

def zivMul (a b : ℤ × ℤ) : ℤ × ℤ :=
  let al := a.1; let ah := a.2; let bl := b.1; let bh := b.2
  if 0 ≤ bl then
    ((if 0 ≤ al then al * bl else al * bh) / SC64Z,
     ((if 0 ≤ ah then ah * bh else ah * bl) + SC64Z_M1) / SC64Z)
  else if bh ≤ 0 then
    ((if 0 ≤ ah then ah * bl else ah * bh) / SC64Z,
     ((if 0 ≤ al then al * bh else al * bl) + SC64Z_M1) / SC64Z)
  else
    let p1 := al * bl; let p2 := al * bh; let p3 := ah * bl; let p4 := ah * bh
    (min (min p1 p2) (min p3 p4) / SC64Z,
     (max (max p1 p2) (max p3 p4) + SC64Z_M1) / SC64Z)

def zivMulPos (a : ℤ × ℤ) (lo hi : ℕ) : ℤ × ℤ :=
  let al := a.1; let ah := a.2; let bl : ℤ := lo; let bh : ℤ := hi
  ((if 0 ≤ al then al * bl else al * bh) / SC64Z,
   ((if 0 ≤ ah then ah * bh else ah * bl) + SC64Z_M1) / SC64Z)

def invFact19 : List (ℕ × ℕ) := invFactPairs.take 19

/-! Fast Polynomial Exponentials & Hyperbolics (Zero `decay64` in Inner Loops!) -/

def expPoly6 (u : ℕ) : ℕ :=
  let u2 := mul64Up u u; let u3 := mul64Up u2 u; let u4 := mul64Up u2 u2
  let u5 := mul64Up u4 u; let u6 := mul64Up u4 u2
  SC64 + u + (u2 + 1) / 2 + (u3 + 5) / 6 + (u4 + 23) / 24 + (u5 + 119) / 120 + (u6 + 299) / 300

def expSmallUpZ (u : ℤ) : ℕ :=
  if 0 ≤ u then
    let un := u.toNat
    if un ≤ SC64 then expPoly6 un
    else
      let e := expPoly6 ((un + 1) >>> 1)
      mul64Up e e
  else
    let v := (-u).toNat
    let v2 := mul64Dn v v; let v3 := mul64Dn v2 v; let v4 := mul64Dn v2 v2
    div64Up SC64 (SC64 + v + (v2 >>> 1) + v3 / 6 + v4 / 24)

def coshSinhcFast (a : ℕ) : ℕ × ℕ :=
  if a ≤ SC64 then
    let a2 := mul64Up a a; let a4 := mul64Up a2 a2
    (SC64 + (a2 + 1) / 2 + (a4 + 19) / 20, SC64 + (a2 + 5) / 6 + (a4 + 99) / 100)
  else
    let h := (a + 1) >>> 1
    let h2 := mul64Up h h; let h4 := mul64Up h2 h2
    let ch2 := SC64 + (h2 + 1) / 2 + (h4 + 19) / 20
    let sh2 := SC64 + (h2 + 5) / 6 + (h4 + 99) / 100
    (2 * mul64Up ch2 ch2 - SC64, mul64Up sh2 ch2)

def decayShiftDn (zUp sB bk : ℕ) : ℕ :=
  let num := 1000 * mul64Up zUp zUp + 2 * sB * SC64
  let sub := 2 * bk * SC64
  if num ≤ sub then SC64 else decay64Dn (num - sub) DEN2000

def decayHalfShiftUp (zDn sB bk : ℕ) : ℕ :=
  let num := 1000 * mul64Dn zDn zDn + sB * SC64
  let sub := bk * SC64
  if num ≥ sub then decay64Up (num - sub) DEN2000
  else expPos64Up (sub - num) DEN2000

def decayHalfShiftDn (zUp sB bk : ℕ) : ℕ :=
  let num := 1000 * mul64Up zUp zUp + sB * SC64
  let sub := bk * SC64
  if num ≥ sub then decay64Dn (num - sub) DEN2000
  else div64Dn SC64 (decay64Up (sub - num) DEN2000)

/-! Band 0 & Bands 1..5 Evaluators -/

def band0PSumLoop (ysqDn : ℕ) : List ℕ → ℕ → ℕ → ℕ
  | [], _, acc => acc
  | m :: ms, y2p, acc =>
    band0PSumLoop ysqDn ms (mul64Dn y2p ysqDn) (acc + mul64Dn m y2p)

def bandPSumLoop (tIv : ℤ × ℤ) : List SIv → ℤ × ℤ → ℤ × ℤ → ℤ × ℤ
  | [], _, acc => acc
  | m :: ms, tp, acc =>
    bandPSumLoop tIv ms (zivMul tp tIv) (zivAdd acc (zivMul (sivToZiv m) tp))

def band0CSLoop (y2Dn y2Up : ℕ) :
    List SIv → List (ℕ × ℕ) → Bool → ℕ → ℕ →
    (ℤ × ℤ) → (ℤ × ℤ) → (ℤ × ℤ) → (ℤ × ℤ) → (ℤ × ℤ) →
    (ℤ × ℤ) → (ℤ × ℤ) → (ℤ × ℤ) → (ℤ × ℤ) → (ℤ × ℤ) →
    ((ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ)) ×
    ((ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ))
  | w0 :: w1 :: w2 :: w3 :: w4 :: ws, (fd, fu) :: fs, isEven, ypd, ypu,
    c0, c1, c2, c3, c4, s0, s1, s2, s3, s4 =>
    let cd := mul64Dn ypd fd
    let cu := mul64Up ypu fu
    if isEven then
      band0CSLoop y2Dn y2Up (w1 :: w2 :: w3 :: w4 :: ws) fs false
        (mul64Dn ypd y2Dn) (mul64Up ypu y2Up)
        (zivAdd c0 (zivMulPos (sivToZiv w0) cd cu))
        (zivAdd c1 (zivMulPos (sivToZiv w1) cd cu))
        (zivAdd c2 (zivMulPos (sivToZiv w2) cd cu))
        (zivAdd c3 (zivMulPos (sivToZiv w3) cd cu))
        (zivAdd c4 (zivMulPos (sivToZiv w4) cd cu))
        s0 s1 s2 s3 s4
    else
      band0CSLoop y2Dn y2Up (w1 :: w2 :: w3 :: w4 :: ws) fs true
        (mul64Dn ypd y2Dn) (mul64Up ypu y2Up)
        c0 c1 c2 c3 c4
        (zivAdd s0 (zivMulPos (sivToZiv w0) cd cu))
        (zivAdd s1 (zivMulPos (sivToZiv w1) cd cu))
        (zivAdd s2 (zivMulPos (sivToZiv w2) cd cu))
        (zivAdd s3 (zivMulPos (sivToZiv w3) cd cu))
        (zivAdd s4 (zivMulPos (sivToZiv w4) cd cu))
  | _, _, _, _, _, c0, c1, c2, c3, c4, s0, s1, s2, s3, s4 =>
    ((c0, c1, c2, c3, c4), (s0, s1, s2, s3, s4))

def bandIrLoop (t2 : ℤ × ℤ) :
    List SIv → List (ℕ × ℕ) → ℤ × ℤ →
    (ℤ × ℤ) → (ℤ × ℤ) → (ℤ × ℤ) → (ℤ × ℤ) → (ℤ × ℤ) →
    (ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ)
  | w0 :: w1 :: w2 :: w3 :: w4 :: ws, (fd, fu) :: fs, tp2, r0, r1, r2, r3, r4 =>
    let cf := zivMulPos tp2 fd fu
    bandIrLoop t2 (w1 :: w2 :: w3 :: w4 :: ws) fs (zivMul tp2 t2)
      (zivAdd r0 (zivMul (sivToZiv w0) cf))
      (zivAdd r1 (zivMul (sivToZiv w1) cf))
      (zivAdd r2 (zivMul (sivToZiv w2) cf))
      (zivAdd r3 (zivMul (sivToZiv w3) cf))
      (zivAdd r4 (zivMul (sivToZiv w4) cf))
  | _, _, _, r0, r1, r2, r3, r4 => (r0, r1, r2, r3, r4)

def bandCutLim : ℕ → ℕ
  | 4 => TEN64
  | 5 => TWELVE64
  | _ => EIGHT64

def evalBand0 (yDn yUp gDn gUp bk : ℕ) : ℕ × ℕ :=
  if yUp > EIGHT64 then (0, 0)
  else
    let rad := radUp 0
    let pPos := band0PSumLoop (mul64Dn yDn yDn) mIn0Even SC64 0
    let exArg := 1000 * (mul64Up yUp yUp + 2 * mul64Up (yUp + P014_UP) rad + mul64Up rad rad)
    let subBk := 2 * bk * SC64
    let exDn := if exArg > subBk then decay64Dn (exArg - subBk) DEN2000 else SC64
    let p0 := 2 * mul64Dn pPos (mul64Dn PHI0_DN exDn)
    let yIz : ℤ × ℤ := (yDn, yUp)
    let gIz : ℤ × ℤ := (gDn, gUp)
    let A0 := zivSub zivOne (zivMul yIz gIz)
    let B0 := zivAdd yIz gIz
    match band0CSLoop (2 * yDn) (2 * yUp) wOutZ0 invFact19 true SC64 SC64
            zivZero zivZero zivZero zivZero zivZero
            zivZero zivZero zivZero zivZero zivZero with
    | ((ic0, _ic1, ic2, _ic3, ic4), (_is0, is1, _is2, is3, _is4)) =>
      match wRem0, wOutZ0 with
      | [rm0, rm1, rm2, rm3, rm4], a0 :: _ :: a2 :: _ :: a4 :: _ =>
        let c0 := zivWiden ic0 rm0
        let c2 := zivWiden ic2 rm2
        let c4 := zivWiden ic4 rm4
        let s1 := zivWiden is1 rm1
        let s3 := zivWiden is3 rm3
        let w0 := sivToZiv a0
        let w2 := sivToZiv a2
        let w4 := sivToZiv a4
        let pA := zivAdd (zivAdd (zivMul (zivMul A0 A0) (zivSub c0 w0))
                    (zivMul (zivNeg (zivScale2 A0)) (zivSub c2 w2))) (zivSub c4 w4)
        let pB := zivSub (zivMul (zivMul B0 A0) s1) (zivMul B0 s3)
        let pC := zivMul (zivMul B0 B0) (zivAdd c2 w2)
        let tot0 := zivAdd (zivAdd (zivDiv2 pA) pB) (zivDiv2 pC)
        let val0 := zivPosUp tot0
        let y15 := yUp + P015_UP
        let g15 := gUp + P015_UP
        let qdd := 2 * mul64Up (expPos64Up (mul64Up P015_UP yUp) SC64)
                     (mul64Up y15 (mul64Up y15 g15 + SC64) + yUp + gUp + P030_UP)
        let exUp := decayHalfShiftUp yDn 0 bk
        let sv0 := mul64Up (mul64Up PHI0_UP exUp) (2 * sqrt64Up val0 + mul64Up rad (mul64Up qdd (w0SqrtUp 0)))
        (p0, sv0)
      | _, _ => (p0, 0)

def evalBandPos (bi yDn yUp gDn gUp bk : ℕ) : ℕ × ℕ :=
  let cDn := c0Dn bi
  let cUp := c0Up bi
  let tIv : ℤ × ℤ := ((yDn : ℤ) - (cUp : ℤ), (yUp : ℤ) - (cDn : ℤ))
  let tAbsUp := zivAbsUp tIv
  if tAbsUp > bandCutLim bi then (0, 0)
  else
    let tAbsDn := max (yDn - cUp) (cDn - yUp)
    let rad := radUp bi
    let sB := sBand bi
    let pAcc := bandPSumLoop tIv (mInZ bi) zivOne zivZero
    let exArg := 1000 * (mul64Up tAbsUp tAbsUp + 2 * mul64Up (tAbsUp + P014_UP) rad + mul64Up rad rad) + 2 * sB * SC64
    let subBk := 2 * bk * SC64
    let exDn := if exArg > subBk then decay64Dn (exArg - subBk) DEN2000 else SC64
    let pBi := mul64Dn (zivPosDn pAcc) (mul64Dn PHI0_DN exDn)
    let dg : ℤ × ℤ := ((cDn : ℤ) - (gUp : ℤ), (cUp : ℤ) - (gDn : ℤ))
    let p0 := zivAdd zivOne (zivMul tIv dg)
    let p1 := zivSub tIv dg
    let a0 := zivMul p0 p0
    let a1 := zivScale2 (zivMul p0 p1)
    let a2 := zivSub (zivMul p1 p1) (zivScale2 p0)
    let a3 := zivNeg (zivScale2 p1)
    let t2 := zivScale2 tIv
    let fs := if tAbsUp ≤ EIGHT64 then invFact19 else invFactPairs
    match bandIrLoop t2 (wOutZ bi) fs zivOne zivZero zivZero zivZero zivZero zivZero with
    | (ir0, ir1, ir2, ir3, ir4) =>
      match wRem bi with
      | [rm0, rm1, rm2, rm3, rm4] =>
        let r0 := zivWiden ir0 rm0
        let r1 := zivWiden ir1 rm1
        let r2 := zivWiden ir2 rm2
        let r3 := zivWiden ir3 rm3
        let r4 := zivWiden ir4 rm4
        let vExIz := zivAdd (zivAdd (zivAdd (zivAdd (zivMul a0 r0) (zivMul a1 r1))
                       (zivMul a2 r2)) (zivMul a3 r3)) r4
        let vEx := zivPosUp vExIz
        let dqSh := mul64Up rad (zivAbsUp p1 + P028_UP + rad)
        let exTNum := 1000 * mul64Dn tAbsDn tAbsDn + sB * SC64
        let exTSub := bk * SC64 + 2000 * mul64Up (tAbsUp + P014_UP) rad
        let exT := if exTNum ≥ exTSub then decay64Up (exTNum - exTSub) DEN2000
                   else expPos64Up (exTSub - exTNum) DEN2000
        let sv1 := mul64Up (mul64Up PHI0_UP exT) (sqrt64Up vEx + mul64Up dqSh (sqrt64Up (zivPosUp r0)))
        let ycDn := (yDn + cDn) - P015_UP
        let sv2 := 15000 * mul64Up (mul64Up PHI0_UP (decayHalfShiftUp ycDn sB bk)) (w0SqrtUp bi)
        (pBi, sv1 + sv2)
      | _ => (pBi, 0)

/-! Cut Evaluator (with 9-distance Fast Path) -/

def qi64 (yDn yUp gDn gUp sC bk lo hi md mu ru : ℕ) : (ℤ × ℤ) × ℕ :=
  let ymaDn := max (yDn - mu) (md - yUp)
  let ymaUp := max (natAbsDiff yDn mu) (natAbsDiff yUp md)
  let e1Dn := decayHalfShiftDn ymaUp sC bk
  let e1Up := decayHalfShiftUp ymaDn sC bk
  let t1 := zivMulPos ((md : ℤ) - (gUp : ℤ), (mu : ℤ) - (gDn : ℤ))
              (mul64Dn PHI0_DN e1Dn) (mul64Up PHI0_UP e1Up)
  let ypDn := yDn + md
  let ypUp := yUp + mu
  let e2Dn := decayHalfShiftDn ypUp sC bk
  let e2Up := decayHalfShiftUp ypDn sC bk
  let t2 := zivMulPos (-((mu + gUp : ℕ) : ℤ), -((md + gDn : ℕ) : ℤ))
              (mul64Dn PHI0_DN e2Dn) (mul64Up PHI0_UP e2Up)
  let qm := zivAdd t1 t2
  let z1Min := max (yDn - hi) (lo - yUp)
  let z1Max := max (max (natAbsDiff yUp lo) (natAbsDiff yDn lo))
                   (max (natAbsDiff yUp hi) (natAbsDiff yDn hi))
  let ug1Max := max (max (natAbsDiff lo gDn) (natAbsDiff lo gUp))
                    (max (natAbsDiff hi gDn) (natAbsDiff hi gUp))
  let dp1 := mul64Up (SC64 + mul64Up ug1Max z1Max) (mul64Up PHI0_UP (decayHalfShiftUp z1Min sC bk))
  let z2Min := yDn + lo
  let z2Max := yUp + hi
  let dp2 := mul64Up (SC64 + mul64Up (hi + gUp) z2Max) (mul64Up PHI0_UP (decayHalfShiftUp z2Min sC bk))
  (qm, mul64Up ru (dp1 + dp2))

def evalCut (yDn yUp gDn gUp bk invS : ℕ) (cb : CutBox) : ℕ :=
  let z1a := max (yDn - cb.ah) (cb.al - yUp)
  let z1b := max (yDn - cb.bh) (cb.bl - yUp)
  let zMin := min z1a z1b
  if zMin > NINE64 then
    let val := 400 * mul64Up cb.rinvSc (mul64Up PHI0_UP (decayHalfShiftUp zMin cb.sCut bk))
    (mul64Up val invS + 65535) >>> 16
  else
    match qi64 yDn yUp gDn gUp cb.sCut bk cb.al cb.ah cb.amD cb.amU cb.ar with
    | (qa, ea) =>
      match qi64 yDn yUp gDn gUp cb.sCut bk cb.bl cb.bh cb.bmD cb.bmU cb.br with
      | (qb, eb) =>
        let diff := zivSub qa qb
        let cval := mul64Up cb.rinvSc (zivAbsUp diff + ea + eb)
        (mul64Up cval invS + 65535) >>> 16

/-! Band-6 Fast Outer Evaluator (Zero `decay64` in `outerBlocksLoop`!) -/

def outerBlocksLoop (yDn yUp gDn gUp tmDn tmUp other6 e0 e1 e2 e3 e4 e5 e6 e7 e8 : ℕ) : List OuterBlock → ℕ → ℕ
  | [], acc => acc
  | blk :: blks, acc =>
    let mm := (blk.mLo + blk.mHi) >>> 1
    let mr := mrefOfMid mm
    let eRef := erefOfMid mm e0 e1 e2 e3 e4 e5 e6 e7 e8
    let uUp := (zivMul ((yDn : ℤ) - (mr : ℤ), (yUp : ℤ) - (mr : ℤ))
                       ((blk.mLo : ℤ) - (mr : ℤ), (blk.mHi : ℤ) - (mr : ℤ))).2
    let phUp := mul64Up eRef (expSmallUpZ uUp)
    let zMax := max (max (natAbsDiff yUp blk.mLo) (natAbsDiff yDn blk.mLo))
                    (max (natAbsDiff yUp blk.mHi) (natAbsDiff yDn blk.mHi))
    match coshSinhcFast (mul64Up zMax blk.rMax) with
    | (ch, sh) =>
      let qa := zivMul ((yDn : ℤ) - (blk.mLo : ℤ), (yUp : ℤ) - (blk.mLo : ℤ))
                       ((blk.mLo : ℤ) - (gUp : ℤ), (blk.mLo : ℤ) - (gDn : ℤ))
      let qb := zivMul ((yDn : ℤ) - (blk.mHi : ℤ), (yUp : ℤ) - (blk.mHi : ℤ))
                       ((blk.mHi : ℤ) - (gUp : ℤ), (blk.mHi : ℤ) - (gDn : ℤ))
      let qLo := min qa.1 qb.1
      let qHi0 := max qa.2 qb.2
      let qHi := if blk.mLo ≤ tmUp && tmDn ≤ blk.mHi then
                   let yg := max (natAbsDiff yUp gDn) (natAbsDiff yDn gUp)
                   max qHi0 (((mul64Up yg yg + 3) >>> 2 : ℕ) : ℤ)
                 else qHi0
      let upV : ℤ := (ch : ℤ) + (if 0 ≤ qHi then (mul64Up qHi.toNat sh : ℤ) else qHi)
      let loV : ℤ := SC64Z + (if qLo < 0 then -((mul64Up (-qLo).toNat sh : ℕ) : ℤ) else qLo)
      let fac := max upV.natAbs loV.natAbs
      let d := mul64Up phUp fac + other6
      outerBlocksLoop yDn yUp gDn gUp tmDn tmUp other6 e0 e1 e2 e3 e4 e5 e6 e7 e8 blks (acc + mul64Up blk.wUp (mul64Up d d))

def evalOuterPart (yDn yUp gDn gUp bk pSum : ℕ) (farLo farHi : Bool)
    (far6Num other6 tmDn tmUp e0 e1 e2 e3 e4 e5 e6 e7 e8 : ℕ) (op : OuterPart) : ℕ :=
  let denP :=
    if farLo then pSum
    else
      let dP := max (max (natAbsDiff yUp op.loP) (natAbsDiff yDn op.loP))
                    (max (natAbsDiff yUp op.hiP) (natAbsDiff yDn op.hiP))
      pSum + mul64Dn MOST_T_SC_UP (mul64Dn KEEP_DN (mul64Dn PHI0_DN (decayShiftDn dP 34500 bk)))
  if farLo || farHi then
    let v6Val := mul64Up (mul64Up MOST_T_SQRT_UP far6Num) (sqrt64Up (div64Up SC64 denP))
    (v6Val + 65535) >>> 16
  else
    let v6 := outerBlocksLoop yDn yUp gDn gUp tmDn tmUp other6 e0 e1 e2 e3 e4 e5 e6 e7 e8 op.blocks 0
    let v6Tot := mul64Up MOST_T_SC_UP v6
    (sqrt64Up (div64Up v6Tot denP) + 65535) >>> 16

def farOrNear (yDn yUp bk invS : ℕ) (bi sv : ℕ) : ℕ :=
  let tAbsUp := max (natAbsDiff yDn (c0Up bi)) (natAbsDiff yUp (c0Dn bi))
  let val := if tAbsUp > bandCutLim bi then
               let tAbsDn := max (yDn - c0Up bi) (c0Dn bi - yUp)
               let d5 := tAbsDn - P050_UP
               30000 * mul64Up PHI0_UP (decayHalfShiftUp d5 0 bk)
             else sv
  (mul64Up val invS + 65535) >>> 16

def computeBk (yDn yUp : ℕ) : ℕ :=
  let b0 := ((500 * mul64Dn yDn yDn) >>> 64)
  let z1 := max (yDn - c0Up 1) (c0Dn 1 - yUp)
  let b1 := ((500 * mul64Dn z1 z1) >>> 64)
  let z2 := max (yDn - c0Up 2) (c0Dn 2 - yUp)
  let b2 := ((500 * mul64Dn z2 z2) >>> 64) + 1500
  let z3 := max (yDn - c0Up 3) (c0Dn 3 - yUp)
  let b3 := ((500 * mul64Dn z3 z3) >>> 64) + 5200
  let z4 := max (yDn - c0Up 4) (c0Dn 4 - yUp)
  let b4 := ((500 * mul64Dn z4 z4) >>> 64) + 11000
  let z5 := max (yDn - c0Up 5) (c0Dn 5 - yUp)
  let b5 := ((500 * mul64Dn z5 z5) >>> 64) + 19500
  let dIn := max (yDn - OUTER_ALL_HI_UP) (OUTER_ALL_LO_DN - yUp)
  let b6 := ((500 * mul64Dn dIn dIn) >>> 64) + 34500
  let m := min (min (min b0 b1) (min b2 b3)) (min (min b4 b5) b6)
  m - 200

def assembleFirstRow (yDn yUp gDn gUp bk : ℕ)
    (b0 b1 b2 b3 b4 b5 : ℕ × ℕ) : List ℕ :=
  let pSum := b0.1 + b1.1 + b2.1 + b3.1 + b4.1 + b5.1
  let dOutAll := max (max (natAbsDiff yUp OUTER_ALL_LO_DN) (natAbsDiff yDn OUTER_ALL_LO_DN))
                     (max (natAbsDiff yUp OUTER_ALL_HI_UP) (natAbsDiff yDn OUTER_ALL_HI_UP))
  let lower6 := mul64Dn LEAST_KEEP_SC_DN (mul64Dn PHI0_DN (decayShiftDn dOutAll 34500 bk))
  let den := pSum + lower6
  let invS := sqrt64Up (div64Up SC64 den)
  let r0 := farOrNear yDn yUp bk invS 0 b0.2
  let r1 := farOrNear yDn yUp bk invS 1 b1.2
  let r2 := farOrNear yDn yUp bk invS 2 b2.2
  let r3 := farOrNear yDn yUp bk invS 3 b3.2
  let r4 := farOrNear yDn yUp bk invS 4 b4.2
  let r5 := farOrNear yDn yUp bk invS 5 b5.2
  let rCuts := cutBoxes.map (evalCut yDn yUp gDn gUp bk invS)
  let farLo := yUp ≤ THIRTYFIVE64
  let farHi := FIFTYFIVE64 ≤ yDn
  let far6Num :=
    if farLo then 30000 * mul64Up PHI0_UP (decayHalfShiftUp (FLOOR6_64 - yUp) 34500 bk)
    else if farHi then 30000 * mul64Up PHI0_UP (decayHalfShiftUp (yDn - CEIL6_64) 34500 bk)
    else 0
  let other6 := if farLo || farHi then 0 else 15000 * mul64Up PHI0_UP (decayHalfShiftUp (yDn + FLOOR6_64) 34500 bk)
  let tmDn := (yDn + gDn) >>> 1
  let tmUp := (yUp + gUp + 1) >>> 1
  let e0 := if farLo || farHi then 0 else mul64Up PHI0_UP (decayHalfShiftUp (max (yDn - MREF0) (MREF0 - yUp)) 34500 bk)
  let e1 := if farLo || farHi then 0 else mul64Up PHI0_UP (decayHalfShiftUp (max (yDn - MREF1) (MREF1 - yUp)) 34500 bk)
  let e2 := if farLo || farHi then 0 else mul64Up PHI0_UP (decayHalfShiftUp (max (yDn - MREF2) (MREF2 - yUp)) 34500 bk)
  let e3 := if farLo || farHi then 0 else mul64Up PHI0_UP (decayHalfShiftUp (max (yDn - MREF3) (MREF3 - yUp)) 34500 bk)
  let e4 := if farLo || farHi then 0 else mul64Up PHI0_UP (decayHalfShiftUp (max (yDn - MREF4) (MREF4 - yUp)) 34500 bk)
  let e5 := if farLo || farHi then 0 else mul64Up PHI0_UP (decayHalfShiftUp (max (yDn - MREF5) (MREF5 - yUp)) 34500 bk)
  let e6 := if farLo || farHi then 0 else mul64Up PHI0_UP (decayHalfShiftUp (max (yDn - MREF6) (MREF6 - yUp)) 34500 bk)
  let e7 := if farLo || farHi then 0 else mul64Up PHI0_UP (decayHalfShiftUp (max (yDn - MREF7) (MREF7 - yUp)) 34500 bk)
  let e8 := if farLo || farHi then 0 else mul64Up PHI0_UP (decayHalfShiftUp (max (yDn - MREF8) (MREF8 - yUp)) 34500 bk)
  let rOut := outerParts.map (evalOuterPart yDn yUp gDn gUp bk pSum farLo farHi far6Num other6 tmDn tmUp e0 e1 e2 e3 e4 e5 e6 e7 e8)
  [r0, r1, r2, r3, r4, r5] ++ rCuts ++ rOut



/-- Compute the 28 scaled (`2^48 * √384`) row entries for site `k ∈ [1, 23040]`. -/
def evalSiteRow (k : ℕ) : List ℕ :=
  let yDn := (k * SC64) / 384
  let yUp := (k * SC64 + 383) / 384
  let g48 := (evalG144 k) >>> 96
  let gDn := (g48 - 1) <<< 16
  let gUp := (g48 + 2) <<< 16
  let bk := computeBk yDn yUp
  assembleFirstRow yDn yUp gDn gUp bk (evalBand0 yDn yUp gDn gUp bk)
    (evalBandPos 1 yDn yUp gDn gUp bk) (evalBandPos 2 yDn yUp gDn gUp bk)
    (evalBandPos 3 yDn yUp gDn gUp bk) (evalBandPos 4 yDn yUp gDn gUp bk)
    (evalBandPos 5 yDn yUp gDn gUp bk)

/-! Single-Pass CPS 286-Entry Outer Product Accumulator (Zero `Prod`, Zero `++`) -/

def addScaledGo (ri : ℕ) : List ℕ → List ℕ → (List ℕ → List ℕ) → List ℕ
  | [], acc, k => k acc
  | rj :: rs, a :: as, k => (a + ri * rj) :: addScaledGo ri rs as k
  | _, [], _ => []

def addDiagList : List ℕ → List ℕ → List ℕ
  | [], acc => acc
  | rp :: rs, a :: as => (a + rp * rp) :: addDiagList rs as
  | _, [] => []

def addRowOuter : ℕ → List ℕ → List ℕ → List ℕ
  | 0, remRow, acc => addDiagList remRow acc
  | n + 1, ri :: rs, acc => addScaledGo ri (ri :: rs) acc (addRowOuter n rs)
  | _ + 1, [], acc => acc

def zeroAcc286 : List ℕ := List.replicate 286 0

def accumChunkAux (row : ℕ → List ℕ) : ℕ → ℕ → List ℕ → List ℕ
  | _, 0, acc => acc
  | k, n + 1, acc => accumChunkAux row (k + 1) n (addRowOuter 12 (row k) acc)

def accumChunk (k0 n : ℕ) : List ℕ := accumChunkAux evalSiteRow k0 n zeroAcc286

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.SiteEval

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Chunks

open ValueFirstSheetR NatKernel Data SiteEval

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

def rowIdx (p : Fin 16) (a : Fin 13) : ℕ :=
  if a.val < 6 then a.val
  else if a.val = 6 then 12 + p.val
  else a.val - 1

def pairIdx28 (u v : ℕ) : ℕ :=
  if u < 12 then u * (57 - u) / 2 + (v - u)
  else 270 + (u - 12)

def pairIdx (p : Fin 16) (a b : Fin 13) : ℕ :=
  let u := rowIdx p a
  let v := rowIdx p b
  pairIdx28 (min u v) (max u v)

theorem rowIdx_lt_28 (p : Fin 16) (a : Fin 13) : rowIdx p a < 28 := by
  unfold rowIdx; split_ifs <;> omega

theorem pairIdx_lt_286 (p : Fin 16) (a b : Fin 13) : pairIdx p a b < 286 := by
  have hbnd : ∀ u v : ℕ, u < 28 → v < 28 → pairIdx28 u v < 286 := by
    intro u v hu hv
    unfold pairIdx28
    split_ifs with h
    · interval_cases u <;> omega
    · omega
  exact hbnd _ _ (lt_of_le_of_lt (min_le_left _ _) (rowIdx_lt_28 p a))
    (max_lt (rowIdx_lt_28 p a) (rowIdx_lt_28 p b))

private theorem list_getD_drop {α : Type*} (l : List α) (d : α) (n k : ℕ) :
    (l.drop n).getD k d = l.getD (n + k) d := by
  rw [List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_drop]

private theorem addScaledGo_spec (ri : ℕ) (kfn : List ℕ → List ℕ) :
    ∀ (rs acc : List ℕ), rs.length ≤ acc.length →
      (addScaledGo ri rs acc kfn).length = rs.length + (kfn (acc.drop rs.length)).length ∧
      (∀ idx, idx < rs.length →
        (addScaledGo ri rs acc kfn).getD idx 0 = acc.getD idx 0 + ri * rs.getD idx 0) ∧
      (∀ idx, rs.length ≤ idx →
        (addScaledGo ri rs acc kfn).getD idx 0 = (kfn (acc.drop rs.length)).getD (idx - rs.length) 0) := by
  intro rs
  induction rs with
  | nil => intro acc _; simp [addScaledGo]
  | cons rj rs ih =>
    intro acc hlen
    rcases acc with _ | ⟨a, as⟩
    · simp at hlen
    · simp only [addScaledGo, List.length_cons, List.drop_succ_cons]
      have hrec := ih as (by simp at hlen; omega)
      refine ⟨by rw [hrec.1]; omega, fun idx hidx => ?_, fun idx hidx => ?_⟩
      · cases idx with
        | zero => simp
        | succ idx' =>
          simp only [List.getD_cons_succ]
          exact hrec.2.1 idx' (Nat.lt_of_succ_lt_succ hidx)
      · cases idx with
        | zero => omega
        | succ idx' =>
          simp only [List.getD_cons_succ, show idx' + 1 - (rs.length + 1) = idx' - rs.length by omega]
          exact hrec.2.2 idx' (by omega)

private theorem addDiagList_spec :
    ∀ (rs acc : List ℕ), rs.length = acc.length →
      (addDiagList rs acc).length = rs.length ∧
      ∀ k, k < rs.length → (addDiagList rs acc).getD k 0 = acc.getD k 0 + rs.getD k 0 * rs.getD k 0 := by
  intro rs
  induction rs with
  | nil => intro acc hlen; cases acc <;> simp_all [addDiagList]
  | cons rp rs ih =>
    intro acc hlen
    rcases acc with _ | ⟨a, as⟩
    · simp at hlen
    · have hrec := ih as (by simpa using hlen)
      refine ⟨by simp [addDiagList, hrec.1], fun k hk => ?_⟩
      cases k with
      | zero => simp [addDiagList]
      | succ k' => simp only [addDiagList, List.getD_cons_succ]; exact hrec.2 k' (Nat.lt_of_succ_lt_succ hk)

private theorem addRowOuter_gen :
    ∀ (n : ℕ) (remRow acc : List ℕ),
      remRow.length = n + 16 →
      acc.length = n * (n + 33) / 2 + 16 →
      (addRowOuter n remRow acc).length = acc.length ∧
      (∀ u v, u < n → u ≤ v → v < n + 16 →
        let idx := u * (2 * n + 33 - u) / 2 + (v - u)
        (addRowOuter n remRow acc).getD idx 0 =
          acc.getD idx 0 + remRow.getD u 0 * remRow.getD v 0) ∧
      (∀ q, q < 16 →
        let idx := n * (n + 33) / 2 + q
        (addRowOuter n remRow acc).getD idx 0 =
          acc.getD idx 0 + remRow.getD (n + q) 0 * remRow.getD (n + q) 0) := by
  intro n
  induction n with
  | zero =>
    intro remRow acc hr ha
    simp only [Nat.zero_add, Nat.zero_mul, Nat.zero_div] at hr ha ⊢
    have hd := addDiagList_spec remRow acc (by omega)
    refine ⟨by simp [addRowOuter, hd.1, hr, ha], fun u _ hu => by omega, fun q hq => ?_⟩
    simpa [addRowOuter] using hd.2 q (by omega)
  | succ m ih =>
    intro remRow acc hr ha
    rcases remRow with _ | ⟨ri, rs⟩
    · simp at hr
    · simp only [addRowOuter]
      have hrs_len : rs.length = m + 16 := by simp at hr; omega
      have htri : (m + 1) * (m + 1 + 33) / 2 = (m + 17) + m * (m + 33) / 2 := by
        have h1 : (m + 1) * (m + 34) = 2 * (m + 17) + m * (m + 33) := by ring
        rw [show m + 1 + 33 = m + 34 by omega, h1]
        omega
      have hsc_le : (ri :: rs).length ≤ acc.length := by simp; omega
      have hsc := addScaledGo_spec ri (addRowOuter m rs) (ri :: rs) acc hsc_le
      have hdrop_len : (acc.drop (ri :: rs).length).length = m * (m + 33) / 2 + 16 := by
        rw [List.length_drop]; simp [hrs_len]; omega
      have hrec := ih rs (acc.drop (ri :: rs).length) hrs_len hdrop_len
      refine ⟨by rw [hsc.1, hrec.1, hdrop_len]; simp [hrs_len]; omega, ?_, ?_⟩
      · intro u v hu huv hv
        cases u with
        | zero =>
          have hidx0 : 0 * (2 * (m + 1) + 33 - 0) / 2 + (v - 0) = v := by omega
          rw [hidx0]; exact hsc.2.1 v (by simp; omega)
        | succ u' =>
          cases v with
          | zero => omega
          | succ v' =>
            have hidx : (u' + 1) * (2 * (m + 1) + 33 - (u' + 1)) / 2 + (v' + 1 - (u' + 1)) =
                (m + 17) + (u' * (2 * m + 33 - u') / 2 + (v' - u')) := by
              have h1 : (u' + 1) * (2 * m + 34 - u') = 2 * (m + 17) + u' * (2 * m + 33 - u') := by
                zify [show u' ≤ 2 * m + 33 by omega, show u' ≤ 2 * m + 34 by omega]; ring
              rw [show 2 * (m + 1) + 33 - (u' + 1) = 2 * m + 34 - u' by omega, h1]
              omega
            have hrl : (ri :: rs).length = m + 17 := by simp [hrs_len]
            rw [hidx, hsc.2.2 _ (by omega), hrl,
                show m + 17 + (u' * (2 * m + 33 - u') / 2 + (v' - u')) - (m + 17) =
                  u' * (2 * m + 33 - u') / 2 + (v' - u') by omega]
            rw [show acc.drop (m + 17) = acc.drop (ri :: rs).length by rw [hrl]]
            rw [hrec.2.1 u' v' (by omega) (by omega) (by omega), list_getD_drop, hrl]
            simp only [List.getD_cons_succ]
      · intro q hq
        have hrl : (ri :: rs).length = m + 17 := by simp [hrs_len]
        rw [htri, hsc.2.2 _ (by omega), hrl,
            show m + 17 + m * (m + 33) / 2 + q - (m + 17) = m * (m + 33) / 2 + q by omega]
        rw [show acc.drop (m + 17) = acc.drop (ri :: rs).length by rw [hrl]]
        rw [hrec.2.2 q hq, list_getD_drop, hrl]
        have heq1 : m + 17 + (m * (m + 33) / 2 + q) = m + 17 + m * (m + 33) / 2 + q := by omega
        have heq2 : m + 1 + q = (m + q) + 1 := by omega
        rw [heq1, heq2]; simp only [List.getD_cons_succ]

theorem addRowOuter_12_spec {row acc : List ℕ} (hr : row.length = 28) (ha : acc.length = 286) :
    (addRowOuter 12 row acc).length = 286 ∧
    ∀ (p : Fin 16) (a b : Fin 13),
      (addRowOuter 12 row acc).getD (pairIdx p a b) 0 =
        acc.getD (pairIdx p a b) 0 + row.getD (rowIdx p a) 0 * row.getD (rowIdx p b) 0 := by
  have hgen := addRowOuter_gen 12 row acc (by omega) (by omega)
  refine ⟨by rw [hgen.1, ha], fun p a b => ?_⟩
  unfold pairIdx pairIdx28
  set u := rowIdx p a; set v := rowIdx p b
  have hu28 : u < 28 := rowIdx_lt_28 p a; have hv28 : v < 28 := rowIdx_lt_28 p b
  by_cases hlt : min u v < 12
  · rw [if_pos hlt]
    have h1 := hgen.2.1 (min u v) (max u v) hlt (min_le_max) (by omega)
    have hmul : row.getD (min u v) 0 * row.getD (max u v) 0 = row.getD u 0 * row.getD v 0 := by
      rcases le_total u v with h | h
      · rw [min_eq_left h, max_eq_right h]
      · rw [min_eq_right h, max_eq_left h, mul_comm]
    simpa only [hmul] using h1
  · rw [if_neg hlt]
    have hu12 : 12 ≤ u := by omega
    have hv12 : 12 ≤ v := by omega
    have hup : u = 12 + p.val := by unfold u rowIdx at hu12 ⊢; split_ifs at hu12 ⊢ <;> omega
    have hvp : v = 12 + p.val := by unfold v rowIdx at hv12 ⊢; split_ifs at hv12 ⊢ <;> omega
    have hmin : min u v = 12 + p.val := by rw [hup, hvp, min_self]
    have h1 := hgen.2.2 p.val p.isLt
    rw [hmin, hup, hvp]
    simpa only [show 12 * (12 + 33) / 2 = 270 by norm_num, show 12 + p.val - 12 = p.val by omega] using h1

theorem evalSiteRow_length (k : ℕ) : (evalSiteRow k).length = 28 := by
  have h (yd yu gd gu bk : ℕ) (b0 b1 b2 b3 b4 b5 : ℕ × ℕ) :
      (assembleFirstRow yd yu gd gu bk b0 b1 b2 b3 b4 b5).length = 28 := by
    simp only [assembleFirstRow, List.length_append, List.length_cons, List.length_nil,
      List.length_map]
    rfl
  unfold evalSiteRow
  exact h _ _ _ _ _ _ _ _ _ _ _

theorem accumChunkAux_spec (row : ℕ → List ℕ) (hrow : ∀ k, (row k).length = 28)
    (k0 n : ℕ) (acc : List ℕ) (ha : acc.length = 286) :
    (accumChunkAux row k0 n acc).length = 286 ∧
    ∀ (p : Fin 16) (a b : Fin 13),
      (accumChunkAux row k0 n acc).getD (pairIdx p a b) 0 =
        acc.getD (pairIdx p a b) 0 +
        ∑ j ∈ Finset.Ico k0 (k0 + n),
          (row j).getD (rowIdx p a) 0 * (row j).getD (rowIdx p b) 0 := by
  induction n generalizing k0 acc with
  | zero => simp [accumChunkAux, ha]
  | succ m ih =>
    simp only [accumChunkAux]
    have hstep := addRowOuter_12_spec (hrow k0) ha
    have hrec := ih (k0 + 1) (addRowOuter 12 (row k0) acc) hstep.1
    refine ⟨hrec.1, fun p a b => ?_⟩
    rw [hrec.2 p a b, hstep.2 p a b]
    have hsum : ∑ j ∈ Finset.Ico k0 (k0 + (m + 1)),
        (row j).getD (rowIdx p a) 0 * (row j).getD (rowIdx p b) 0 =
        (row k0).getD (rowIdx p a) 0 * (row k0).getD (rowIdx p b) 0 +
        ∑ j ∈ Finset.Ico (k0 + 1) (k0 + 1 + m),
          (row j).getD (rowIdx p a) 0 * (row j).getD (rowIdx p b) 0 := by
      rw [show k0 + (m + 1) = k0 + 1 + m by omega,
          Finset.sum_eq_sum_Ico_succ_bot (by omega : k0 < k0 + 1 + m)]
    rw [hsum]; omega

theorem accumChunk_spec (k0 n : ℕ) (p : Fin 16) (a b : Fin 13) :
    (accumChunk k0 n).getD (pairIdx p a b) 0 =
      ∑ j ∈ Finset.Ico k0 (k0 + n),
        (evalSiteRow j).getD (rowIdx p a) 0 * (evalSiteRow j).getD (rowIdx p b) 0 := by
  have hz : zeroAcc286.length = 286 := by exact List.length_replicate
  have h := (accumChunkAux_spec evalSiteRow evalSiteRow_length k0 n zeroAcc286 hz).2 p a b
  have h0 : zeroAcc286.getD (pairIdx p a b) 0 = 0 := by
    unfold zeroAcc286
    rw [List.getD_eq_getElem?_getD, List.getElem?_replicate, if_pos (pairIdx_lt_286 p a b), Option.getD_some]
  simpa only [accumChunk, h0, Nat.zero_add] using h

/-- Check that a shifted exponential is within the certified range. -/
def safeExp (bk shift z : ℕ) : Bool :=
  decide (bk * SC64 - (1000 * mul64Dn z z + shift * SC64) ≤ 20 * DEN2000)

def safeBand (yDn yUp bk i : ℕ) : Bool :=
  let z := max (yDn - c0Up i) (c0Dn i - yUp)
  let t := zivAbsUp ((yDn : ℤ) - (c0Up i : ℤ), (yUp : ℤ) - (c0Dn i : ℤ))
  safeExp bk 0 (z - P050_UP) &&
    safeExp bk (sBand i) (yDn + c0Dn i - P015_UP) &&
    decide (bk * SC64 + 2000 * mul64Up (t + P014_UP) (radUp i) -
      (1000 * mul64Dn z z + sBand i * SC64) ≤ 20 * DEN2000)

def safeCut (yDn yUp bk : ℕ) (cb : CutBox) : Bool :=
  let za := max (yDn - cb.ah) (cb.al - yUp)
  let zb := max (yDn - cb.bh) (cb.bl - yUp)
  safeExp bk cb.sCut (min za zb)

def phaseMass (yd yu bk ps : ℕ) (op : OuterPart) : ℕ :=
  if yu ≤ THIRTYFIVE64 then ps
  else
    let d := max (max (natAbsDiff yu op.loP) (natAbsDiff yd op.loP))
      (max (natAbsDiff yu op.hiP) (natAbsDiff yd op.hiP))
    ps + mul64Dn MOST_T_SC_UP (mul64Dn KEEP_DN (mul64Dn PHI0_DN (decayShiftDn d 34500 bk)))

/-- The exponential domain and denominator tests use the same grid point,
receiver bracket and shift as the row whose products are accumulated. -/
def safeSite (k : ℕ) : Bool :=
  let yDn := (k * SC64) / 384
  let yUp := (k * SC64 + 383) / 384
  let g48 := (evalG144 k) >>> 96
  let gDn := (g48 - 1) <<< 16
  let gUp := (g48 + 2) <<< 16
  let bk := computeBk yDn yUp
  let pSum := (evalBand0 yDn yUp gDn gUp bk).1 +
    (evalBandPos 1 yDn yUp gDn gUp bk).1 + (evalBandPos 2 yDn yUp gDn gUp bk).1 +
    (evalBandPos 3 yDn yUp gDn gUp bk).1 + (evalBandPos 4 yDn yUp gDn gUp bk).1 +
    (evalBandPos 5 yDn yUp gDn gUp bk).1
  let d := max (max (natAbsDiff yUp OUTER_ALL_LO_DN) (natAbsDiff yDn OUTER_ALL_LO_DN))
    (max (natAbsDiff yUp OUTER_ALL_HI_UP) (natAbsDiff yDn OUTER_ALL_HI_UP))
  let lower6 := mul64Dn LEAST_KEEP_SC_DN (mul64Dn PHI0_DN (decayShiftDn d 34500 bk))
  safeExp bk 0 yDn &&
    (List.range 6).all (safeBand yDn yUp bk) &&
    cutBoxes.all (safeCut yDn yUp bk) &&
    safeExp bk 34500 (max (yDn - CEIL6_64) (FLOOR6_64 - yUp)) &&
    decide (0 < pSum + lower6) &&
    (decide (0 < pSum) || outerParts.all fun op => decide (0 < phaseMass yDn yUp bk pSum op))

structure Valid (lo hi : ℕ) (values : List ℕ) : Prop where
  order : lo ≤ hi
  size : values.length = 286
  safe : ∀ k, lo ≤ k → k < hi → safeSite k = true
  total : ∀ (p : Fin 16) (a b : Fin 13),
    values.getD (pairIdx p a b) 0 =
      ∑ k ∈ Finset.Ico lo hi,
        (evalSiteRow k).getD (rowIdx p a) 0 * (evalSiteRow k).getD (rowIdx p b) 0

theorem checked (lo n : ℕ) (values : List ℕ)
    (h : (accumChunk lo n, (List.range' lo n).all safeSite) = (values, true)) :
    Valid lo (lo + n) values := by
  obtain ⟨hv, hs⟩ := Prod.mk.inj h
  subst values
  have hz : zeroAcc286.length = 286 := List.length_replicate
  refine ⟨by omega, (accumChunkAux_spec evalSiteRow evalSiteRow_length lo n zeroAcc286 hz).1,
    ?_, accumChunk_spec lo n⟩
  intro k hk hk'
  exact List.all_eq_true.mp hs _ (List.mem_range'.mpr ⟨k - lo, by omega, by omega⟩)

theorem Valid.join {lo mid hi : ℕ} {u v : List ℕ} (left : Valid lo mid u)
    (right : Valid mid hi v) : Valid lo hi (List.zipWith Nat.add u v) := by
  have hsize : (List.zipWith Nat.add u v).length = 286 := by
    simp only [List.length_zipWith, left.size, right.size, min_self]
  refine ⟨left.order.trans right.order, hsize, ?_, ?_⟩
  · intro k hk hk'
    rcases lt_or_ge k mid with h | h
    · exact left.safe k hk h
    · exact right.safe k h hk'
  · intro p a b
    have hk := pairIdx_lt_286 p a b
    rw [← Finset.sum_Ico_consecutive _ left.order right.order, ← left.total, ← right.total]
    simp only [List.getD_eq_getElem?_getD, List.getElem?_zipWith]
    rw [List.getElem?_eq_getElem (show pairIdx p a b < u.length by rw [left.size]; exact hk),
      List.getElem?_eq_getElem (show pairIdx p a b < v.length by rw [right.size]; exact hk)]
    rfl

theorem Valid.sum_eq {lo hi : ℕ} {u v : List ℕ} (h : Valid lo hi u) (he : u = v) :
    Valid lo hi v := he ▸ h

open Lean Elab Command in
/-- Materialize totals and emit a kernel proof for each block. The generator
does not furnish any evidence for a value it computes. -/
def buildShard (lo count stride : ℕ) : CommandElabM Unit := do
  if stride == 0 || count == 0 then throwError "empty site shard"
  let mut totals := zeroAcc286
  let mut proof : Option (TSyntax `term) := none
  for i in [:(count + stride - 1) / stride] do
    let offset := stride * i
    let k := lo + offset
    let n := min stride (count - offset)
    let name := mkIdent (.mkSimple s!"block{offset}")
    let cert := mkIdent (.mkSimple s!"cert{offset}")
    let v := accumChunk k n
    let words : Array (TSyntax `term) := v.toArray.map quote
    elabCommand (← `(def $name : List ℕ := [$[$words],*]))
    elabCommand (← `(theorem $cert : Valid $(quote k) $(quote (k+n)) $name :=
      checked $(quote k) $(quote n) $name (by decide +kernel)))
    totals := List.zipWith Nat.add totals v
    proof ← match proof with
      | none => pure (some (← `($cert)))
      | some h => pure (some (← `(Valid.join $h $cert)))
  let some h := proof | throwError "no site blocks"
  let words : Array (TSyntax `term) := totals.toArray.map quote
  let name := mkIdent `totals
  elabCommand (← `(def $name : List ℕ := [$[$words],*]))
  elabCommand (← `(theorem $(mkIdent `valid) : Valid $(quote lo) $(quote (lo+count)) $name :=
    Valid.sum_eq $h (by decide +kernel)))

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Chunks

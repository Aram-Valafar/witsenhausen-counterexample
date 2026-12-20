import Discharge.ValueFirstMatrix.SiteEval
import Discharge.ValueSecondMatrix.Outer
import Discharge.ValueSecondMatrix.Data
import Discharge.ValueSecondGrid

/-! Site bounds in 48 fractional bits. The first thirteen coordinates correspond
to the six interior bands and seven cut crossings. The remaining coordinates
are four possible phases of band six and twenty-four possible phases of band seven.
Only the final group needs diagonal entries alone. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.SiteEval

open Witsenhausen.Anchor.Discharge
open ValueFirstMatrix.NatKernel ValueSecondMatrix.Data ValueSecondGrid
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Data (OuterPart OuterBlock)
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.SiteEval hiding
  evalBand0 evalBandPos evalCut outerBlocksLoop evalOuterPart farOrNear computeBk evalSiteRow
  accumChunkAux accumChunk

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
      match wRem 0, wOutZ0 with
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


def outerBlocksLoop (offset yDn yUp gDn gUp tmDn tmUp other6 e0 e1 e2 e3 e4 e5 e6 e7 e8 : ℕ) : List OuterBlock → ℕ → ℕ
  | [], acc => acc
  | blk :: blks, acc =>
    let mm := ((blk.mLo + blk.mHi) >>> 1) - offset
    let mr := mrefOfMid mm + offset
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
      outerBlocksLoop offset yDn yUp gDn gUp tmDn tmUp other6 e0 e1 e2 e3 e4 e5 e6 e7 e8 blks (acc + mul64Up blk.wUp (mul64Up d d))

def phaseMass (yDn yUp bk pSum shift most keep : ℕ) (farLo : Bool) (op : OuterPart) : ℕ :=
  if farLo then pSum
  else
    let dP := max (max (natAbsDiff yUp op.loP) (natAbsDiff yDn op.loP))
                  (max (natAbsDiff yUp op.hiP) (natAbsDiff yDn op.hiP))
    pSum + mul64Dn most (mul64Dn keep (mul64Dn PHI0_DN (decayShiftDn dP shift bk)))

def evalOuterPart (shift offset most root keep yDn yUp gDn gUp bk pSum : ℕ) (farLo farHi : Bool)
    (farNum other tmDn tmUp e0 e1 e2 e3 e4 e5 e6 e7 e8 : ℕ) (op : OuterPart) : ℕ :=
  let denP := phaseMass yDn yUp bk pSum shift most keep farLo op
  if farLo || farHi then
    let vOut := mul64Up (mul64Up root farNum) (sqrt64Up (div64Up SC64 denP))
    (vOut + 65535) >>> 16
  else
    let v := outerBlocksLoop offset yDn yUp gDn gUp tmDn tmUp other e0 e1 e2 e3 e4 e5 e6 e7 e8 op.blocks 0
    let vTotal := mul64Up most v
    (sqrt64Up (div64Up vTotal denP) + 65535) >>> 16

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
  let d6 := max (yDn - Outer6.OUTER_ALL_HI_UP) (Outer6.OUTER_ALL_LO_DN - yUp)
  let b6 := ((500 * mul64Dn d6 d6) >>> 64) + 34500
  let d7 := max (yDn - Outer7.OUTER_ALL_HI_UP) (Outer7.OUTER_ALL_LO_DN - yUp)
  let b7 := ((500 * mul64Dn d7 d7) >>> 64) + 51500
  let m := min (min (min b0 b1) (min b2 b3)) (min (min b4 b5) (min b6 b7))
  m - 200

def offset7 : ℕ := (936 * SC64) / 100

def lower (yDn yUp bk lo hi mass shift : ℕ) : ℕ :=
  let dp := max (max (natAbsDiff yUp lo) (natAbsDiff yDn lo))
                (max (natAbsDiff yUp hi) (natAbsDiff yDn hi))
  mul64Dn mass (mul64Dn PHI0_DN (decayShiftDn dp shift bk))

def evalOuter (yDn yUp gDn gUp bk pSum shift offset most root keep floor ceil : ℕ)
    (parts : List OuterPart) : List ℕ :=
  let farLo := yUp ≤ floor - NINE64
  let farHi := ceil + NINE64 ≤ yDn
  let farNum :=
    if farLo then 30000 * mul64Up PHI0_UP (decayHalfShiftUp (floor - yUp) shift bk)
    else if farHi then 30000 * mul64Up PHI0_UP (decayHalfShiftUp (yDn - ceil) shift bk)
    else 0
  let other := if farLo || farHi then 0
    else 15000 * mul64Up PHI0_UP (decayHalfShiftUp (yDn + floor) shift bk)
  let tmDn := (yDn + gDn) >>> 1
  let tmUp := (yUp + gUp + 1) >>> 1
  let anchor := fun mr : ℕ => if farLo || farHi then 0 else
    mul64Up PHI0_UP (decayHalfShiftUp (max (yDn - (mr + offset)) ((mr + offset) - yUp)) shift bk)
  parts.map (evalOuterPart shift offset most root keep yDn yUp gDn gUp bk pSum farLo farHi
    farNum other tmDn tmUp (anchor MREF0) (anchor MREF1) (anchor MREF2) (anchor MREF3)
    (anchor MREF4) (anchor MREF5) (anchor MREF6) (anchor MREF7) (anchor MREF8))

def assembleRow (yDn yUp gDn gUp bk : ℕ) (b0 b1 b2 b3 b4 b5 : ℕ × ℕ) : List ℕ :=
  let pSum := b0.1 + b1.1 + b2.1 + b3.1 + b4.1 + b5.1
  let lower6 := lower yDn yUp bk Outer6.OUTER_ALL_LO_DN Outer6.OUTER_ALL_HI_UP
    Outer6.LEAST_KEEP_SC_DN 34500
  let lower7 := lower yDn yUp bk Outer7.OUTER_ALL_LO_DN Outer7.OUTER_ALL_HI_UP
    Outer7.LEAST_KEEP_SC_DN 51500
  let den := pSum + lower6 + lower7
  let invS := sqrt64Up (div64Up SC64 den)
  let r0 := farOrNear yDn yUp bk invS 0 b0.2
  let r1 := farOrNear yDn yUp bk invS 1 b1.2
  let r2 := farOrNear yDn yUp bk invS 2 b2.2
  let r3 := farOrNear yDn yUp bk invS 3 b3.2
  let r4 := farOrNear yDn yUp bk invS 4 b4.2
  let r5 := farOrNear yDn yUp bk invS 5 b5.2
  let rCuts := cutBoxes.map (evalCut yDn yUp gDn gUp bk invS)
  let r6 := evalOuter yDn yUp gDn gUp bk (pSum + lower7) 34500 0
    Outer6.MOST_T_SC_UP Outer6.MOST_T_SQRT_UP Outer6.KEEP_DN
    (44 * SC64) (46 * SC64) Outer6.outerParts
  let r7 := evalOuter yDn yUp gDn gUp bk (pSum + lower6) 51500 offset7
    Outer7.MOST_T_SC_UP Outer7.MOST_T_SQRT_UP Outer7.KEEP_DN
    (53 * SC64) (55 * SC64) Outer7.outerParts
  [r0, r1, r2, r3, r4, r5] ++ rCuts ++ r6 ++ r7

def evalSiteRow (k : ℕ) : List ℕ :=
  let yDn := (k * SC64) / 608
  let yUp := (k * SC64 + 607) / 608
  let g48 := (evalG192 k) >>> 144
  let gDn := if k ≤ 38912 then (g48 - 1) <<< 16 else 0
  let gUp := if k ≤ 38912 then (g48 + 2) <<< 16 else 60 * SC64
  let bk := computeBk yDn yUp
  assembleRow yDn yUp gDn gUp bk (evalBand0 yDn yUp gDn gUp bk)
    (evalBandPos 1 yDn yUp gDn gUp bk) (evalBandPos 2 yDn yUp gDn gUp bk)
    (evalBandPos 3 yDn yUp gDn gUp bk) (evalBandPos 4 yDn yUp gDn gUp bk)
    (evalBandPos 5 yDn yUp gDn gUp bk)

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

def safeOuter (yDn yUp bk pSum shift most keep floor ceil : ℕ)
    (parts : List OuterPart) : Bool :=
  let farLo := yUp ≤ floor - NINE64
  safeExp bk shift (max (yDn - ceil) (floor - yUp)) &&
    (decide (0 < pSum) || parts.all fun op =>
      decide (0 < phaseMass yDn yUp bk pSum shift most keep farLo op))

/-- These checks accompany each certified row sum. The tests include both
normalization factors, even where an exterior phase uses a different floor. -/
def safeSite (k : ℕ) : Bool :=
  let yDn := (k * SC64) / 608
  let yUp := (k * SC64 + 607) / 608
  let g48 := (evalG192 k) >>> 144
  let gDn := if k ≤ 38912 then (g48 - 1) <<< 16 else 0
  let gUp := if k ≤ 38912 then (g48 + 2) <<< 16 else 60 * SC64
  let bk := computeBk yDn yUp
  let pSum := (evalBand0 yDn yUp gDn gUp bk).1 +
    (evalBandPos 1 yDn yUp gDn gUp bk).1 + (evalBandPos 2 yDn yUp gDn gUp bk).1 +
    (evalBandPos 3 yDn yUp gDn gUp bk).1 + (evalBandPos 4 yDn yUp gDn gUp bk).1 +
    (evalBandPos 5 yDn yUp gDn gUp bk).1
  let lower6 := lower yDn yUp bk Outer6.OUTER_ALL_LO_DN Outer6.OUTER_ALL_HI_UP
    Outer6.LEAST_KEEP_SC_DN 34500
  let lower7 := lower yDn yUp bk Outer7.OUTER_ALL_LO_DN Outer7.OUTER_ALL_HI_UP
    Outer7.LEAST_KEEP_SC_DN 51500
  safeExp bk 0 yDn &&
    (List.range 6).all (safeBand yDn yUp bk) &&
    cutBoxes.all (safeCut yDn yUp bk) &&
    decide (0 < pSum + lower6 + lower7) &&
    safeOuter yDn yUp bk (pSum + lower7) 34500 Outer6.MOST_T_SC_UP Outer6.KEEP_DN
      (44 * SC64) (46 * SC64) Outer6.outerParts &&
    safeOuter yDn yUp bk (pSum + lower6) 51500 Outer7.MOST_T_SC_UP Outer7.KEEP_DN
      (53 * SC64) (55 * SC64) Outer7.outerParts

def zeroAcc : List ℕ := List.replicate 585 0

def accumChunkAux (row : ℕ → List ℕ) : ℕ → ℕ → List ℕ → List ℕ
  | _, 0, acc => acc
  | k, n + 1, acc => accumChunkAux row (k + 1) n (addRowOuter 17 (row k) acc)

def accumChunk (k0 n : ℕ) : List ℕ := accumChunkAux evalSiteRow k0 n zeroAcc

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.SiteEval

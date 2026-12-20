import Discharge.ValueSecondGrid

/-! Integer sums of the first 75 Gaussian Taylor coefficients. The 416-bit
lanes hold products of two 192-bit fixed-point values, two powers of a
signal difference and the sum over the reflected observation grid. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondSheetR

open Frozen ValueSecondGrid

def E28N : ℕ := 10^28
def D_T : ℕ := 608 * E28N
def D_T_SQ2 : ℕ := 2 * D_T * D_T
def D16 : ℕ := 16 * D_T

def decay192 (a b : ℕ) : ℕ := ScalarIntegrals.Fixed.decay a b / 2^320

structure Center where
    c0Int : ℕ
    c0T : ℕ
    c0sc : ℕ

def packedBand (i : Fin 8) : Center :=
    let c := (coefficients i 0).toNat
    ⟨c, c * 608, c * sc192 / E28N⟩

def CUT15 : ℕ := 15 * D_T
def B208 : ℕ := 2^208
def B416R : ℕ := B208 * B208
def MASK416 : ℕ := B416R - 1

def pow192 (u : ℕ) : ℕ → ℕ
    | 0 => sc192
    | m + 1 => (pow192 u m * u) >>> 192

def packPowsLoop (u : ℕ) : ℕ → ℕ → ℕ → ℕ → ℕ
    | 0, _, _, acc => acc
    | n + 1, pw, sh, acc => packPowsLoop u n ((pw * u) >>> 192) (sh + 416) (acc + (pw <<< sh))

def packPows416 (u : ℕ) : ℕ := packPowsLoop u 75 sc192 0 0

structure SheetRBand where
    a0 : ℕ
    a1 : ℕ
    c0 : ℕ
    c1 : ℕ
    b0p : ℕ
    b0n : ℕ
    b1p : ℕ
    b1n : ℕ
    deriving DecidableEq

structure SheetRState where
    b0 : SheetRBand
    b1 : SheetRBand
    b2 : SheetRBand
    b3 : SheetRBand
    b4 : SheetRBand
    b5 : SheetRBand
    b6 : SheetRBand
    b7 : SheetRBand
    deriving DecidableEq

def sheetRZero : SheetRBand := ⟨0, 0, 0, 0, 0, 0, 0, 0⟩

def sheetRAddBand (x y : SheetRBand) : SheetRBand :=
    ⟨x.a0 + y.a0, x.a1 + y.a1, x.c0 + y.c0, x.c1 + y.c1,
     x.b0p + y.b0p, x.b0n + y.b0n, x.b1p + y.b1p, x.b1n + y.b1n⟩

def sheetRAdd (x y : SheetRState) : SheetRState :=
    ⟨sheetRAddBand x.b0 y.b0, sheetRAddBand x.b1 y.b1, sheetRAddBand x.b2 y.b2,
     sheetRAddBand x.b3 y.b3, sheetRAddBand x.b4 y.b4, sheetRAddBand x.b5 y.b5,
     sheetRAddBand x.b6 y.b6, sheetRAddBand x.b7 y.b7⟩

def sheetRDeltaBand (c0T c0sc y_T g_nat : ℕ) (sgn : Bool) : SheetRBand :=
    let (tNeg, at_T) :=
        if sgn then (true, y_T + c0T)
        else if y_T ≥ c0T then (false, y_T - c0T)
        else (true, c0T - y_T)
    if at_T > CUT15 then sheetRZero
    else
        let e := decay192 (at_T * at_T) D_T_SQ2
        let u := (at_T * sc192) / D16
        let (dNeg, dMag) :=
            if sgn then (false, c0sc + g_nat)
            else if c0sc ≥ g_nat then (false, c0sc - g_nat)
            else (true, g_nat - c0sc)
        let wC := e
        let wB := (e * dMag) >>> 192
        let wA := (wB * dMag) >>> 192
        let U := packPows416 u
        let uA := wA * U
        let uC := wC * U
        let uB := wB * U
        if !tNeg then
            if !dNeg then ⟨uA, 0, uC, 0, uB, 0, 0, 0⟩
            else ⟨uA, 0, uC, 0, 0, uB, 0, 0⟩
        else
            if !dNeg then ⟨0, uA, 0, uC, 0, 0, uB, 0⟩
            else ⟨0, uA, 0, uC, 0, 0, 0, uB⟩

def sheetRSiteGen (c0T0 c0sc0 c0T1 c0sc1 c0T2 c0sc2 c0T3 c0sc3 c0T4 c0sc4 c0T5 c0sc5 c0T6 c0sc6 c0T7 c0sc7 y_T g_nat : ℕ) : SheetRState :=
    ⟨sheetRAddBand (sheetRDeltaBand c0T0 c0sc0 y_T g_nat false)
                   (sheetRDeltaBand c0T0 c0sc0 y_T g_nat true),
     sheetRAddBand (sheetRDeltaBand c0T1 c0sc1 y_T g_nat false)
                   (sheetRDeltaBand c0T1 c0sc1 y_T g_nat true),
     sheetRAddBand (sheetRDeltaBand c0T2 c0sc2 y_T g_nat false)
                   (sheetRDeltaBand c0T2 c0sc2 y_T g_nat true),
     sheetRAddBand (sheetRDeltaBand c0T3 c0sc3 y_T g_nat false)
                   (sheetRDeltaBand c0T3 c0sc3 y_T g_nat true),
     sheetRAddBand (sheetRDeltaBand c0T4 c0sc4 y_T g_nat false)
                   (sheetRDeltaBand c0T4 c0sc4 y_T g_nat true),
     sheetRAddBand (sheetRDeltaBand c0T5 c0sc5 y_T g_nat false)
                   (sheetRDeltaBand c0T5 c0sc5 y_T g_nat true),
     sheetRAddBand (sheetRDeltaBand c0T6 c0sc6 y_T g_nat false)
                   (sheetRDeltaBand c0T6 c0sc6 y_T g_nat true),
     sheetRAddBand (sheetRDeltaBand c0T7 c0sc7 y_T g_nat false)
                   (sheetRDeltaBand c0T7 c0sc7 y_T g_nat true)⟩

def sheetRSite (k : ℕ) : SheetRState :=
    sheetRSiteGen (packedBand 0).c0T (packedBand 0).c0sc (packedBand 1).c0T (packedBand 1).c0sc
        (packedBand 2).c0T (packedBand 2).c0sc (packedBand 3).c0T (packedBand 3).c0sc
        (packedBand 4).c0T (packedBand 4).c0sc (packedBand 5).c0T (packedBand 5).c0sc
        (packedBand 6).c0T (packedBand 6).c0sc (packedBand 7).c0T (packedBand 7).c0sc (k * 10^28) (evalG192 k)

def sheetRZeroState : SheetRState :=
    ⟨sheetRZero, sheetRZero, sheetRZero, sheetRZero,
        sheetRZero, sheetRZero, sheetRZero, sheetRZero⟩

def sheetRStepBand (c0T c0sc y_T g_nat : ℕ) (sgn : Bool) (st : SheetRBand) : SheetRBand :=
    let (tNeg, at_T) :=
        if sgn then (true, y_T + c0T)
        else if y_T ≥ c0T then (false, y_T - c0T)
        else (true, c0T - y_T)
    if at_T > CUT15 then st
    else
        let e := decay192 (at_T * at_T) D_T_SQ2
        let u := (at_T * sc192) / D16
        let (dNeg, dMag) :=
            if sgn then (false, c0sc + g_nat)
            else if c0sc ≥ g_nat then (false, c0sc - g_nat)
            else (true, g_nat - c0sc)
        let wC := e
        let wB := (e * dMag) >>> 192
        let wA := (wB * dMag) >>> 192
        let U := packPows416 u
        let uA := wA * U
        let uC := wC * U
        let uB := wB * U
        if !tNeg then
            if !dNeg then ⟨st.a0 + uA, st.a1, st.c0 + uC, st.c1, st.b0p + uB, st.b0n, st.b1p, st.b1n⟩
            else ⟨st.a0 + uA, st.a1, st.c0 + uC, st.c1, st.b0p, st.b0n + uB, st.b1p, st.b1n⟩
        else
            if !dNeg then ⟨st.a0, st.a1 + uA, st.c0, st.c1 + uC, st.b0p, st.b0n, st.b1p + uB, st.b1n⟩
            else ⟨st.a0, st.a1 + uA, st.c0, st.c1 + uC, st.b0p, st.b0n, st.b1p, st.b1n + uB⟩

def sheetRStepSiteGen (c0T0 c0sc0 c0T1 c0sc1 c0T2 c0sc2 c0T3 c0sc3 c0T4 c0sc4 c0T5 c0sc5 c0T6 c0sc6 c0T7 c0sc7 y_T g_nat : ℕ) (st : SheetRState) : SheetRState :=
    ⟨sheetRStepBand c0T0 c0sc0 y_T g_nat true (sheetRStepBand c0T0 c0sc0 y_T g_nat false st.b0),
     sheetRStepBand c0T1 c0sc1 y_T g_nat true (sheetRStepBand c0T1 c0sc1 y_T g_nat false st.b1),
     sheetRStepBand c0T2 c0sc2 y_T g_nat true (sheetRStepBand c0T2 c0sc2 y_T g_nat false st.b2),
     sheetRStepBand c0T3 c0sc3 y_T g_nat true (sheetRStepBand c0T3 c0sc3 y_T g_nat false st.b3),
     sheetRStepBand c0T4 c0sc4 y_T g_nat true (sheetRStepBand c0T4 c0sc4 y_T g_nat false st.b4),
     sheetRStepBand c0T5 c0sc5 y_T g_nat true (sheetRStepBand c0T5 c0sc5 y_T g_nat false st.b5),
     sheetRStepBand c0T6 c0sc6 y_T g_nat true (sheetRStepBand c0T6 c0sc6 y_T g_nat false st.b6),
     sheetRStepBand c0T7 c0sc7 y_T g_nat true (sheetRStepBand c0T7 c0sc7 y_T g_nat false st.b7)⟩

def sheetRStepSite (k : ℕ) (st : SheetRState) : SheetRState :=
    sheetRStepSiteGen (packedBand 0).c0T (packedBand 0).c0sc (packedBand 1).c0T (packedBand 1).c0sc
        (packedBand 2).c0T (packedBand 2).c0sc (packedBand 3).c0T (packedBand 3).c0sc
        (packedBand 4).c0T (packedBand 4).c0sc (packedBand 5).c0T (packedBand 5).c0sc
        (packedBand 6).c0T (packedBand 6).c0sc (packedBand 7).c0T (packedBand 7).c0sc (k * 10^28) (evalG192 k) st

def iterNat {α : Type} (step : ℕ → α → α) : ℕ → ℕ → α → α
    | 0, _, st => st
    | n + 1, k, st => iterNat step n (k + 1) (step k st)

def sheetRRun (n k : ℕ) (st : SheetRState) : SheetRState :=
    iterNat sheetRStepSite n k st

def sheetR_k0 : SheetRState :=
    ⟨sheetRDeltaBand (packedBand 0).c0T (packedBand 0).c0sc 0 0 false,
     sheetRDeltaBand (packedBand 1).c0T (packedBand 1).c0sc 0 0 false,
     sheetRDeltaBand (packedBand 2).c0T (packedBand 2).c0sc 0 0 false,
     sheetRDeltaBand (packedBand 3).c0T (packedBand 3).c0sc 0 0 false,
     sheetRDeltaBand (packedBand 4).c0T (packedBand 4).c0sc 0 0 false,
     sheetRDeltaBand (packedBand 5).c0T (packedBand 5).c0sc 0 0 false,
     sheetRDeltaBand (packedBand 6).c0T (packedBand 6).c0sc 0 0 false,
     sheetRDeltaBand (packedBand 7).c0T (packedBand 7).c0sc 0 0 false⟩

inductive SheetR : ℕ → SheetRState → Prop
    | start : SheetR 0 sheetR_k0
    | step {p n : ℕ} {s b t : SheetRState} :
        SheetR p s →
        sheetRRun n (p + 1) sheetRZeroState = b →
        sheetRAdd s b = t →
        SheetR (p + n) t


open Lean Elab Command in
private def quoteSRBand (b : SheetRBand) : CommandElabM (TSyntax `term) :=
    `(⟨$(quote b.a0), $(quote b.a1), $(quote b.c0), $(quote b.c1),
       $(quote b.b0p), $(quote b.b0n), $(quote b.b1p), $(quote b.b1n)⟩)

open Lean Elab Command in
private def quoteSRState (s : SheetRState) : CommandElabM (TSyntax `term) := do
    `(⟨$(← quoteSRBand s.b0), $(← quoteSRBand s.b1), $(← quoteSRBand s.b2),
       $(← quoteSRBand s.b3), $(← quoteSRBand s.b4), $(← quoteSRBand s.b5), $(← quoteSRBand s.b6),
       $(← quoteSRBand s.b7)⟩)

def chunkLen (q : ℕ) : ℕ := min 512 (43776 - 512*q)

def chunk (q : ℕ) := sheetRRun (chunkLen q) (512*q + 1) sheetRZeroState

open Lean Elab Command in
set_option maxHeartbeats 500000000 in
set_option maxRecDepth 32000 in
run_cmd do
    let mut rows := #[]
    let mut accum := sheetR_k0
    for q in [:86] do
        let b := chunk q
        accum := sheetRAdd accum b
        rows := rows.push (← quoteSRState b)
    elabCommand (← `(def $(mkIdent `blocks) : List SheetRState := [$[$rows],*]))
    elabCommand (← `(def $(mkIdent `sheetRFinal) : SheetRState := $(← quoteSRState accum)))

def receipt (q : ℕ) := blocks.getD q sheetRZeroState

end Witsenhausen.Anchor.Discharge.ValueSecondSheetR

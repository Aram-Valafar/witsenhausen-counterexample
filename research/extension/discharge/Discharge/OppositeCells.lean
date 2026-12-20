import AnchorOpposite
import Discharge.Shell

/-! Discharges `Cloud.OppositeCells`, covering BOTH:
- `ShapeCells.convexity.kernel.opposite`
- `LocationCells.kernel.common.opposite`

Pure 1D cover in `b ∈ [2.5625, 5]` (24 leaves, 5,904 total quadrature cells) at 30-bit
fixed-point scale `N1 = 2^30`. On each subinterval `[b0, b1]` we pick rational `(T, t0, useOdds,
nstepPow)` and instantiate the exact `b`-coupled witnesses:
- `H(b) = b + 0.362`, `L(b) = b - min(0.362, 2*b1 - 5.125)`,
- `c(b) = b^4 - 1.5*b^2 - 0.5*b^2*(b + 0.362)^2 - 0.5*t0^2`,
- `d(b) = b^2 - 0.362*b + 0.5 - 0.5*0.362^2 - t0`,
so `moment b y U - (c(b) - d(b)*y^2) = (y^2 - b^2)*(U - (b + 0.362)^2)/2 + (y^2 - t0)^2/2 ≥ 0`.
`SignCell` reduces via derivative monotonicity of `(-x) phi(T - x)` and `z phi(T - z)` to a
single exponential inequality (either `oddsLimit` or `8000`), and the envelope integral on `[0, ∞)`
is bounded below on `[0, 3]` (step `2^(-nstepPow)`), `[3, 6]` (step `1/8`), and `(6, ∞)` via the
antiderivative `-(y + 1) exp(-y^2 / 2)`. -/

namespace Witsenhausen.Anchor.Discharge.OppositeCells

open MeasureTheory ProbabilityTheory Filter Real Set Cloud

noncomputable section

/-! ### Section 1: Pure `ℕ`/`ℤ` 30-bit fixed-point arithmetic and 1D cover checker -/

private def N1 : ℕ := 1073741824
private def CUT32 : ℕ := 34359738368
private def W362_DN : ℕ := 388694540
private def W362_UP : ℕ := 388694541
private def C5125 : ℕ := 5502926848
private def C157_DN : ℕ := 1685774663
private def C157_UP : ℕ := 1685774664
private def C1932_SQ_DN : ℕ := 4007874502
private def TAIL_CONST_UP : ℕ := 120

private def cdiv (a b : ℕ) : ℕ :=
    Nat.div (Nat.add a (Nat.sub b 1)) b

private def nmulDn (a b : ℕ) : ℕ :=
    Nat.shiftRight (Nat.mul a b) 30

private def nmulUp (a b : ℕ) : ℕ :=
    cdiv (Nat.mul a b) N1

private def ndivDn (a b : ℕ) : ℕ :=
    Nat.div (Nat.shiftLeft a 30) b

private def ndivUp (a b : ℕ) : ℕ :=
    cdiv (Nat.shiftLeft a 30) b

private def nexpNegDn (x : ℕ) : ℕ :=
    if Nat.ble CUT32 x then 0
    else
        let r := cdiv x 64
        let r2_dn := nmulDn r r
        let r2_up := nmulUp r r
        let t2 := Nat.div r2_dn 2
        let r3_up := nmulUp r2_up r
        let t3 := cdiv r3_up 6
        let r4_dn := nmulDn r2_dn r2_dn
        let t4 := Nat.div r4_dn 24
        let r5_up := nmulUp r3_up r2_up
        let t5 := cdiv r5_up 120
        let r6_dn := nmulDn r4_dn r2_dn
        let t6 := Nat.div r6_dn 720
        let r7_up := nmulUp r5_up r2_up
        let t7 := cdiv r7_up 5040
        let r8_dn := nmulDn r4_dn r4_dn
        let t8 := Nat.div r8_dn 40320
        let r9_up := nmulUp r7_up r2_up
        let t9 := cdiv r9_up 362880
        let pos := Nat.add (Nat.add (Nat.add (Nat.add N1 t2) t4) t6) t8
        let neg := Nat.add (Nat.add (Nat.add (Nat.add r t3) t5) t7) t9
        let s0 := Nat.sub pos neg
        let s1 := nmulDn s0 s0
        let s2 := nmulDn s1 s1
        let s3 := nmulDn s2 s2
        let s4 := nmulDn s3 s3
        let s5 := nmulDn s4 s4
        nmulDn s5 s5

private def nexpNegUp (x : ℕ) : ℕ :=
    if Nat.ble CUT32 x then 1
    else
        let r := Nat.shiftRight x 6
        let r2_dn := nmulDn r r
        let r2_up := nmulUp r r
        let t2 := cdiv r2_up 2
        let r3_dn := nmulDn r2_dn r
        let t3 := Nat.div r3_dn 6
        let r4_up := nmulUp r2_up r2_up
        let t4 := cdiv r4_up 24
        let r5_dn := nmulDn r3_dn r2_dn
        let t5 := Nat.div r5_dn 120
        let r6_up := nmulUp r4_up r2_up
        let t6 := cdiv r6_up 720
        let r7_dn := nmulDn r5_dn r2_dn
        let t7 := Nat.div r7_dn 5040
        let r8_up := nmulUp r4_up r4_up
        let t8 := cdiv r8_up 40320
        let pos := Nat.add (Nat.add (Nat.add (Nat.add N1 t2) t4) t6) t8
        let neg := Nat.add (Nat.add (Nat.add r t3) t5) t7
        let s0 := Nat.sub pos neg
        let s1 := nmulUp s0 s0
        let s2 := nmulUp s1 s1
        let s3 := nmulUp s2 s2
        let s4 := nmulUp s3 s3
        let s5 := nmulUp s4 s4
        nmulUp s5 s5

private def sechDn (u_up : ℕ) : ℕ :=
    let e := nexpNegDn u_up
    let e2 := nexpNegUp (Nat.mul 2 u_up)
    ndivDn (Nat.mul 2 e) (Nat.add N1 e2)

private def sechUp (u_dn : ℕ) : ℕ :=
    let e := nexpNegUp u_dn
    let e2 := nexpNegDn (Nat.mul 2 u_dn)
    ndivUp (Nat.mul 2 e) (Nat.add N1 e2)

private def cellVal (Tf L0 L1 H0 H1 c_dn d_up y0 hf : ℕ) : ℤ :=
    let y1 := Nat.add y0 hf
    let dy1_up := nmulUp d_up (nmulUp y1 y1)
    if Nat.ble dy1_up c_dn then
        let p_dn := Nat.sub c_dn dy1_up
        let u_max :=
            if Nat.ble y1 Tf then nmulUp H1 (Nat.sub Tf y0)
            else if Nat.ble Tf y0 then nmulUp L1 (Nat.sub y1 Tf)
            else max (nmulUp H1 (Nat.sub Tf y0)) (nmulUp L1 (Nat.sub y1 Tf))
        let e_dn := nexpNegDn (cdiv (nmulUp y1 y1) 2)
        let s_dn := sechDn u_max
        let v := nmulDn (nmulDn e_dn s_dn) p_dn
        ((nmulDn v hf : ℕ) : ℤ)
    else
        let p_abs_up := Nat.sub dy1_up c_dn
        let u_min :=
            if Nat.ble y1 Tf then nmulDn H0 (Nat.sub Tf y1)
            else if Nat.ble Tf y0 then nmulDn L0 (Nat.sub y0 Tf)
            else 0
        let e_up := nexpNegUp (Nat.div (nmulDn y0 y0) 2)
        let s_up := sechUp u_min
        let v := nmulUp (nmulUp e_up s_up) p_abs_up
        Int.negOfNat (nmulUp v hf)

private def sumN (f : ℕ → ℤ) : ℕ → ℕ → ℤ → ℤ
    | _, 0, acc => acc
    | i, n + 1, acc => sumN f (i + 1) n (acc + f i)

private def ltInt (a b : ℤ) : Bool := decide (a < b)

private def checkIntBody (Tf L0 L1 H0 H1 c_dn d_up nstepPow : ℕ) : Bool :=
    let n1 := Nat.shiftLeft 3 nstepPow
    let h1 := Nat.shiftRight N1 nstepPow
    let h2 := Nat.shiftRight N1 3
    let s1 := sumN (fun j => cellVal Tf L0 L1 H0 H1 c_dn d_up (Nat.mul j h1) h1) 0 n1 0
    let s2 := sumN (fun j => cellVal Tf L0 L1 H0 H1 c_dn d_up (Nat.add (Nat.mul 3 N1) (Nat.mul j h2)) h2) 0 24 0
    let tail_up := nmulUp d_up TAIL_CONST_UP
    ltInt ((tail_up : ℕ) : ℤ) (s1 + s2)

private def checkSign (b0f b1f Tf w_lo_up vh_lo : ℕ) (useOdds : Bool) : Bool :=
    if useOdds then
        if !Nat.ble W362_UP (Nat.mul 2 Tf) then false
        else
            let term1_dn := nmulDn (Nat.add (Nat.mul 2 b1f) W362_DN) (Nat.sub (Nat.mul 2 Tf) W362_UP)
            let term2_up := nmulUp (Nat.sub (Nat.mul 2 b1f) C157_DN) (Nat.sub (Nat.mul 2 b1f) C157_DN)
            let pen_up :=
                if Nat.blt b0f (Nat.add Tf C157_UP) then
                    Nat.mul 2 (nmulUp w_lo_up (Nat.sub (Nat.add Tf C157_UP) b0f))
                else 0
            let pos2E := Nat.add term1_dn C1932_SQ_DN
            let neg2E := Nat.add term2_up pen_up
            if Nat.ble neg2E pos2E then
                let E_dn := Nat.div (Nat.sub pos2E neg2E) 2
                Nat.ble (nmulUp b1f (nexpNegUp E_dn)) vh_lo
            else
                let negE_up := cdiv (Nat.sub neg2E pos2E) 2
                Nat.ble b1f (nmulDn vh_lo (nexpNegDn negE_up))
    else
        if !Nat.ble (Nat.add W362_UP w_lo_up) (Nat.mul 2 Tf) then false
        else if !Nat.ble (Nat.mul 2 w_lo_up) (Nat.add (Nat.mul 2 b0f) W362_DN) then false
        else
            let E_dn := Nat.div (nmulDn (Nat.sub (Nat.add (Nat.mul 2 b0f) W362_DN) (Nat.mul 2 w_lo_up))
                (Nat.sub (Nat.mul 2 Tf) (Nat.add W362_UP w_lo_up))) 2
            Nat.ble (nmulUp (Nat.mul 8000 b1f) (nexpNegUp E_dn)) vh_lo

private def checkBox (b0 b1 T256 t0q : ℕ) (useOdds : Bool) (nstepPow : ℕ) : Bool :=
    if !Nat.ble 656 b0 || !Nat.ble b0 b1 || !Nat.ble b1 1280 || Nat.ble t0q 0 || !Nat.ble nstepPow 8 then false
    else
        let b0f := Nat.mul b0 4194304
        let b1f := Nat.mul b1 4194304
        let Tf := Nat.mul T256 4194304
        let t0f := Nat.mul t0q 268435456
        let w_lo_up := min W362_UP (Nat.sub (Nat.mul 2 b1f) C5125)
        if Nat.ble b0f w_lo_up then false
        else
            let L0 := Nat.sub b0f w_lo_up
            let L1 := Nat.sub b1f w_lo_up
            let H0 := Nat.add b0f W362_DN
            let H1 := Nat.add b1f W362_UP
            if !Nat.ble N1 L0 || Nat.ble L0 Tf || !Nat.ble N1 (nmulDn L0 (Nat.sub L0 Tf)) || !Nat.ble Tf (Nat.mul 2 N1) then false
            else
                let diff_sq_up := nmulUp (Nat.add W362_UP w_lo_up) (Nat.sub (Nat.add (Nat.mul 2 b1f) W362_UP) w_lo_up)
                let b0_2_dn := nmulDn b0f b0f
                if !Nat.ble (Nat.add t0f (cdiv diff_sq_up 2)) b0_2_dn then false
                else if Nat.ble (Nat.add b0f W362_DN) w_lo_up then false
                else
                    let vh_lo := Nat.sub (Nat.add b0f W362_DN) w_lo_up
                    if !checkSign b0f b1f Tf w_lo_up vh_lo useOdds then false
                    else
                        let b0_2_up := nmulUp b0f b0f
                        let b0_4_dn := nmulDn b0_2_dn b0_2_dn
                        let b0H_up := Nat.add b0f W362_UP
                        let b0H2_up := nmulUp b0H_up b0H_up
                        let t0_2_up := nmulUp t0f t0f
                        let c_neg := Nat.add (Nat.add (cdiv (Nat.mul 3 b0_2_up) 2) (cdiv (nmulUp b0_2_up b0H2_up) 2)) (cdiv t0_2_up 2)
                        if Nat.ble b0_4_dn c_neg then false
                        else
                            let c_dn := Nat.sub b0_4_dn c_neg
                            let b1_2_up := nmulUp b1f b1f
                            let d_pos := Nat.add b1_2_up (Nat.div N1 2)
                            let d_neg := Nat.add (Nat.add (nmulDn W362_DN b1f) (Nat.div (nmulDn W362_DN W362_DN) 2)) t0f
                            let d0_pos := Nat.add b0_2_dn (Nat.div N1 2)
                            let d0_neg := Nat.add (Nat.add (nmulUp W362_UP b0f) (cdiv (nmulUp W362_UP W362_UP) 2)) t0f
                            if Nat.ble d_pos d_neg || Nat.ble d0_pos d0_neg then false
                            else
                                let d_up := Nat.sub d_pos d_neg
                                checkIntBody Tf L0 L1 H0 H1 c_dn d_up nstepPow

private inductive CoverTree
    | leaf (T256 t0q : ℕ) (useOdds : Bool) (nstepPow : ℕ)
    | split (bm : ℕ) (lo hi : CoverTree)

private def checkTree (b0 b1 : ℕ) : CoverTree → Bool
    | .leaf T256 t0q useOdds nstepPow => checkBox b0 b1 T256 t0q useOdds nstepPow
    | .split bm lo hi =>
        Nat.blt b0 bm && Nat.blt bm b1 && checkTree b0 bm lo && checkTree bm b1 hi

private def oppositeTree : CoverTree :=
    (.split 968 (.split 812 (.split 734 (.split 695 (.split 675 (.split 665 (.split 660 (.split 658
    (.split 657 (.leaf 250 3 true 8) (.leaf 251 4 true 7)) (.leaf 253 3 true 8)) (.split 662
    (.leaf 255 3 true 7) (.leaf 259 4 true 7))) (.split 670 (.split 667 (.leaf 261 3 true 6)
    (.leaf 265 4 true 6)) (.leaf 270 3 true 7))) (.split 685 (.split 680 (.leaf 276 4 true 6)
    (.leaf 282 3 true 6)) (.split 690 (.leaf 288 4 true 5) (.leaf 293 3 true 5)))) (.split 714
    (.split 704 (.leaf 304 4 true 6) (.leaf 314 4 true 5)) (.split 724 (.leaf 324 3 true 5)
    (.leaf 334 5 true 4)))) (.split 773 (.split 753 (.leaf 354 5 true 5) (.leaf 374 4 true 5))
    (.split 792 (.leaf 393 5 true 4) (.leaf 413 4 true 4)))) (.split 890 (.split 851
    (.leaf 454 9 true 7) (.leaf 461 4 false 4)) (.leaf 446 3 false 4))) (.leaf 423 9 false 5))

private theorem opposite_cert : checkTree 656 1280 oppositeTree = true := by decide +kernel

private theorem tail_exp_cert : Nat.ble (Nat.mul 7 (nexpNegUp (Nat.mul 18 N1))) TAIL_CONST_UP = true := by
    decide +kernel

/-! ### Section 2: Fixed-point arithmetic soundness -/

private def sval (z : ℤ) : ℝ := (z : ℝ) / (2 : ℝ) ^ 30

private theorem sval_zero : sval 0 = 0 := by unfold sval; norm_num
private theorem sval_natZero : sval ((0 : ℕ) : ℤ) = 0 := by unfold sval; norm_num
private theorem sval_N1 : sval (N1 : ℤ) = 1 := by unfold sval N1; norm_num
private theorem sval_nat_nonneg (n : ℕ) : 0 ≤ sval (n : ℤ) := by unfold sval; positivity
private theorem sval_nat_pos {n : ℕ} (hn : 0 < n) : 0 < sval (n : ℤ) := by
    unfold sval; exact div_pos (by exact_mod_cast hn) (by positivity)
private theorem sval_le {a b : ℤ} (h : a ≤ b) : sval a ≤ sval b := by
    unfold sval; exact div_le_div_of_nonneg_right (by exact_mod_cast h) (by positivity)
private theorem sval_lt {a b : ℤ} (h : a < b) : sval a < sval b := by
    unfold sval; exact div_lt_div_of_pos_right (by exact_mod_cast h) (by positivity)
private theorem sval_add (a b : ℤ) : sval (a + b) = sval a + sval b := by
    unfold sval; push_cast; ring
private theorem sval_neg (a : ℤ) : sval (-a) = -sval a := by
    unfold sval; push_cast; ring
private theorem sval_natAdd (a b : ℕ) : sval (Nat.add a b : ℤ) = sval (a : ℤ) + sval (b : ℤ) := by
    unfold sval; change ((a + b : ℕ) : ℝ) / _ = _; push_cast; ring
private theorem sval_natSub {a b : ℕ} (h : b ≤ a) :
        sval (Nat.sub a b : ℤ) = sval (a : ℤ) - sval (b : ℤ) := by
    unfold sval; change ((a - b : ℕ) : ℝ) / _ = _
    rw [Int.cast_natCast, Int.cast_natCast, Nat.cast_sub h]; ring
private theorem sval_natMul (k a : ℕ) : sval (Nat.mul k a : ℤ) = (k : ℝ) * sval (a : ℤ) := by
    unfold sval; change ((k * a : ℕ) : ℝ) / _ = _; push_cast; ring
private theorem sval_natDiv_le (a d : ℕ) (hd : 0 < d) :
        sval (Nat.div a d : ℤ) ≤ sval (a : ℤ) / (d : ℝ) := by
    unfold sval; change ((a / d : ℕ) : ℝ) / _ ≤ (a : ℝ) / _ / (d : ℝ)
    have hd' : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
    have hmul : ((a / d : ℕ) : ℝ) * (d : ℝ) ≤ (a : ℝ) := by
        exact_mod_cast Nat.div_mul_le_self a d
    rw [div_div, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith only [hmul, show (0 : ℝ) < (2 : ℝ) ^ 30 by positivity]
private theorem le_sval_cdiv (a d : ℕ) (hd : 0 < d) :
        sval (a : ℤ) / (d : ℝ) ≤ sval (cdiv a d : ℤ) := by
    unfold cdiv sval; change (a : ℝ) / _ / (d : ℝ) ≤ (((a + (d - 1)) / d : ℕ) : ℝ) / _
    have hd' : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
    have hmul : (a : ℝ) ≤ (((a + (d - 1)) / d : ℕ) : ℝ) * (d : ℝ) := by
        have h : a ≤ (a + (d - 1)) / d * d := by
            have h1 := Nat.div_add_mod (a + (d - 1)) d
            have h2 := Nat.mod_lt (a + (d - 1)) hd
            rw [mul_comm] at h1
            omega
        exact_mod_cast h
    rw [div_div, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith only [hmul, show (0 : ℝ) < (2 : ℝ) ^ 30 by positivity]

private theorem nmulDn_le (a b : ℕ) : sval (nmulDn a b : ℤ) ≤ sval (a : ℤ) * sval (b : ℤ) := by
    unfold nmulDn sval
    have hsh : Nat.shiftRight (Nat.mul a b) 30 = (a * b) / 2 ^ 30 := by
        change (a * b) >>> 30 = _; rw [Nat.shiftRight_eq_div_pow]
    rw [hsh, Int.cast_natCast, Int.cast_natCast, Int.cast_natCast]
    have h1 : ((a * b / 2 ^ 30 : ℕ) : ℝ) ≤ ((a : ℝ) * (b : ℝ)) / (2 : ℝ) ^ 30 := by
        rw [le_div_iff₀ (by positivity)]
        exact_mod_cast Nat.div_mul_le_self (a * b) (2 ^ 30)
    have h2 := div_le_div_of_nonneg_right h1 (by positivity : (0 : ℝ) ≤ (2 : ℝ) ^ 30)
    calc ((a * b / 2 ^ 30 : ℕ) : ℝ) / (2 : ℝ) ^ 30
            ≤ ((a : ℝ) * (b : ℝ)) / (2 : ℝ) ^ 30 / (2 : ℝ) ^ 30 := h2
        _ = (a : ℝ) / (2 : ℝ) ^ 30 * ((b : ℝ) / (2 : ℝ) ^ 30) := by ring

private theorem le_nmulUp (a b : ℕ) : sval (a : ℤ) * sval (b : ℤ) ≤ sval (nmulUp a b : ℤ) := by
    unfold nmulUp
    have h := le_sval_cdiv (Nat.mul a b) N1 (by unfold N1; omega)
    refine (le_of_eq ?_).trans h
    change (a : ℝ) / 2 ^ 30 * ((b : ℝ) / 2 ^ 30) = ((a * b : ℕ) : ℝ) / 2 ^ 30 / (1073741824 : ℕ)
    push_cast; ring

private theorem ndivDn_le (a : ℕ) {b : ℕ} (hb : 0 < b) :
        sval (ndivDn a b : ℤ) ≤ sval (a : ℤ) / sval (b : ℤ) := by
    unfold ndivDn
    have h := sval_natDiv_le (Nat.shiftLeft a 30) b hb
    refine h.trans (le_of_eq ?_)
    have hsh : Nat.shiftLeft a 30 = a * 2 ^ 30 := by
        change a <<< 30 = _; rw [Nat.shiftLeft_eq]
    rw [hsh]; unfold sval; push_cast; field_simp; norm_num

private theorem le_ndivUp (a : ℕ) {b : ℕ} (hb : 0 < b) :
        sval (a : ℤ) / sval (b : ℤ) ≤ sval (ndivUp a b : ℤ) := by
    unfold ndivUp
    have h := le_sval_cdiv (Nat.shiftLeft a 30) b hb
    refine (le_of_eq ?_).trans h
    have hsh : Nat.shiftLeft a 30 = a * 2 ^ 30 := by
        change a <<< 30 = _; rw [Nat.shiftLeft_eq]
    rw [hsh]; unfold sval; push_cast; field_simp; norm_num

private theorem nonneg_of_deriv_Icc {f g : ℝ → ℝ} {u : ℝ} (hu : 0 ≤ u)
        (hd : ∀ t ∈ Icc 0 u, HasDerivAt f (g t) t)
        (hg : ∀ t ∈ Icc 0 u, 0 ≤ g t) (h0 : 0 ≤ f 0) : 0 ≤ f u := by
    have hmono : MonotoneOn f (Icc 0 u) := monotoneOn_of_deriv_nonneg (convex_Icc 0 u)
        (fun x hx => (hd x hx).continuousAt.continuousWithinAt)
        (fun x hx => (hd x (interior_subset hx)).differentiableAt.differentiableWithinAt)
        (fun x hx => by rw [(hd x (interior_subset hx)).deriv]; exact hg x (interior_subset hx))
    exact h0.trans (hmono (left_mem_Icc.mpr hu) (right_mem_Icc.mpr hu) hu)

private theorem exp_neg_taylor_bounds {r : ℝ} (hr : 0 ≤ r) :
        (1 - r + r ^ 2 / 2 - r ^ 3 / 6 + r ^ 4 / 24 - r ^ 5 / 120 + r ^ 6 / 720
            - r ^ 7 / 5040 + r ^ 8 / 40320 - r ^ 9 / 362880 ≤ exp (-r)) ∧
        (exp (-r) ≤ 1 - r + r ^ 2 / 2 - r ^ 3 / 6 + r ^ 4 / 24 - r ^ 5 / 120 + r ^ 6 / 720
            - r ^ 7 / 5040 + r ^ 8 / 40320) := by
    have hd_exp : ∀ t : ℝ, HasDerivAt (fun x => exp (-x)) (-exp (-t)) t := fun t => by
        simpa [Pi.neg_apply] using (hasDerivAt_id' t).neg.exp
    have h2 : ∀ x, 0 ≤ x → 0 ≤ exp (-x) - (1 - x) := fun x _ => by
        have := add_one_le_exp (-x); linarith only [this]
    have h3 : ∀ x, 0 ≤ x → 0 ≤ 1 - x + x ^ 2 / 2 - exp (-x) := fun x hx => by
        refine nonneg_of_deriv_Icc hx (f := fun t => 1 - t + t ^ 2 / 2 - exp (-t))
            (g := fun t => exp (-t) - (1 - t)) (fun t _ => ?_) (fun t ht => h2 t ht.1) (by norm_num)
        have d1 := ((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id' t)).add (((hasDerivAt_id' t).pow 2).div_const 2)
        exact (d1.sub (hd_exp t)).congr_deriv (by ring)
    have h4 : ∀ x, 0 ≤ x → 0 ≤ exp (-x) - (1 - x + x ^ 2 / 2 - x ^ 3 / 6) := fun x hx => by
        refine nonneg_of_deriv_Icc hx (f := fun t => exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6))
            (g := fun t => 1 - t + t ^ 2 / 2 - exp (-t)) (fun t _ => ?_) (fun t ht => h3 t ht.1) (by norm_num)
        have d2 := (((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id' t)).add
            (((hasDerivAt_id' t).pow 2).div_const 2)).sub (((hasDerivAt_id' t).pow 3).div_const 6)
        exact ((hd_exp t).sub d2).congr_deriv (by ring)
    have h5 : ∀ x, 0 ≤ x → 0 ≤ 1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - exp (-x) := fun x hx => by
        refine nonneg_of_deriv_Icc hx (f := fun t => 1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - exp (-t))
            (g := fun t => exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6)) (fun t _ => ?_) (fun t ht => h4 t ht.1) (by norm_num)
        have d1 := ((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id' t)).add
            (((hasDerivAt_id' t).pow 2).div_const 2)).sub (((hasDerivAt_id' t).pow 3).div_const 6)).add
            (((hasDerivAt_id' t).pow 4).div_const 24)
        exact (d1.sub (hd_exp t)).congr_deriv (by ring)
    have h6 : ∀ x, 0 ≤ x → 0 ≤ exp (-x) - (1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - x ^ 5 / 120) := fun x hx => by
        refine nonneg_of_deriv_Icc hx (f := fun t => exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120))
            (g := fun t => 1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - exp (-t)) (fun t _ => ?_) (fun t ht => h5 t ht.1) (by norm_num)
        have d2 := (((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id' t)).add
            (((hasDerivAt_id' t).pow 2).div_const 2)).sub (((hasDerivAt_id' t).pow 3).div_const 6)).add
            (((hasDerivAt_id' t).pow 4).div_const 24)).sub (((hasDerivAt_id' t).pow 5).div_const 120)
        exact ((hd_exp t).sub d2).congr_deriv (by ring)
    have h7 : ∀ x, 0 ≤ x → 0 ≤ 1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - x ^ 5 / 120 + x ^ 6 / 720 - exp (-x) := fun x hx => by
        refine nonneg_of_deriv_Icc hx (f := fun t => 1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 - exp (-t))
            (g := fun t => exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120)) (fun t _ => ?_) (fun t ht => h6 t ht.1) (by norm_num)
        have d1 := ((((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id' t)).add
            (((hasDerivAt_id' t).pow 2).div_const 2)).sub (((hasDerivAt_id' t).pow 3).div_const 6)).add
            (((hasDerivAt_id' t).pow 4).div_const 24)).sub (((hasDerivAt_id' t).pow 5).div_const 120)).add
            (((hasDerivAt_id' t).pow 6).div_const 720)
        exact (d1.sub (hd_exp t)).congr_deriv (by ring)
    have h8 : ∀ x, 0 ≤ x → 0 ≤ exp (-x) - (1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - x ^ 5 / 120 + x ^ 6 / 720 - x ^ 7 / 5040) := fun x hx => by
        refine nonneg_of_deriv_Icc hx (f := fun t => exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 - t ^ 7 / 5040))
            (g := fun t => 1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 - exp (-t)) (fun t _ => ?_) (fun t ht => h7 t ht.1) (by norm_num)
        have d2 := (((((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id' t)).add
            (((hasDerivAt_id' t).pow 2).div_const 2)).sub (((hasDerivAt_id' t).pow 3).div_const 6)).add
            (((hasDerivAt_id' t).pow 4).div_const 24)).sub (((hasDerivAt_id' t).pow 5).div_const 120)).add
            (((hasDerivAt_id' t).pow 6).div_const 720)).sub (((hasDerivAt_id' t).pow 7).div_const 5040)
        exact ((hd_exp t).sub d2).congr_deriv (by ring)
    have h9 : ∀ x, 0 ≤ x → 0 ≤ 1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - x ^ 5 / 120 + x ^ 6 / 720 - x ^ 7 / 5040 + x ^ 8 / 40320 - exp (-x) := fun x hx => by
        refine nonneg_of_deriv_Icc hx (f := fun t => 1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 - t ^ 7 / 5040 + t ^ 8 / 40320 - exp (-t))
            (g := fun t => exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 - t ^ 7 / 5040)) (fun t _ => ?_) (fun t ht => h8 t ht.1) (by norm_num)
        have d1 := ((((((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id' t)).add
            (((hasDerivAt_id' t).pow 2).div_const 2)).sub (((hasDerivAt_id' t).pow 3).div_const 6)).add
            (((hasDerivAt_id' t).pow 4).div_const 24)).sub (((hasDerivAt_id' t).pow 5).div_const 120)).add
            (((hasDerivAt_id' t).pow 6).div_const 720)).sub (((hasDerivAt_id' t).pow 7).div_const 5040)).add
            (((hasDerivAt_id' t).pow 8).div_const 40320)
        exact (d1.sub (hd_exp t)).congr_deriv (by ring)
    have h10 : 0 ≤ exp (-r) - (1 - r + r ^ 2 / 2 - r ^ 3 / 6 + r ^ 4 / 24 - r ^ 5 / 120 + r ^ 6 / 720 - r ^ 7 / 5040 + r ^ 8 / 40320 - r ^ 9 / 362880) := by
        refine nonneg_of_deriv_Icc hr (f := fun t => exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 - t ^ 7 / 5040 + t ^ 8 / 40320 - t ^ 9 / 362880))
            (g := fun t => 1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 - t ^ 7 / 5040 + t ^ 8 / 40320 - exp (-t))
            (fun t _ => ?_) (fun t ht => h9 t ht.1) (by norm_num)
        have d2 := (((((((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id' t)).add
            (((hasDerivAt_id' t).pow 2).div_const 2)).sub (((hasDerivAt_id' t).pow 3).div_const 6)).add
            (((hasDerivAt_id' t).pow 4).div_const 24)).sub (((hasDerivAt_id' t).pow 5).div_const 120)).add
            (((hasDerivAt_id' t).pow 6).div_const 720)).sub (((hasDerivAt_id' t).pow 7).div_const 5040)).add
            (((hasDerivAt_id' t).pow 8).div_const 40320)).sub (((hasDerivAt_id' t).pow 9).div_const 362880)
        exact ((hd_exp t).sub d2).congr_deriv (by ring)
    exact ⟨by linarith only [h10], by linarith only [h9 r hr]⟩

private theorem le_exp_neg_taylor9 {r : ℝ} (hr : 0 ≤ r) :
        1 - r + r ^ 2 / 2 - r ^ 3 / 6 + r ^ 4 / 24 - r ^ 5 / 120 + r ^ 6 / 720
            - r ^ 7 / 5040 + r ^ 8 / 40320 - r ^ 9 / 362880 ≤ exp (-r) :=
    (exp_neg_taylor_bounds hr).1

private theorem exp_neg_le_taylor8 {r : ℝ} (hr : 0 ≤ r) :
        exp (-r) ≤ 1 - r + r ^ 2 / 2 - r ^ 3 / 6 + r ^ 4 / 24 - r ^ 5 / 120 + r ^ 6 / 720
            - r ^ 7 / 5040 + r ^ 8 / 40320 :=
    (exp_neg_taylor_bounds hr).2

private theorem nexpNegDn_le (x : ℕ) : sval (nexpNegDn x : ℤ) ≤ exp (-sval (x : ℤ)) := by
    unfold nexpNegDn
    split_ifs with hcut
    · rw [sval_natZero]; exact (exp_pos _).le
    · dsimp only
      set r := cdiv x 64
      have hr_ge : sval (x : ℤ) / 64 ≤ sval (r : ℤ) := by
          have := le_sval_cdiv x 64 (by norm_num); rwa [Nat.cast_ofNat] at this
      have hr_nn : 0 ≤ sval (r : ℤ) := sval_nat_nonneg r
      have hr2_dn : sval (nmulDn r r : ℤ) ≤ sval (r : ℤ) ^ 2 := by
          rw [sq]; exact nmulDn_le r r
      have hr2_up : sval (r : ℤ) ^ 2 ≤ sval (nmulUp r r : ℤ) := by
          rw [sq]; exact le_nmulUp r r
      have hr3_up : sval (r : ℤ) ^ 3 ≤ sval (nmulUp (nmulUp r r) r : ℤ) := by
          calc sval (r : ℤ) ^ 3 = sval (r : ℤ) ^ 2 * sval (r : ℤ) := by ring
              _ ≤ sval (nmulUp r r : ℤ) * sval (r : ℤ) := mul_le_mul_of_nonneg_right hr2_up hr_nn
              _ ≤ sval (nmulUp (nmulUp r r) r : ℤ) := le_nmulUp _ _
      have hr4_dn : sval (nmulDn (nmulDn r r) (nmulDn r r) : ℤ) ≤ sval (r : ℤ) ^ 4 := by
          calc sval (nmulDn (nmulDn r r) (nmulDn r r) : ℤ)
                  ≤ sval (nmulDn r r : ℤ) * sval (nmulDn r r : ℤ) := nmulDn_le _ _
              _ ≤ sval (r : ℤ) ^ 2 * sval (r : ℤ) ^ 2 := mul_le_mul hr2_dn hr2_dn (sval_nat_nonneg _) (sq_nonneg _)
              _ = sval (r : ℤ) ^ 4 := by ring
      have hr5_up : sval (r : ℤ) ^ 5 ≤ sval (nmulUp (nmulUp (nmulUp r r) r) (nmulUp r r) : ℤ) := by
          calc sval (r : ℤ) ^ 5 = sval (r : ℤ) ^ 3 * sval (r : ℤ) ^ 2 := by ring
              _ ≤ sval (nmulUp (nmulUp r r) r : ℤ) * sval (nmulUp r r : ℤ) :=
                  mul_le_mul hr3_up hr2_up (sq_nonneg _) (sval_nat_nonneg _)
              _ ≤ _ := le_nmulUp _ _
      have hr6_dn : sval (nmulDn (nmulDn (nmulDn r r) (nmulDn r r)) (nmulDn r r) : ℤ) ≤ sval (r : ℤ) ^ 6 := by
          calc sval (nmulDn (nmulDn (nmulDn r r) (nmulDn r r)) (nmulDn r r) : ℤ)
                  ≤ sval (nmulDn (nmulDn r r) (nmulDn r r) : ℤ) * sval (nmulDn r r : ℤ) := nmulDn_le _ _
              _ ≤ sval (r : ℤ) ^ 4 * sval (r : ℤ) ^ 2 := mul_le_mul hr4_dn hr2_dn (sval_nat_nonneg _) (by positivity)
              _ = sval (r : ℤ) ^ 6 := by ring
      have hr7_up : sval (r : ℤ) ^ 7 ≤ sval (nmulUp (nmulUp (nmulUp (nmulUp r r) r) (nmulUp r r)) (nmulUp r r) : ℤ) := by
          calc sval (r : ℤ) ^ 7 = sval (r : ℤ) ^ 5 * sval (r : ℤ) ^ 2 := by ring
              _ ≤ _ * sval (nmulUp r r : ℤ) := mul_le_mul hr5_up hr2_up (sq_nonneg _) (sval_nat_nonneg _)
              _ ≤ _ := le_nmulUp _ _
      have hr8_dn : sval (nmulDn (nmulDn (nmulDn r r) (nmulDn r r)) (nmulDn (nmulDn r r) (nmulDn r r)) : ℤ) ≤ sval (r : ℤ) ^ 8 := by
          calc _ ≤ sval (nmulDn (nmulDn r r) (nmulDn r r) : ℤ) * sval (nmulDn (nmulDn r r) (nmulDn r r) : ℤ) := nmulDn_le _ _
              _ ≤ sval (r : ℤ) ^ 4 * sval (r : ℤ) ^ 4 := mul_le_mul hr4_dn hr4_dn (sval_nat_nonneg _) (by positivity)
              _ = sval (r : ℤ) ^ 8 := by ring
      have hr9_up : sval (r : ℤ) ^ 9 ≤ sval (nmulUp (nmulUp (nmulUp (nmulUp (nmulUp r r) r) (nmulUp r r)) (nmulUp r r)) (nmulUp r r) : ℤ) := by
          calc sval (r : ℤ) ^ 9 = sval (r : ℤ) ^ 7 * sval (r : ℤ) ^ 2 := by ring
              _ ≤ _ * sval (nmulUp r r : ℤ) := mul_le_mul hr7_up hr2_up (sq_nonneg _) (sval_nat_nonneg _)
              _ ≤ _ := le_nmulUp _ _
      have ht2 := (sval_natDiv_le (nmulDn r r) 2 (by norm_num)).trans (div_le_div_of_nonneg_right hr2_dn (by norm_num))
      have ht3 := (div_le_div_of_nonneg_right hr3_up (by norm_num)).trans (le_sval_cdiv _ 6 (by norm_num))
      have ht4 := (sval_natDiv_le _ 24 (by norm_num)).trans (div_le_div_of_nonneg_right hr4_dn (by norm_num))
      have ht5 := (div_le_div_of_nonneg_right hr5_up (by norm_num)).trans (le_sval_cdiv _ 120 (by norm_num))
      have ht6 := (sval_natDiv_le _ 720 (by norm_num)).trans (div_le_div_of_nonneg_right hr6_dn (by norm_num))
      have ht7 := (div_le_div_of_nonneg_right hr7_up (by norm_num)).trans (le_sval_cdiv _ 5040 (by norm_num))
      have ht8 := (sval_natDiv_le _ 40320 (by norm_num)).trans (div_le_div_of_nonneg_right hr8_dn (by norm_num))
      have ht9 := (div_le_div_of_nonneg_right hr9_up (by norm_num)).trans (le_sval_cdiv _ 362880 (by norm_num))
      norm_num at ht2 ht3 ht4 ht5 ht6 ht7 ht8 ht9
      have hs0 : sval (Nat.sub
              (Nat.add (Nat.add (Nat.add (Nat.add N1 (Nat.div (nmulDn r r) 2))
                  (Nat.div (nmulDn (nmulDn r r) (nmulDn r r)) 24))
                  (Nat.div (nmulDn (nmulDn (nmulDn r r) (nmulDn r r)) (nmulDn r r)) 720))
                  (Nat.div (nmulDn (nmulDn (nmulDn r r) (nmulDn r r)) (nmulDn (nmulDn r r) (nmulDn r r))) 40320))
              (Nat.add (Nat.add (Nat.add (Nat.add r (cdiv (nmulUp (nmulUp r r) r) 6))
                  (cdiv (nmulUp (nmulUp (nmulUp r r) r) (nmulUp r r)) 120))
                  (cdiv (nmulUp (nmulUp (nmulUp (nmulUp r r) r) (nmulUp r r)) (nmulUp r r)) 5040))
                  (cdiv (nmulUp (nmulUp (nmulUp (nmulUp (nmulUp r r) r) (nmulUp r r)) (nmulUp r r)) (nmulUp r r)) 362880)) : ℤ) ≤
              exp (-sval (r : ℤ)) := by
          set pos := Nat.add (Nat.add (Nat.add (Nat.add N1 (Nat.div (nmulDn r r) 2))
              (Nat.div (nmulDn (nmulDn r r) (nmulDn r r)) 24))
              (Nat.div (nmulDn (nmulDn (nmulDn r r) (nmulDn r r)) (nmulDn r r)) 720))
              (Nat.div (nmulDn (nmulDn (nmulDn r r) (nmulDn r r)) (nmulDn (nmulDn r r) (nmulDn r r))) 40320)
          set neg := Nat.add (Nat.add (Nat.add (Nat.add r (cdiv (nmulUp (nmulUp r r) r) 6))
              (cdiv (nmulUp (nmulUp (nmulUp r r) r) (nmulUp r r)) 120))
              (cdiv (nmulUp (nmulUp (nmulUp (nmulUp r r) r) (nmulUp r r)) (nmulUp r r)) 5040))
              (cdiv (nmulUp (nmulUp (nmulUp (nmulUp (nmulUp r r) r) (nmulUp r r)) (nmulUp r r)) (nmulUp r r)) 362880)
          by_cases hpn : neg ≤ pos
          · rw [sval_natSub hpn]
            have hpos : sval (pos : ℤ) = 1 + sval (Nat.div (nmulDn r r) 2 : ℤ) +
                sval (Nat.div (nmulDn (nmulDn r r) (nmulDn r r)) 24 : ℤ) +
                sval (Nat.div (nmulDn (nmulDn (nmulDn r r) (nmulDn r r)) (nmulDn r r)) 720 : ℤ) +
                sval (Nat.div (nmulDn (nmulDn (nmulDn r r) (nmulDn r r)) (nmulDn (nmulDn r r) (nmulDn r r))) 40320 : ℤ) := by
                simp only [pos, sval_natAdd, sval_N1]
            have hneg : sval (neg : ℤ) = sval (r : ℤ) + sval (cdiv (nmulUp (nmulUp r r) r) 6 : ℤ) +
                sval (cdiv (nmulUp (nmulUp (nmulUp r r) r) (nmulUp r r)) 120 : ℤ) +
                sval (cdiv (nmulUp (nmulUp (nmulUp (nmulUp r r) r) (nmulUp r r)) (nmulUp r r)) 5040 : ℤ) +
                sval (cdiv (nmulUp (nmulUp (nmulUp (nmulUp (nmulUp r r) r) (nmulUp r r)) (nmulUp r r)) (nmulUp r r)) 362880 : ℤ) := by
                simp only [neg, sval_natAdd]
            have ht := le_exp_neg_taylor9 hr_nn
            linarith only [hpos, hneg, ht, ht2, ht3, ht4, ht5, ht6, ht7, ht8, ht9]
          · have : Nat.sub pos neg = 0 := Nat.sub_eq_zero_of_le (by omega)
            rw [this, sval_natZero]; exact (exp_pos _).le
      have hsq : ∀ {a : ℕ} {v : ℝ}, sval (a : ℤ) ≤ v → sval (nmulDn a a : ℤ) ≤ v * v := fun h =>
          (nmulDn_le _ _).trans (mul_le_mul h h (sval_nat_nonneg _) ((sval_nat_nonneg _).trans h))
      have hs1 := hsq hs0
      have hs2 := hsq hs1
      have hs3 := hsq hs2
      have hs4 := hsq hs3
      have hs5 := hsq hs4
      have hs6 := hsq hs5
      refine hs6.trans ?_
      have heq : exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)))))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))))))) =
              exp (-(64 * sval (r : ℤ))) := by
          simp only [← exp_add]; congr 1; ring
      rw [heq]
      exact exp_le_exp.mpr (by linarith only [hr_ge])

private theorem le_nexpNegUp (x : ℕ) : exp (-sval (x : ℤ)) ≤ sval (nexpNegUp x : ℤ) := by
    unfold nexpNegUp
    split_ifs with hcut
    · have hx : (32 : ℝ) ≤ sval (x : ℤ) := by
          have h1 : CUT32 ≤ x := Nat.ble_eq.mp hcut
          have h2 : sval (CUT32 : ℤ) = 32 := by unfold sval CUT32; norm_num
          rw [← h2]; exact sval_le (Int.ofNat_le.mpr h1)
      have h32 : exp (-32 : ℝ) ≤ sval (1 : ℤ) := by
          have h2 : (2 : ℝ) ≤ exp 1 := by linarith [add_one_le_exp (1 : ℝ)]
          have hp : (2 : ℝ) ^ 32 ≤ exp 32 := by
              calc (2 : ℝ) ^ 32 ≤ (exp 1) ^ 32 := pow_le_pow_left₀ (by norm_num) h2 32
                  _ = exp 32 := by rw [← exp_nat_mul]; norm_num
          rw [exp_neg, inv_le_iff_one_le_mul₀ (exp_pos _)]
          unfold sval; norm_num at hp ⊢; linarith only [hp]
      exact (exp_le_exp.mpr (by linarith only [hx])).trans h32
    · dsimp only
      set r := Nat.shiftRight x 6
      have hr_le : sval (r : ℤ) ≤ sval (x : ℤ) / 64 := by
          have hsh : Nat.shiftRight x 6 = Nat.div x 64 := by
              change x >>> 6 = _; rw [Nat.shiftRight_eq_div_pow]; rfl
          have h := sval_natDiv_le x 64 (by norm_num)
          dsimp only [r]; rw [hsh]; rwa [Nat.cast_ofNat] at h
      have hr_nn : 0 ≤ sval (r : ℤ) := sval_nat_nonneg r
      have hr2_dn : sval (nmulDn r r : ℤ) ≤ sval (r : ℤ) ^ 2 := by rw [sq]; exact nmulDn_le r r
      have hr2_up : sval (r : ℤ) ^ 2 ≤ sval (nmulUp r r : ℤ) := by rw [sq]; exact le_nmulUp r r
      have hr3_dn : sval (nmulDn (nmulDn r r) r : ℤ) ≤ sval (r : ℤ) ^ 3 := by
          calc sval (nmulDn (nmulDn r r) r : ℤ) ≤ sval (nmulDn r r : ℤ) * sval (r : ℤ) := nmulDn_le _ _
              _ ≤ sval (r : ℤ) ^ 2 * sval (r : ℤ) := mul_le_mul_of_nonneg_right hr2_dn hr_nn
              _ = sval (r : ℤ) ^ 3 := by ring
      have hr4_up : sval (r : ℤ) ^ 4 ≤ sval (nmulUp (nmulUp r r) (nmulUp r r) : ℤ) := by
          calc sval (r : ℤ) ^ 4 = sval (r : ℤ) ^ 2 * sval (r : ℤ) ^ 2 := by ring
              _ ≤ sval (nmulUp r r : ℤ) * sval (nmulUp r r : ℤ) := mul_le_mul hr2_up hr2_up (sq_nonneg _) (sval_nat_nonneg _)
              _ ≤ _ := le_nmulUp _ _
      have hr5_dn : sval (nmulDn (nmulDn (nmulDn r r) r) (nmulDn r r) : ℤ) ≤ sval (r : ℤ) ^ 5 := by
          calc _ ≤ sval (nmulDn (nmulDn r r) r : ℤ) * sval (nmulDn r r : ℤ) := nmulDn_le _ _
              _ ≤ sval (r : ℤ) ^ 3 * sval (r : ℤ) ^ 2 := mul_le_mul hr3_dn hr2_dn (sval_nat_nonneg _) (by positivity)
              _ = sval (r : ℤ) ^ 5 := by ring
      have hr6_up : sval (r : ℤ) ^ 6 ≤ sval (nmulUp (nmulUp (nmulUp r r) (nmulUp r r)) (nmulUp r r) : ℤ) := by
          calc sval (r : ℤ) ^ 6 = sval (r : ℤ) ^ 4 * sval (r : ℤ) ^ 2 := by ring
              _ ≤ _ * sval (nmulUp r r : ℤ) := mul_le_mul hr4_up hr2_up (sq_nonneg _) (sval_nat_nonneg _)
              _ ≤ _ := le_nmulUp _ _
      have hr7_dn : sval (nmulDn (nmulDn (nmulDn (nmulDn r r) r) (nmulDn r r)) (nmulDn r r) : ℤ) ≤ sval (r : ℤ) ^ 7 := by
          calc _ ≤ sval (nmulDn (nmulDn (nmulDn r r) r) (nmulDn r r) : ℤ) * sval (nmulDn r r : ℤ) := nmulDn_le _ _
              _ ≤ sval (r : ℤ) ^ 5 * sval (r : ℤ) ^ 2 := mul_le_mul hr5_dn hr2_dn (sval_nat_nonneg _) (by positivity)
              _ = sval (r : ℤ) ^ 7 := by ring
      have hr8_up : sval (r : ℤ) ^ 8 ≤ sval (nmulUp (nmulUp (nmulUp r r) (nmulUp r r)) (nmulUp (nmulUp r r) (nmulUp r r)) : ℤ) := by
          calc sval (r : ℤ) ^ 8 = sval (r : ℤ) ^ 4 * sval (r : ℤ) ^ 4 := by ring
              _ ≤ _ * _ := mul_le_mul hr4_up hr4_up (by positivity) (sval_nat_nonneg _)
              _ ≤ _ := le_nmulUp _ _
      have ht2 := (div_le_div_of_nonneg_right hr2_up (by norm_num)).trans (le_sval_cdiv _ 2 (by norm_num))
      have ht3 := (sval_natDiv_le _ 6 (by norm_num)).trans (div_le_div_of_nonneg_right hr3_dn (by norm_num))
      have ht4 := (div_le_div_of_nonneg_right hr4_up (by norm_num)).trans (le_sval_cdiv _ 24 (by norm_num))
      have ht5 := (sval_natDiv_le _ 120 (by norm_num)).trans (div_le_div_of_nonneg_right hr5_dn (by norm_num))
      have ht6 := (div_le_div_of_nonneg_right hr6_up (by norm_num)).trans (le_sval_cdiv _ 720 (by norm_num))
      have ht7 := (sval_natDiv_le _ 5040 (by norm_num)).trans (div_le_div_of_nonneg_right hr7_dn (by norm_num))
      have ht8 := (div_le_div_of_nonneg_right hr8_up (by norm_num)).trans (le_sval_cdiv _ 40320 (by norm_num))
      norm_num at ht2 ht3 ht4 ht5 ht6 ht7 ht8
      have hs0 : exp (-sval (r : ℤ)) ≤ sval (Nat.sub
              (Nat.add (Nat.add (Nat.add (Nat.add N1 (cdiv (nmulUp r r) 2))
                  (cdiv (nmulUp (nmulUp r r) (nmulUp r r)) 24))
                  (cdiv (nmulUp (nmulUp (nmulUp r r) (nmulUp r r)) (nmulUp r r)) 720))
                  (cdiv (nmulUp (nmulUp (nmulUp r r) (nmulUp r r)) (nmulUp (nmulUp r r) (nmulUp r r))) 40320))
              (Nat.add (Nat.add (Nat.add r (Nat.div (nmulDn (nmulDn r r) r) 6))
                  (Nat.div (nmulDn (nmulDn (nmulDn r r) r) (nmulDn r r)) 120))
                  (Nat.div (nmulDn (nmulDn (nmulDn (nmulDn r r) r) (nmulDn r r)) (nmulDn r r)) 5040)) : ℤ) := by
          set pos := Nat.add (Nat.add (Nat.add (Nat.add N1 (cdiv (nmulUp r r) 2))
              (cdiv (nmulUp (nmulUp r r) (nmulUp r r)) 24))
              (cdiv (nmulUp (nmulUp (nmulUp r r) (nmulUp r r)) (nmulUp r r)) 720))
              (cdiv (nmulUp (nmulUp (nmulUp r r) (nmulUp r r)) (nmulUp (nmulUp r r) (nmulUp r r))) 40320)
          set neg := Nat.add (Nat.add (Nat.add r (Nat.div (nmulDn (nmulDn r r) r) 6))
              (Nat.div (nmulDn (nmulDn (nmulDn r r) r) (nmulDn r r)) 120))
              (Nat.div (nmulDn (nmulDn (nmulDn (nmulDn r r) r) (nmulDn r r)) (nmulDn r r)) 5040)
          have hpos : sval (pos : ℤ) = 1 + sval (cdiv (nmulUp r r) 2 : ℤ) +
              sval (cdiv (nmulUp (nmulUp r r) (nmulUp r r)) 24 : ℤ) +
              sval (cdiv (nmulUp (nmulUp (nmulUp r r) (nmulUp r r)) (nmulUp r r)) 720 : ℤ) +
              sval (cdiv (nmulUp (nmulUp (nmulUp r r) (nmulUp r r)) (nmulUp (nmulUp r r) (nmulUp r r))) 40320 : ℤ) := by
              simp only [pos, sval_natAdd, sval_N1]
          have hneg : sval (neg : ℤ) = sval (r : ℤ) + sval (Nat.div (nmulDn (nmulDn r r) r) 6 : ℤ) +
              sval (Nat.div (nmulDn (nmulDn (nmulDn r r) r) (nmulDn r r)) 120 : ℤ) +
              sval (Nat.div (nmulDn (nmulDn (nmulDn (nmulDn r r) r) (nmulDn r r)) (nmulDn r r)) 5040 : ℤ) := by
              simp only [neg, sval_natAdd]
          have ht := exp_neg_le_taylor8 hr_nn
          have hdiff : exp (-sval (r : ℤ)) ≤ sval (pos : ℤ) - sval (neg : ℤ) := by
              linarith only [hpos, hneg, ht, ht2, ht3, ht4, ht5, ht6, ht7, ht8]
          have hpn : neg ≤ pos := by
              have hlt : sval (neg : ℤ) ≤ sval (pos : ℤ) := by linarith only [hdiff, exp_pos (-sval (r : ℤ))]
              unfold sval at hlt
              have h2 : (0 : ℝ) < (2 : ℝ) ^ 30 := by positivity
              have hle' : ((neg : ℕ) : ℝ) ≤ ((pos : ℕ) : ℝ) := by
                  have := (div_le_div_iff_of_pos_right h2).mp hlt; exact_mod_cast this
              exact_mod_cast hle'
          rw [sval_natSub hpn]; exact hdiff
      have hsq : ∀ {a : ℕ} {v : ℝ}, 0 ≤ v → v ≤ sval (a : ℤ) → v * v ≤ sval (nmulUp a a : ℤ) := fun hv h =>
          (mul_le_mul h h hv (sval_nat_nonneg _)).trans (le_nmulUp _ _)
      have hs1 := hsq (exp_pos _).le hs0
      have hs2 := hsq (mul_nonneg (exp_pos _).le (exp_pos _).le) hs1
      have hs3 := hsq (by positivity) hs2
      have hs4 := hsq (by positivity) hs3
      have hs5 := hsq (by positivity) hs4
      have hs6 := hsq (by positivity) hs5
      refine LE.le.trans ?_ hs6
      have heq : exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)))))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))) *
              (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ)) * (exp (-sval (r : ℤ)) * exp (-sval (r : ℤ))))))) =
              exp (-(64 * sval (r : ℤ))) := by
          simp only [← exp_add]; congr 1; ring
      rw [heq]
      exact exp_le_exp.mpr (by linarith only [hr_le])

private theorem one_div_cosh_eq (u : ℝ) : 1 / cosh u = 2 * exp (-u) / (1 + exp (-(2 * u))) := by
    rw [cosh_eq]
    have h1 : exp u * exp (-u) = 1 := by rw [← exp_add, add_neg_cancel, exp_zero]
    have h2 : exp (-u) * exp (-u) = exp (-(2 * u)) := by rw [← exp_add]; congr 1; ring
    have hd1 : 0 < exp u + exp (-u) := add_pos (exp_pos _) (exp_pos _)
    have hd2 : 0 < 1 + exp (-(2 * u)) := add_pos zero_lt_one (exp_pos _)
    field_simp
    ring_nf at h1 h2 ⊢
    linarith only [h1, h2]

private theorem sechDn_le {u : ℝ} {u_up : ℕ} (hu : 0 ≤ u) (hle : u ≤ sval (u_up : ℤ)) :
        sval (sechDn u_up : ℤ) ≤ 1 / cosh u := by
    unfold sechDn
    have hden_pos : 0 < Nat.add N1 (nexpNegUp (Nat.mul 2 u_up)) := by
        change 0 < N1 + _; unfold N1; omega
    have h1 := ndivDn_le (Nat.mul 2 (nexpNegDn u_up)) hden_pos
    rw [sval_natMul, sval_natAdd, sval_N1, Nat.cast_ofNat] at h1
    have hnum : 2 * sval (nexpNegDn u_up : ℤ) ≤ 2 * exp (-sval (u_up : ℤ)) :=
        mul_le_mul_of_nonneg_left (nexpNegDn_le u_up) (by norm_num)
    have hden : 1 + exp (-(2 * sval (u_up : ℤ))) ≤ 1 + sval (nexpNegUp (Nat.mul 2 u_up) : ℤ) := by
        have := le_nexpNegUp (Nat.mul 2 u_up)
        rw [sval_natMul, Nat.cast_ofNat] at this; linarith only [this]
    have h2 : 2 * sval (nexpNegDn u_up : ℤ) / (1 + sval (nexpNegUp (Nat.mul 2 u_up) : ℤ)) ≤
            2 * exp (-sval (u_up : ℤ)) / (1 + exp (-(2 * sval (u_up : ℤ)))) :=
        div_le_div₀ (by positivity) hnum (by positivity) hden
    rw [← one_div_cosh_eq] at h2
    have h3 : 1 / cosh (sval (u_up : ℤ)) ≤ 1 / cosh u :=
        one_div_le_one_div_of_le (cosh_pos u)
            (cosh_le_cosh.mpr (by rw [abs_of_nonneg hu, abs_of_nonneg (sval_nat_nonneg u_up)]; exact hle))
    exact h1.trans (h2.trans h3)

private theorem le_sechUp {u : ℝ} {u_dn : ℕ} (hle : sval (u_dn : ℤ) ≤ u) :
        1 / cosh u ≤ sval (sechUp u_dn : ℤ) := by
    unfold sechUp
    have hden_pos : 0 < Nat.add N1 (nexpNegDn (Nat.mul 2 u_dn)) := by
        change 0 < N1 + _; unfold N1; omega
    have h1 := le_ndivUp (Nat.mul 2 (nexpNegUp u_dn)) hden_pos
    rw [sval_natMul, sval_natAdd, sval_N1, Nat.cast_ofNat] at h1
    have hnum : 2 * exp (-sval (u_dn : ℤ)) ≤ 2 * sval (nexpNegUp u_dn : ℤ) :=
        mul_le_mul_of_nonneg_left (le_nexpNegUp u_dn) (by norm_num)
    have hden : 1 + sval (nexpNegDn (Nat.mul 2 u_dn) : ℤ) ≤ 1 + exp (-(2 * sval (u_dn : ℤ))) := by
        have := nexpNegDn_le (Nat.mul 2 u_dn)
        rw [sval_natMul, Nat.cast_ofNat] at this; linarith only [this]
    have h2 : 2 * exp (-sval (u_dn : ℤ)) / (1 + exp (-(2 * sval (u_dn : ℤ)))) ≤
            2 * sval (nexpNegUp u_dn : ℤ) / (1 + sval (nexpNegDn (Nat.mul 2 u_dn) : ℤ)) :=
        div_le_div₀ (mul_nonneg (by norm_num) (sval_nat_nonneg _)) hnum (add_pos_of_pos_of_nonneg zero_lt_one (sval_nat_nonneg _)) hden
    rw [← one_div_cosh_eq] at h2
    have hu_nn : 0 ≤ u := (sval_nat_nonneg u_dn).trans hle
    have h3 : 1 / cosh u ≤ 1 / cosh (sval (u_dn : ℤ)) :=
        one_div_le_one_div_of_le (cosh_pos _)
            (cosh_le_cosh.mpr (by rw [abs_of_nonneg (sval_nat_nonneg u_dn), abs_of_nonneg hu_nn]; exact hle))
    exact h3.trans (h2.trans h1)

/-! ### Section 3: Analytic helpers for `SignCell`, `moment`, and envelope integral -/

private theorem neg_mul_exp_mono {T x r : ℝ} (hT : 0 ≤ T) (hxr : x ≤ r) (hr : r ≤ -1) :
        (-x) * exp (-((T - x) ^ 2 / 2)) ≤ (-r) * exp (-((T - r) ^ 2 / 2)) := by
    let f : ℝ → ℝ := fun t => (-t) * exp (-((T - t) ^ 2 / 2))
    have hd : ∀ t, HasDerivAt f ((t ^ 2 - T * t - 1) * exp (-((T - t) ^ 2 / 2))) t := fun t => by
        have d1 : HasDerivAt (fun s => -s) (-1) t := (hasDerivAt_id' t).neg
        have d2 : HasDerivAt (fun s => -((T - s) ^ 2 / 2)) (T - t) t := by
            have := ((((hasDerivAt_const t T).sub (hasDerivAt_id' t)).pow 2).div_const 2).neg
            exact this.congr_deriv (by simp only [Pi.sub_apply]; ring)
        exact (d1.mul d2.exp).congr_deriv (by ring)
    have hmono : MonotoneOn f (Iic (-1 : ℝ)) := monotoneOn_of_deriv_nonneg (convex_Iic (-1))
        (fun t _ => (hd t).continuousAt.continuousWithinAt)
        (fun t _ => (hd t).differentiableAt.differentiableWithinAt)
        (fun t ht => by
            rw [(hd t).deriv]
            have ht' : t ∈ Iic (-1 : ℝ) := interior_subset ht
            have ht_le : t ≤ -1 := ht'
            have hp : 0 ≤ t ^ 2 - T * t - 1 := by nlinarith
            exact mul_nonneg hp (exp_pos _).le)
    exact hmono (hxr.trans hr) hr hxr

private theorem pos_mul_exp_anti {T u z v : ℝ} (hu : 0 < u) (huT : 1 ≤ u * (u - T))
        (huz : u ≤ z) (hzv : z ≤ v) :
        v * exp (-((v - T) ^ 2 / 2)) ≤ z * exp (-((z - T) ^ 2 / 2)) := by
    let g : ℝ → ℝ := fun t => t * exp (-((t - T) ^ 2 / 2))
    have hd : ∀ t, HasDerivAt g ((1 - t * (t - T)) * exp (-((t - T) ^ 2 / 2))) t := fun t => by
        have d1 : HasDerivAt (fun s => s) 1 t := hasDerivAt_id' t
        have d2 : HasDerivAt (fun s => -((s - T) ^ 2 / 2)) (-(t - T)) t := by
            have := ((((hasDerivAt_id' t).sub_const T).pow 2).div_const 2).neg
            exact this.congr_deriv (by ring)
        exact (d1.mul d2.exp).congr_deriv (by ring)
    have hanti : AntitoneOn g (Ici u) := antitoneOn_of_deriv_nonpos (convex_Ici u)
        (fun t _ => (hd t).continuousAt.continuousWithinAt)
        (fun t _ => (hd t).differentiableAt.differentiableWithinAt)
        (fun t ht => by
            rw [(hd t).deriv]
            have ht' : u ≤ t := interior_subset ht
            have hT_le : T ≤ u := by nlinarith
            have hp : 1 - t * (t - T) ≤ 0 := by nlinarith
            exact mul_nonpos_of_nonpos_of_nonneg hp (exp_pos _).le)
    exact hanti huz (huz.trans hzv) hzv

private def cFun (t0 b : ℝ) : ℝ :=
    b ^ 4 - 1.5 * b ^ 2 - 0.5 * b ^ 2 * (b + 0.362) ^ 2 - 0.5 * t0 ^ 2

private def dFun (t0 b : ℝ) : ℝ :=
    b ^ 2 - 0.362 * b + 0.5 - 0.5 * 0.362 ^ 2 - t0

private theorem cFun_mono {t0 a b : ℝ} (ha : 2.5625 ≤ a) (hab : a ≤ b) :
        cFun t0 a ≤ cFun t0 b := by
    unfold cFun
    have hb : 2.5625 ≤ b := ha.trans hab
    have hdiff : (b ^ 4 - 1.5 * b ^ 2 - 0.5 * b ^ 2 * (b + 0.362) ^ 2 - 0.5 * t0 ^ 2) -
            (a ^ 4 - 1.5 * a ^ 2 - 0.5 * a ^ 2 * (a + 0.362) ^ 2 - 0.5 * t0 ^ 2) =
            (b - a) * ((b ^ 3 + b ^ 2 * a + b * a ^ 2 + a ^ 3) / 2 - 0.362 * (b ^ 2 + b * a + a ^ 2) -
                (1.5 + 0.5 * 0.362 ^ 2) * (b + a)) := by ring
    have hfac : 0 ≤ (b ^ 3 + b ^ 2 * a + b * a ^ 2 + a ^ 3) / 2 - 0.362 * (b ^ 2 + b * a + a ^ 2) -
            (1.5 + 0.5 * 0.362 ^ 2) * (b + a) := by
        have h1 : 0 ≤ b * (b ^ 2 - 0.724 * b - 3.14) := by nlinarith
        have h2 : 0 ≤ a * (a ^ 2 - 0.724 * a - 3.14) := by nlinarith
        have h3 : 0 ≤ a * b * (a + b - 0.724) := by nlinarith
        nlinarith only [h1, h2, h3, ha, hb]
    have hmul := mul_nonneg (sub_nonneg.mpr hab) hfac
    linarith only [hdiff, hmul]

private theorem dFun_mono {t0 a b : ℝ} (ha : 2.5625 ≤ a) (hab : a ≤ b) :
        dFun t0 a ≤ dFun t0 b := by
    unfold dFun; nlinarith

private theorem moment_ge_tangent {b y U L t0 : ℝ}
        (hU : U ∈ Icc (L ^ 2) ((b + 0.362) ^ 2))
        (ht0 : t0 + ((b + 0.362) ^ 2 - L ^ 2) / 2 ≤ b ^ 2) :
        cFun t0 b - dFun t0 b * y ^ 2 ≤ Cloud.moment b y U := by
    have hgap : Cloud.moment b y U - (cFun t0 b - dFun t0 b * y ^ 2) =
            (y ^ 2 - b ^ 2) * (U - (b + 0.362) ^ 2) / 2 + (y ^ 2 - t0) ^ 2 / 2 := by
        unfold Cloud.moment cFun dFun; ring
    rcases le_total (y ^ 2) (b ^ 2) with hy | hy
    · have h1 : 0 ≤ (y ^ 2 - b ^ 2) * (U - (b + 0.362) ^ 2) :=
          mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr hy) (sub_nonpos.mpr hU.2)
      have h2 : 0 ≤ (y ^ 2 - t0) ^ 2 := sq_nonneg _
      linarith only [hgap, h1, h2]
    · set W := y ^ 2 - b ^ 2
      have hW : 0 ≤ W := sub_nonneg.mpr hy
      have h1 : W * (L ^ 2 - (b + 0.362) ^ 2) ≤ W * (U - (b + 0.362) ^ 2) :=
          mul_le_mul_of_nonneg_left (sub_le_sub_right hU.1 _) hW
      have h2 : (y ^ 2 - t0) ^ 2 = W ^ 2 + 2 * W * (b ^ 2 - t0) + (b ^ 2 - t0) ^ 2 := by
          dsimp only [W]; ring
      have h3 : 0 ≤ W * ((b ^ 2 - t0) + (L ^ 2 - (b + 0.362) ^ 2) / 2) :=
          mul_nonneg hW (by linarith only [ht0])
      have hW2 : 0 ≤ W ^ 2 := sq_nonneg W
      have hb2 : 0 ≤ (b ^ 2 - t0) ^ 2 := sq_nonneg _
      linarith only [hgap, h1, h2, h3, hW2, hb2]

private theorem shoulder_continuous (T L H : ℝ) : Continuous (shoulder T L H) := by
    unfold shoulder
    refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const ?_
    intro y hy; rw [hy]; simp

private theorem envelope_exp_integrable (T L H c d : ℝ) :
        Integrable (fun y => exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y) := by
    have hcont : Continuous (fun y => exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y) :=
        (by fun_prop : Continuous fun y => exp (-(y ^ 2 / 2))).mul
            (Continuous.div (by fun_prop) (shoulder_continuous T L H) (fun y => (shoulder_pos T L H y).ne'))
    have hdom : Integrable (fun y => (phi 0)⁻¹ * (|c| * (y ^ 0 * phi y) + |d| * (y ^ 2 * phi y))) :=
        (((integrable_pow_phi 0).const_mul |c|).add ((integrable_pow_phi 2).const_mul |d|)).const_mul (phi 0)⁻¹
    refine hdom.mono' hcont.aestronglyMeasurable (ae_of_all _ fun y => ?_)
    rw [Real.norm_eq_abs, abs_mul, abs_of_pos (exp_pos _), Cloud.envelope, abs_div, abs_of_pos (shoulder_pos T L H y)]
    have hsh : 1 ≤ shoulder T L H y := by unfold shoulder; split_ifs <;> exact one_le_cosh _
    have h1 : |c - d * y ^ 2| / shoulder T L H y ≤ |c - d * y ^ 2| :=
        div_le_self (abs_nonneg _) hsh
    have h2 : |c - d * y ^ 2| ≤ |c| + |d| * y ^ 2 := by
        calc |c - d * y ^ 2| ≤ |c| + |d * y ^ 2| := abs_sub _ _
            _ = |c| + |d| * y ^ 2 := by rw [abs_mul, abs_of_nonneg (sq_nonneg y)]
    have hphi : exp (-(y ^ 2 / 2)) = (phi 0)⁻¹ * phi y := by
        rw [phi_exp y]; field_simp [(phi_pos 0).ne']
    have hmul := mul_le_mul_of_nonneg_left (h1.trans h2) (exp_pos (-(y ^ 2 / 2))).le
    calc exp (-(y ^ 2 / 2)) * (|c - d * y ^ 2| / shoulder T L H y)
            ≤ exp (-(y ^ 2 / 2)) * (|c| + |d| * y ^ 2) := hmul
        _ = (phi 0)⁻¹ * (|c| * (y ^ 0 * phi y) + |d| * (y ^ 2 * phi y)) := by
            rw [hphi, pow_zero, one_mul]; ring

private theorem tail_integral_bound {T L H c d : ℝ} (hc : 0 < c) (hd : 0 < d) :
        -(d * (7 * exp (-18))) ≤ ∫ y in Ioi (6 : ℝ), exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y := by
    have hF : ∀ y : ℝ, HasDerivAt (fun t => -(t + 1) * exp (-(t ^ 2 / 2)))
            ((y ^ 2 + y - 1) * exp (-(y ^ 2 / 2))) y := fun y => by
        have d1 : HasDerivAt (fun t => -(t + 1)) (-1) y := ((hasDerivAt_id' y).add_const 1).neg
        have d2 : HasDerivAt (fun t => -(t ^ 2 / 2)) (-y) y := by
            have := (((hasDerivAt_id' y).pow 2).div_const 2).neg
            exact this.congr_deriv (by ring)
        exact (d1.mul d2.exp).congr_deriv (by ring)
    have htend : Tendsto (fun t : ℝ => -(t + 1) * exp (-(t ^ 2 / 2))) atTop (nhds 0) := by
        have h1 : Tendsto (fun t : ℝ => (t + 1) * exp (-t)) atTop (nhds 0) := by
            have ha := tendsto_pow_mul_exp_neg_atTop_nhds_zero 1
            have hb := tendsto_exp_neg_atTop_nhds_zero
            simpa [pow_one, add_mul] using ha.add hb
        refine squeeze_zero_norm' ?_ h1
        filter_upwards [eventually_ge_atTop (2 : ℝ)] with t ht
        rw [Real.norm_eq_abs, abs_mul, abs_neg, abs_of_pos (by linarith), abs_of_pos (exp_pos _)]
        exact mul_le_mul_of_nonneg_left (exp_le_exp.mpr (by nlinarith)) (by linarith)
    have hnn : ∀ y ∈ Ioi (6 : ℝ), 0 ≤ (y ^ 2 + y - 1) * exp (-(y ^ 2 / 2)) := fun y hy =>
        mul_nonneg (by have : (6 : ℝ) < y := hy; nlinarith) (exp_pos _).le
    have hdom_all : Integrable (fun y => (y ^ 2 + y - 1) * exp (-(y ^ 2 / 2))) := by
        have h0 := (((integrable_pow_phi 2).add (integrable_pow_phi 1)).sub (integrable_pow_phi 0)).const_mul (phi 0)⁻¹
        refine h0.congr (ae_of_all _ fun y => ?_)
        simp only [Pi.sub_apply, Pi.add_apply, pow_one, pow_zero, one_mul]
        rw [phi_exp y]; field_simp [(phi_pos 0).ne']
    have hdom : IntegrableOn (fun y => d * ((y ^ 2 + y - 1) * exp (-(y ^ 2 / 2)))) (Ioi (6 : ℝ)) :=
        (hdom_all.const_mul d).integrableOn
    have hint_val : ∫ y in Ioi (6 : ℝ), (y ^ 2 + y - 1) * exp (-(y ^ 2 / 2)) = 7 * exp (-18) := by
        have hval := integral_Ioi_of_hasDerivAt_of_nonneg' (g := fun t => -(t + 1) * exp (-(t ^ 2 / 2)))
            (g' := fun y => (y ^ 2 + y - 1) * exp (-(y ^ 2 / 2))) (a := 6) (l := 0)
            (fun y _ => hF y) hnn htend
        rw [hval]; norm_num
    have hint_env : IntegrableOn (fun y => exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y) (Ioi (6 : ℝ)) :=
        (envelope_exp_integrable T L H c d).integrableOn
    have hlow : -(d * (7 * exp (-18))) = ∫ y in Ioi (6 : ℝ), -(d * ((y ^ 2 + y - 1) * exp (-(y ^ 2 / 2)))) := by
        rw [integral_neg, integral_const_mul, hint_val]
    rw [hlow]
    refine setIntegral_mono_on hdom.neg hint_env measurableSet_Ioi fun y hy => ?_
    have hy6 : (6 : ℝ) < y := hy
    have hsh : 1 ≤ shoulder T L H y := by unfold shoulder; split_ifs <;> exact one_le_cosh _
    have h1 : -(d * y ^ 2) ≤ (c - d * y ^ 2) / shoulder T L H y := by
        have hnum : -(d * y ^ 2) ≤ c - d * y ^ 2 := by linarith only [hc]
        have hdiv : -(d * y ^ 2) ≤ -(d * y ^ 2) / shoulder T L H y := by
            rw [le_div_iff₀ (shoulder_pos T L H y)]
            have hnn : 0 ≤ d * y ^ 2 := by positivity
            nlinarith only [hnn, hsh]
        exact hdiv.trans (div_le_div_of_nonneg_right hnum (shoulder_pos T L H y).le)
    have h2 : -(d * (y ^ 2 + y - 1)) ≤ -(d * y ^ 2) := by nlinarith only [hd, hy6]
    have h3 := mul_le_mul_of_nonneg_left (h2.trans h1) (exp_pos (-(y ^ 2 / 2))).le
    unfold Cloud.envelope; linarith only [h3]

private theorem cellVal_spec {Tf L0 L1 H0 H1 c_dn d_up y0 hf : ℕ} {T L H c d : ℝ}
        (hT : T = sval (Tf : ℤ))
        (hL0 : sval (L0 : ℤ) ≤ L) (hL1 : L ≤ sval (L1 : ℤ))
        (hH0 : sval (H0 : ℤ) ≤ H) (hH1 : H ≤ sval (H1 : ℤ))
        (hc : sval (c_dn : ℤ) ≤ c) (hd : d ≤ sval (d_up : ℤ)) :
        sval (cellVal Tf L0 L1 H0 H1 c_dn d_up y0 hf) ≤
            ∫ y in sval (y0 : ℤ)..sval (Nat.add y0 hf : ℤ),
                exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y := by
    have hL_nn : 0 ≤ L := (sval_nat_nonneg L0).trans hL0
    have hH_nn : 0 ≤ H := (sval_nat_nonneg H0).trans hH0
    have hcont : Continuous (fun y => exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y) :=
        (by fun_prop : Continuous fun y => exp (-(y ^ 2 / 2))).mul
            (Continuous.div (by fun_prop) (shoulder_continuous T L H) (fun y => (shoulder_pos T L H y).ne'))
    have hlen : sval (Nat.add y0 hf : ℤ) - sval (y0 : ℤ) = sval (hf : ℤ) := by rw [sval_natAdd]; ring
    have hle : sval (y0 : ℤ) ≤ sval (Nat.add y0 hf : ℤ) := by rw [sval_natAdd]; linarith only [sval_nat_nonneg hf]
    unfold cellVal; dsimp only
    set y1 := Nat.add y0 hf
    set dy1_up := nmulUp d_up (nmulUp y1 y1)
    have hdy1 : ∀ y ∈ Icc (sval (y0 : ℤ)) (sval (y1 : ℤ)), d * y ^ 2 ≤ sval (dy1_up : ℤ) := fun y hy => by
        have hy_nn : 0 ≤ y := (sval_nat_nonneg y0).trans hy.1
        have hy2 : y ^ 2 ≤ sval (nmulUp y1 y1 : ℤ) := by
            calc y ^ 2 = y * y := sq y
                _ ≤ sval (y1 : ℤ) * sval (y1 : ℤ) := mul_le_mul hy.2 hy.2 hy_nn (sval_nat_nonneg y1)
                _ ≤ sval (nmulUp y1 y1 : ℤ) := le_nmulUp y1 y1
        have h1 : d * y ^ 2 ≤ sval (d_up : ℤ) * sval (nmulUp y1 y1 : ℤ) := by
            rcases le_total 0 d with hd0 | hd0
            · exact mul_le_mul hd hy2 (sq_nonneg y) (sval_nat_nonneg d_up)
            · exact (mul_nonpos_of_nonpos_of_nonneg hd0 (sq_nonneg y)).trans
                  (mul_nonneg (sval_nat_nonneg d_up) (sval_nat_nonneg _))
        exact h1.trans (le_nmulUp _ _)
    by_cases hpos : Nat.ble dy1_up c_dn = true
    · rw [if_pos hpos]
      have hdy_le : dy1_up ≤ c_dn := Nat.ble_eq.mp hpos
      set p_dn := Nat.sub c_dn dy1_up
      set u_max := if Nat.ble y1 Tf then nmulUp H1 (Nat.sub Tf y0)
                   else if Nat.ble Tf y0 then nmulUp L1 (Nat.sub y1 Tf)
                   else max (nmulUp H1 (Nat.sub Tf y0)) (nmulUp L1 (Nat.sub y1 Tf))
      have hpt : ∀ y ∈ Icc (sval (y0 : ℤ)) (sval (y1 : ℤ)),
              sval (nmulDn (nmulDn (nexpNegDn (cdiv (nmulUp y1 y1) 2)) (sechDn u_max)) p_dn : ℤ) ≤
                  exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y := fun y hy => by
          have hy_nn : 0 ≤ y := (sval_nat_nonneg y0).trans hy.1
          have hp_le : sval (p_dn : ℤ) ≤ c - d * y ^ 2 := by
              rw [sval_natSub hdy_le]; linarith only [hc, hdy1 y hy]
          have he_le : sval (nexpNegDn (cdiv (nmulUp y1 y1) 2) : ℤ) ≤ exp (-(y ^ 2 / 2)) := by
              have hsq : y ^ 2 / 2 ≤ sval (cdiv (nmulUp y1 y1) 2 : ℤ) := by
                  have h1 : y ^ 2 ≤ sval (nmulUp y1 y1 : ℤ) := by
                      rw [sq]; exact (mul_le_mul hy.2 hy.2 hy_nn (sval_nat_nonneg y1)).trans (le_nmulUp _ _)
                  have h2 := le_sval_cdiv (nmulUp y1 y1) 2 (by norm_num)
                  rw [Nat.cast_ofNat] at h2; linarith only [h1, h2]
              exact (nexpNegDn_le _).trans (exp_le_exp.mpr (by linarith only [hsq]))
          have hsh_le : sval (sechDn u_max : ℤ) ≤ 1 / shoulder T L H y := by
              have harg : (if y ≤ T then H * (T - y) else L * (y - T)) ≤ sval (u_max : ℤ) := by
                  dsimp only [u_max]
                  by_cases h1 : Nat.ble y1 Tf = true
                  · rw [if_pos h1]
                    have hy1_le : sval (y1 : ℤ) ≤ T := by rw [hT]; exact sval_le (Int.ofNat_le.mpr (Nat.ble_eq.mp h1))
                    have hyT : y ≤ T := hy.2.trans hy1_le
                    rw [if_pos hyT]
                    have hsub : y0 ≤ Tf := (Nat.le_add_right y0 hf).trans (Nat.ble_eq.mp h1)
                    have : T - y ≤ sval (Nat.sub Tf y0 : ℤ) := by rw [sval_natSub hsub, hT]; linarith only [hy.1]
                    exact (mul_le_mul hH1 this (sub_nonneg.mpr hyT) (sval_nat_nonneg H1)).trans (le_nmulUp _ _)
                  · rw [if_neg h1]
                    by_cases h2 : Nat.ble Tf y0 = true
                    · rw [if_pos h2]
                      have hT_le : T ≤ sval (y0 : ℤ) := by rw [hT]; exact sval_le (Int.ofNat_le.mpr (Nat.ble_eq.mp h2))
                      by_cases hyT : y ≤ T
                      · rw [if_pos hyT]
                        have heq : y = T := le_antisymm hyT (hT_le.trans hy.1)
                        rw [heq, sub_self, mul_zero]; exact sval_nat_nonneg _
                      · rw [if_neg hyT]
                        have hsub : Tf ≤ y1 := (Nat.ble_eq.mp h2).trans (Nat.le_add_right y0 hf)
                        have : y - T ≤ sval (Nat.sub y1 Tf : ℤ) := by rw [sval_natSub hsub, hT]; linarith only [hy.2]
                        exact (mul_le_mul hL1 this (by linarith only [hyT]) (sval_nat_nonneg L1)).trans (le_nmulUp _ _)
                    · rw [if_neg h2]
                      by_cases hyT : y ≤ T
                      · rw [if_pos hyT]
                        have hsub : y0 ≤ Tf := by by_contra hc; exact h2 (Nat.ble_eq.mpr (by omega))
                        have : T - y ≤ sval (Nat.sub Tf y0 : ℤ) := by rw [sval_natSub hsub, hT]; linarith only [hy.1]
                        have hm := (mul_le_mul hH1 this (sub_nonneg.mpr hyT) (sval_nat_nonneg H1)).trans (le_nmulUp _ _)
                        exact hm.trans (sval_le (Int.ofNat_le.mpr (le_max_left _ _)))
                      · rw [if_neg hyT]
                        have hsub : Tf ≤ y1 := by by_contra hc; exact h1 (Nat.ble_eq.mpr (by omega))
                        have : y - T ≤ sval (Nat.sub y1 Tf : ℤ) := by rw [sval_natSub hsub, hT]; linarith only [hy.2]
                        have hm := (mul_le_mul hL1 this (by linarith only [hyT]) (sval_nat_nonneg L1)).trans (le_nmulUp _ _)
                        exact hm.trans (sval_le (Int.ofNat_le.mpr (le_max_right _ _)))
              unfold shoulder
              by_cases hyT : y ≤ T
              · rw [if_pos hyT] at harg ⊢
                rw [show H * (y - T) = -(H * (T - y)) by ring, cosh_neg]
                exact sechDn_le (mul_nonneg hH_nn (sub_nonneg.mpr hyT)) harg
              · rw [if_neg hyT] at harg ⊢
                exact sechDn_le (mul_nonneg hL_nn (by linarith only [hyT])) harg
          have hmul1 : sval (nmulDn (nexpNegDn (cdiv (nmulUp y1 y1) 2)) (sechDn u_max) : ℤ) ≤
                  exp (-(y ^ 2 / 2)) * (1 / shoulder T L H y) :=
              (nmulDn_le _ _).trans (mul_le_mul he_le hsh_le (sval_nat_nonneg _) (exp_pos _).le)
          have hmul2 : sval (nmulDn (nmulDn (nexpNegDn (cdiv (nmulUp y1 y1) 2)) (sechDn u_max)) p_dn : ℤ) ≤
                  (exp (-(y ^ 2 / 2)) * (1 / shoulder T L H y)) * (c - d * y ^ 2) :=
              (nmulDn_le _ _).trans (mul_le_mul hmul1 hp_le (sval_nat_nonneg _)
                  (mul_nonneg (exp_pos _).le (one_div_nonneg.mpr (shoulder_pos T L H y).le)))
          refine hmul2.trans (le_of_eq ?_)
          unfold Cloud.envelope; ring
      have hint := intervalIntegral.integral_mono_on (μ := volume) hle intervalIntegrable_const
          (hcont.intervalIntegrable _ _) hpt
      rw [intervalIntegral.integral_const, smul_eq_mul, hlen] at hint
      exact (nmulDn_le _ hf).trans (by rw [mul_comm]; exact hint)
    · rw [if_neg hpos]
      have hdy_gt : c_dn ≤ dy1_up := by
          by_contra hc; exact hpos (Nat.ble_eq.mpr (by omega))
      set p_abs_up := Nat.sub dy1_up c_dn
      set u_min := if Nat.ble y1 Tf then nmulDn H0 (Nat.sub Tf y1)
                   else if Nat.ble Tf y0 then nmulDn L0 (Nat.sub y0 Tf)
                   else 0
      have hpt : ∀ y ∈ Icc (sval (y0 : ℤ)) (sval (y1 : ℤ)),
              -sval (nmulUp (nmulUp (nexpNegUp (Nat.div (nmulDn y0 y0) 2)) (sechUp u_min)) p_abs_up : ℤ) ≤
                  exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y := fun y hy => by
          have hp_ge : -sval (p_abs_up : ℤ) ≤ c - d * y ^ 2 := by
              rw [sval_natSub hdy_gt]; linarith only [hc, hdy1 y hy]
          have he_ge : exp (-(y ^ 2 / 2)) ≤ sval (nexpNegUp (Nat.div (nmulDn y0 y0) 2) : ℤ) := by
              have hsq : sval (Nat.div (nmulDn y0 y0) 2 : ℤ) ≤ y ^ 2 / 2 := by
                  have h1 : sval (nmulDn y0 y0 : ℤ) ≤ y ^ 2 := by
                      rw [sq]; exact (nmulDn_le y0 y0).trans
                          (mul_le_mul hy.1 hy.1 (sval_nat_nonneg y0) ((sval_nat_nonneg y0).trans hy.1))
                  have h2 := sval_natDiv_le (nmulDn y0 y0) 2 (by norm_num)
                  rw [Nat.cast_ofNat] at h2; linarith only [h1, h2]
              exact (exp_le_exp.mpr (by linarith only [hsq])).trans (le_nexpNegUp _)
          have hsh_ge : 1 / shoulder T L H y ≤ sval (sechUp u_min : ℤ) := by
              have harg : sval (u_min : ℤ) ≤ if y ≤ T then H * (T - y) else L * (y - T) := by
                  dsimp only [u_min]
                  by_cases h1 : Nat.ble y1 Tf = true
                  · rw [if_pos h1]
                    have hy1_le : sval (y1 : ℤ) ≤ T := by rw [hT]; exact sval_le (Int.ofNat_le.mpr (Nat.ble_eq.mp h1))
                    have hyT : y ≤ T := hy.2.trans hy1_le
                    rw [if_pos hyT]
                    have hsub : y1 ≤ Tf := Nat.ble_eq.mp h1
                    have : sval (Nat.sub Tf y1 : ℤ) ≤ T - y := by rw [sval_natSub hsub, hT]; linarith only [hy.2]
                    exact (nmulDn_le _ _).trans (mul_le_mul hH0 this (sval_nat_nonneg _) hH_nn)
                  · rw [if_neg h1]
                    by_cases h2 : Nat.ble Tf y0 = true
                    · rw [if_pos h2]
                      have hT_le : T ≤ sval (y0 : ℤ) := by rw [hT]; exact sval_le (Int.ofNat_le.mpr (Nat.ble_eq.mp h2))
                      have hsub : Tf ≤ y0 := Nat.ble_eq.mp h2
                      by_cases hyT : y ≤ T
                      · rw [if_pos hyT]
                        have heq : y = T := le_antisymm hyT (hT_le.trans hy.1)
                        have hsub0 : sval (Nat.sub y0 Tf : ℤ) = 0 := by
                            rw [sval_natSub hsub]; linarith only [hy.1, heq, hT, hT_le]
                        have h0 := (nmulDn_le L0 (Nat.sub y0 Tf)).trans (by rw [hsub0, mul_zero])
                        rw [heq, sub_self, mul_zero]; exact h0
                      · rw [if_neg hyT]
                        have : sval (Nat.sub y0 Tf : ℤ) ≤ y - T := by rw [sval_natSub hsub, hT]; linarith only [hy.1]
                        exact (nmulDn_le _ _).trans (mul_le_mul hL0 this (sval_nat_nonneg _) hL_nn)
                    · rw [if_neg h2, sval_natZero]
                      by_cases hyT : y ≤ T
                      · rw [if_pos hyT]; exact mul_nonneg hH_nn (sub_nonneg.mpr hyT)
                      · rw [if_neg hyT]; exact mul_nonneg hL_nn (by linarith only [hyT])
              unfold shoulder
              by_cases hyT : y ≤ T
              · rw [if_pos hyT] at harg ⊢
                rw [show H * (y - T) = -(H * (T - y)) by ring, cosh_neg]
                exact le_sechUp harg
              · rw [if_neg hyT] at harg ⊢
                exact le_sechUp harg
          have hmul1 : exp (-(y ^ 2 / 2)) * (1 / shoulder T L H y) ≤
                  sval (nmulUp (nexpNegUp (Nat.div (nmulDn y0 y0) 2)) (sechUp u_min) : ℤ) :=
              (mul_le_mul he_ge hsh_ge (one_div_nonneg.mpr (shoulder_pos T L H y).le) (sval_nat_nonneg _)).trans (le_nmulUp _ _)
          have hmul2 : exp (-(y ^ 2 / 2)) * (1 / shoulder T L H y) * sval (p_abs_up : ℤ) ≤
                  sval (nmulUp (nmulUp (nexpNegUp (Nat.div (nmulDn y0 y0) 2)) (sechUp u_min)) p_abs_up : ℤ) :=
              (mul_le_mul_of_nonneg_right hmul1 (sval_nat_nonneg p_abs_up)).trans (le_nmulUp _ _)
          have h3 : -(exp (-(y ^ 2 / 2)) * (1 / shoulder T L H y) * sval (p_abs_up : ℤ)) ≤
                  exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y := by
              have hnn_f : 0 ≤ exp (-(y ^ 2 / 2)) * (1 / shoulder T L H y) :=
                  mul_nonneg (exp_pos _).le (one_div_nonneg.mpr (shoulder_pos T L H y).le)
              have h4 := mul_le_mul_of_nonneg_left hp_ge hnn_f
              unfold Cloud.envelope
              calc -(exp (-(y ^ 2 / 2)) * (1 / shoulder T L H y) * sval (p_abs_up : ℤ))
                      = exp (-(y ^ 2 / 2)) * (1 / shoulder T L H y) * -sval (p_abs_up : ℤ) := by ring
                  _ ≤ exp (-(y ^ 2 / 2)) * (1 / shoulder T L H y) * (c - d * y ^ 2) := h4
                  _ = exp (-(y ^ 2 / 2)) * ((c - d * y ^ 2) / shoulder T L H y) := by ring
          linarith only [hmul2, h3]
      have hint := intervalIntegral.integral_mono_on (μ := volume) hle intervalIntegrable_const
          (hcont.intervalIntegrable _ _) hpt
      rw [intervalIntegral.integral_const, smul_eq_mul, hlen] at hint
      have hmul := le_nmulUp (nmulUp (nmulUp (nexpNegUp (Nat.div (nmulDn y0 y0) 2)) (sechUp u_min)) p_abs_up) hf
      rw [show Int.negOfNat (nmulUp (nmulUp (nmulUp (nexpNegUp (Nat.div (nmulDn y0 y0) 2)) (sechUp u_min)) p_abs_up) hf) =
          -((nmulUp (nmulUp (nmulUp (nexpNegUp (Nat.div (nmulDn y0 y0) 2)) (sechUp u_min)) p_abs_up) hf : ℕ) : ℤ) from
          Int.negOfNat_eq]
      rw [sval_neg]; linarith only [hint, hmul]

private theorem sumN_spec {F : ℝ → ℝ} (hF : Continuous F) (f : ℕ → ℤ)
        {yStart h : ℝ} (i0 n : ℕ) (acc : ℤ) (I0 : ℝ) (hacc : sval acc ≤ I0)
        (hcell : ∀ j, i0 ≤ j → j < i0 + n →
            sval (f j) ≤ ∫ y in (yStart + (j : ℝ) * h)..(yStart + ((j + 1 : ℕ) : ℝ) * h), F y) :
        sval (sumN f i0 n acc) ≤
            I0 + ∫ y in (yStart + (i0 : ℝ) * h)..(yStart + ((i0 + n : ℕ) : ℝ) * h), F y := by
    induction n generalizing i0 acc I0 with
    | zero =>
        simp only [sumN, intervalIntegral.integral_same, add_zero]; exact hacc
    | succ m ih =>
        dsimp only [sumN]
        have h0 := hcell i0 le_rfl (by omega)
        have hacc' : sval (acc + f i0) ≤ I0 + ∫ y in (yStart + (i0 : ℝ) * h)..(yStart + ((i0 + 1 : ℕ) : ℝ) * h), F y := by
            rw [sval_add]; linarith only [hacc, h0]
        have hih := ih (i0 + 1) (acc + f i0) _ hacc' (fun j hj1 hj2 => hcell j (by omega) (by omega))
        have heq : i0 + 1 + m = i0 + (m + 1) := by omega
        rw [heq] at hih
        have hsplit := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
            (hF.intervalIntegrable (yStart + (i0 : ℝ) * h) (yStart + ((i0 + 1 : ℕ) : ℝ) * h))
            (hF.intervalIntegrable (yStart + ((i0 + 1 : ℕ) : ℝ) * h) (yStart + ((i0 + (m + 1) : ℕ) : ℝ) * h))
        linarith only [hih, hsplit]

private theorem ltInt_spec {a b : ℤ} (h : ltInt a b = true) : a < b := of_decide_eq_true h

private theorem step_props {sp : ℕ} (hsp : sp ≤ 8) :
        ((Nat.shiftLeft 3 sp : ℕ) : ℝ) * sval (Nat.shiftRight N1 sp : ℤ) = 3 := by
    have h1 : Nat.shiftLeft 3 sp = 3 * 2 ^ sp := by
        change 3 <<< sp = _; rw [Nat.shiftLeft_eq]
    have h2 : Nat.shiftRight N1 sp = 2 ^ (30 - sp) := by
        change 1073741824 >>> sp = _
        rw [Nat.shiftRight_eq_div_pow]
        have h30 : (1073741824 : ℕ) = 2 ^ 30 := by norm_num
        rw [h30, Nat.pow_div (by omega : sp ≤ 30) (by norm_num)]
    rw [h1, h2]; unfold sval; push_cast
    rw [mul_assoc, mul_div_assoc', ← pow_add, show sp + (30 - sp) = 30 by omega]; norm_num

private theorem integral_pos_of_body {Tf L0 L1 H0 H1 c_dn d_up nstepPow : ℕ} {T L H c d : ℝ}
        (hsp : nstepPow ≤ 8) (hT : T = sval (Tf : ℤ))
        (hL0 : sval (L0 : ℤ) ≤ L) (hL1 : L ≤ sval (L1 : ℤ))
        (hH0 : sval (H0 : ℤ) ≤ H) (hH1 : H ≤ sval (H1 : ℤ))
        (hc_pos : 0 < c) (hd_pos : 0 < d)
        (hc : sval (c_dn : ℤ) ≤ c) (hd : d ≤ sval (d_up : ℤ))
        (hchk : checkIntBody Tf L0 L1 H0 H1 c_dn d_up nstepPow = true) :
        0 < ∫ y in Ici (0 : ℝ), Cloud.envelope T L H c d y ∂noise := by
    have hlt : ((nmulUp d_up TAIL_CONST_UP : ℕ) : ℤ) <
            sumN (fun j => cellVal Tf L0 L1 H0 H1 c_dn d_up (Nat.mul j (Nat.shiftRight N1 nstepPow)) (Nat.shiftRight N1 nstepPow))
                0 (Nat.shiftLeft 3 nstepPow) 0 +
            sumN (fun j => cellVal Tf L0 L1 H0 H1 c_dn d_up (Nat.add (Nat.mul 3 N1) (Nat.mul j (Nat.shiftRight N1 3))) (Nat.shiftRight N1 3))
                0 24 0 := ltInt_spec hchk
    have hcont : Continuous (fun y => exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y) :=
        (by fun_prop : Continuous fun y => exp (-(y ^ 2 / 2))).mul
            (Continuous.div (by fun_prop) (shoulder_continuous T L H) (fun y => (shoulder_pos T L H y).ne'))
    have hs1 : sval (sumN (fun j => cellVal Tf L0 L1 H0 H1 c_dn d_up (Nat.mul j (Nat.shiftRight N1 nstepPow)) (Nat.shiftRight N1 nstepPow))
            0 (Nat.shiftLeft 3 nstepPow) 0) ≤
            ∫ y in (0 : ℝ)..3, exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y := by
        have hf := sumN_spec hcont
            (fun j => cellVal Tf L0 L1 H0 H1 c_dn d_up (Nat.mul j (Nat.shiftRight N1 nstepPow)) (Nat.shiftRight N1 nstepPow))
            (yStart := 0) (h := sval (Nat.shiftRight N1 nstepPow : ℤ))
            0 (Nat.shiftLeft 3 nstepPow) 0 0 (by rw [sval_zero]) (fun j _ _ => by
                have hy0 : sval (Nat.mul j (Nat.shiftRight N1 nstepPow) : ℤ) =
                        0 + (j : ℝ) * sval (Nat.shiftRight N1 nstepPow : ℤ) := by
                    rw [sval_natMul, zero_add]
                have hy1 : sval (Nat.add (Nat.mul j (Nat.shiftRight N1 nstepPow)) (Nat.shiftRight N1 nstepPow) : ℤ) =
                        0 + ((j + 1 : ℕ) : ℝ) * sval (Nat.shiftRight N1 nstepPow : ℤ) := by
                    rw [sval_natAdd, hy0]; push_cast; ring
                rw [← hy0, ← hy1]
                exact cellVal_spec hT hL0 hL1 hH0 hH1 hc hd)
        have hstart : (0 : ℝ) + ((0 : ℕ) : ℝ) * sval (Nat.shiftRight N1 nstepPow : ℤ) = 0 := by simp
        have hend : (0 : ℝ) + ((0 + Nat.shiftLeft 3 nstepPow : ℕ) : ℝ) * sval (Nat.shiftRight N1 nstepPow : ℤ) = 3 := by
            rw [zero_add, zero_add]; exact step_props hsp
        rw [hstart, hend, zero_add] at hf; exact hf
    have hs2 : sval (sumN (fun j => cellVal Tf L0 L1 H0 H1 c_dn d_up (Nat.add (Nat.mul 3 N1) (Nat.mul j (Nat.shiftRight N1 3))) (Nat.shiftRight N1 3))
            0 24 0) ≤
            ∫ y in (3 : ℝ)..6, exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y := by
        have h3N : sval (Nat.mul 3 N1 : ℤ) = 3 := by rw [sval_natMul, sval_N1]; norm_num
        have hh2 : sval (Nat.shiftRight N1 3 : ℤ) = 1 / 8 := by
            have h : Nat.shiftRight N1 3 = 134217728 := by decide
            rw [h]; unfold sval; norm_num
        have hf := sumN_spec hcont
            (fun j => cellVal Tf L0 L1 H0 H1 c_dn d_up (Nat.add (Nat.mul 3 N1) (Nat.mul j (Nat.shiftRight N1 3))) (Nat.shiftRight N1 3))
            (yStart := 3) (h := sval (Nat.shiftRight N1 3 : ℤ))
            0 24 0 0 (by rw [sval_zero]) (fun j _ _ => by
                have hy0 : sval (Nat.add (Nat.mul 3 N1) (Nat.mul j (Nat.shiftRight N1 3)) : ℤ) =
                        3 + (j : ℝ) * sval (Nat.shiftRight N1 3 : ℤ) := by
                    rw [sval_natAdd, h3N, sval_natMul]
                have hy1 : sval (Nat.add (Nat.add (Nat.mul 3 N1) (Nat.mul j (Nat.shiftRight N1 3))) (Nat.shiftRight N1 3) : ℤ) =
                        3 + ((j + 1 : ℕ) : ℝ) * sval (Nat.shiftRight N1 3 : ℤ) := by
                    rw [sval_natAdd, hy0]; push_cast; ring
                rw [← hy0, ← hy1]
                exact cellVal_spec hT hL0 hL1 hH0 hH1 hc hd)
        have hstart : (3 : ℝ) + ((0 : ℕ) : ℝ) * sval (Nat.shiftRight N1 3 : ℤ) = 3 := by simp
        have hend : (3 : ℝ) + ((0 + 24 : ℕ) : ℝ) * sval (Nat.shiftRight N1 3 : ℤ) = 6 := by
            rw [hh2]; norm_num
        rw [hstart, hend, zero_add] at hf; exact hf
    have htail_const : 7 * exp (-18) ≤ sval (TAIL_CONST_UP : ℤ) := by
        have h1 : exp (-18 : ℝ) ≤ sval (nexpNegUp (Nat.mul 18 N1) : ℤ) := by
            have := le_nexpNegUp (Nat.mul 18 N1)
            rw [sval_natMul, sval_N1] at this; norm_num at this; exact this
        have h2 : Nat.mul 7 (nexpNegUp (Nat.mul 18 N1)) ≤ TAIL_CONST_UP := Nat.ble_eq.mp tail_exp_cert
        have h3 : 7 * sval (nexpNegUp (Nat.mul 18 N1) : ℤ) ≤ sval (TAIL_CONST_UP : ℤ) := by
            have := sval_le (Int.ofNat_le.mpr h2)
            rw [sval_natMul, Nat.cast_ofNat] at this; exact this
        linarith only [h1, h3]
    have htail_d : d * (7 * exp (-18)) ≤ sval (nmulUp d_up TAIL_CONST_UP : ℤ) :=
        (mul_le_mul hd htail_const (by positivity) (sval_nat_nonneg d_up)).trans (le_nmulUp _ _)
    have htail := tail_integral_bound (T := T) (L := L) (H := H) hc_pos hd_pos
    have hsum06 : (∫ y in (0 : ℝ)..3, exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y) +
            (∫ y in (3 : ℝ)..6, exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y) =
            ∫ y in (0 : ℝ)..6, exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y :=
        intervalIntegral.integral_add_adjacent_intervals (hcont.intervalIntegrable 0 3) (hcont.intervalIntegrable 3 6)
    have hpos_int : 0 < (∫ y in (0 : ℝ)..6, exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y) +
            (∫ y in Ioi (6 : ℝ), exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y) := by
        have hlt_r := sval_lt hlt
        rw [sval_add] at hlt_r
        linarith only [hlt_r, hs1, hs2, hsum06, htail_d, htail]
    rw [Discharge.setIntegral_noise _ measurableSet_Ici]
    have hEq : (∫ y in Ici (0 : ℝ), phi y * Cloud.envelope T L H c d y) =
            phi 0 * ∫ y in Ici (0 : ℝ), exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y := by
        rw [← integral_const_mul]
        refine setIntegral_congr_fun measurableSet_Ici fun y _ => ?_
        rw [phi_exp]; ring
    rw [hEq]
    refine mul_pos (phi_pos 0) ?_
    have hint_ici : IntegrableOn (fun y => exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y) (Ici (0 : ℝ)) :=
        (envelope_exp_integrable T L H c d).integrableOn
    have hsplit : (∫ y in Ici (0 : ℝ), exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y) =
            (∫ y in Ioc (0 : ℝ) 6, exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y) +
            (∫ y in Ioi (6 : ℝ), exp (-(y ^ 2 / 2)) * Cloud.envelope T L H c d y) := by
        have hu : Ioc (0 : ℝ) 6 ∪ Ioi (6 : ℝ) = Ioi (0 : ℝ) := Ioc_union_Ioi_eq_Ioi (by norm_num)
        rw [integral_Ici_eq_integral_Ioi, ← hu,
            setIntegral_union (Ioc_disjoint_Ioi_same) measurableSet_Ioi
                (hint_ici.mono_set (fun y hy => le_of_lt hy.1))
                (hint_ici.mono_set (fun y hy => show (0 : ℝ) ≤ y by have : (6 : ℝ) < y := hy; linarith))]
    rw [hsplit, ← intervalIntegral.integral_of_le (by norm_num : (0 : ℝ) ≤ 6)]
    exact hpos_int

/-! ### Section 4: Box soundness, tree induction, and final theorem -/

private theorem bool_and_not_false {p : Bool} {b : Bool} (h : (if p then false else b) = true) :
        p = false ∧ b = true := by
    cases p <;> simp at h ⊢; exact h

private theorem signCell_of_checkSign {b0f b1f Tf w_lo_up vh_lo : ℕ} {useOdds : Bool}
        {m n l r u v b : ℝ} (hm : 0 < m) (hn : 0 < n) (hz : Zone m n l r u v)
        (h8000 : m ≤ 8000 * n) (hbl : -b ∈ Icc l r) (hbr : b ∈ Icc u v)
        (hb0_256 : (2.5625 : ℝ) ≤ sval (b0f : ℤ))
        (hb0_r : sval (b0f : ℤ) ≤ b) (hb1_r : b ≤ sval (b1f : ℤ))
        (hT_2 : sval (Tf : ℤ) ≤ 2)
        (hr_le_neg1 : r ≤ -1) (hu_pos : 0 < u) (huT_ge1 : 1 ≤ u * (u - sval (Tf : ℤ)))
        (hsL_w : b + r ≤ sval (w_lo_up : ℤ)) (hsR_w : b - u ≤ sval (w_lo_up : ℤ))
        (hvh_pos_nat : 0 < vh_lo) (hvh_ge : sval (vh_lo : ℤ) ≤ b + 0.362 - (b - u))
        (h157_le : C157_DN ≤ Nat.mul 2 b1f)
        (hsign : checkSign b0f b1f Tf w_lo_up vh_lo useOdds = true) :
        SignCell m n l r u v (sval (Tf : ℤ)) := by
    have hW_dn : sval (W362_DN : ℤ) ≤ (0.362 : ℝ) := by unfold sval W362_DN; norm_num
    have hW_up : (0.362 : ℝ) ≤ sval (W362_UP : ℤ) := by unfold sval W362_UP; norm_num
    have h157_dn : sval (C157_DN : ℤ) ≤ 1.57 := by unfold sval C157_DN; norm_num
    have h157_up : (1.57 : ℝ) ≤ sval (C157_UP : ℤ) := by unfold sval C157_UP; norm_num
    have h1932 : sval (C1932_SQ_DN : ℤ) ≤ (1.57 + 0.362) ^ 2 := by unfold sval C1932_SQ_DN; norm_num
    set T := sval (Tf : ℤ)
    set sL := b + r
    set sR := b - u
    set vh := b + 0.362 - sR
    have hT_nn : 0 ≤ T := sval_nat_nonneg Tf
    have hsL_nn : 0 ≤ sL := by dsimp only [sL]; linarith only [hbl.2]
    have hsR_nn : 0 ≤ sR := by dsimp only [sR]; linarith only [hbr.1]
    have hsL_362 : sL ≤ 0.362 := by dsimp only [sL]; linarith only [hbl.1, hz.left]
    have hsR_362 : sR ≤ 0.362 := by dsimp only [sR]; linarith only [hbr.2, hz.right]
    have hv_le_vh : v ≤ vh := by dsimp only [vh, sR]; linarith only [hz.right]
    have hnr_le : -r ≤ sval (b1f : ℤ) := by linarith only [hb1_r, hsL_nn]
    have hvh_pos : 0 < vh := (sval_nat_pos hvh_pos_nat).trans_le hvh_ge
    have hnr_pos : 0 < -r := by linarith only [hr_le_neg1]
    have hmain : m * ((-r) * exp (-((T - r) ^ 2 / 2))) ≤ n * (vh * exp (-((vh - T) ^ 2 / 2))) := by
        unfold checkSign at hsign
        cases hmode : useOdds
        · rw [hmode, if_neg (by decide)] at hsign
          obtain ⟨hT_ok, hsign⟩ := bool_and_not_false hsign
          simp only [Bool.not_eq_false'] at hT_ok
          obtain ⟨hb_ok, hsign⟩ := bool_and_not_false hsign
          simp only [Bool.not_eq_false'] at hb_ok
          have hT_ge : Nat.add W362_UP w_lo_up ≤ Nat.mul 2 Tf := Nat.ble_eq.mp hT_ok
          have hb_ge : Nat.mul 2 w_lo_up ≤ Nat.add (Nat.mul 2 b0f) W362_DN := Nat.ble_eq.mp hb_ok
          set numE := nmulDn (Nat.sub (Nat.add (Nat.mul 2 b0f) W362_DN) (Nat.mul 2 w_lo_up))
              (Nat.sub (Nat.mul 2 Tf) (Nat.add W362_UP w_lo_up))
          set E_dn := Nat.div numE 2
          have h8000_le : nmulUp (Nat.mul 8000 b1f) (nexpNegUp E_dn) ≤ vh_lo := Nat.ble_eq.mp hsign
          have hE_le : sval (E_dn : ℤ) ≤ ((T - r) ^ 2 - (vh - T) ^ 2) / 2 := by
              have h1 := sval_natDiv_le numE 2 (by norm_num); rw [Nat.cast_ofNat] at h1
              have h2 := nmulDn_le (Nat.sub (Nat.add (Nat.mul 2 b0f) W362_DN) (Nat.mul 2 w_lo_up))
                  (Nat.sub (Nat.mul 2 Tf) (Nat.add W362_UP w_lo_up))
              rw [sval_natSub hb_ge, sval_natAdd, sval_natMul 2 b0f, sval_natMul 2 w_lo_up, Nat.cast_ofNat,
                  sval_natSub hT_ge, sval_natAdd, sval_natMul 2 Tf, Nat.cast_ofNat] at h2
              have hf1 : 0 ≤ 2 * sval (b0f : ℤ) + sval (W362_DN : ℤ) - 2 * sval (w_lo_up : ℤ) := by
                  have := sval_le (Int.ofNat_le.mpr hb_ge)
                  rw [sval_natAdd, sval_natMul 2 b0f, sval_natMul 2 w_lo_up, Nat.cast_ofNat] at this; linarith only [this]
              have hf2 : 0 ≤ 2 * T - sval (W362_UP : ℤ) - sval (w_lo_up : ℤ) := by
                  have := sval_le (Int.ofNat_le.mpr hT_ge)
                  rw [sval_natAdd, sval_natMul 2 Tf, Nat.cast_ofNat] at this; linarith only [this]
              have hf1' : 2 * sval (b0f : ℤ) + sval (W362_DN : ℤ) - 2 * sval (w_lo_up : ℤ) ≤ 2 * b + 0.362 - sL - sR := by
                  linarith only [hb0_r, hW_dn, hsL_w, hsR_w]
              have hf2' : 2 * T - sval (W362_UP : ℤ) - sval (w_lo_up : ℤ) ≤ 2 * T - 0.362 + sR - sL := by
                  linarith only [hW_up, hsL_w, hsR_nn]
              have hprod := mul_le_mul hf1' hf2' hf2 (hf1.trans hf1')
              have hid : (T - r) ^ 2 - (vh - T) ^ 2 = (2 * b + 0.362 - sL - sR) * (2 * T - 0.362 + sR - sL) := by
                  dsimp only [sL, sR, vh]; ring
              linarith only [h1, h2, hprod, hid]
          have hexp : exp (-(((T - r) ^ 2 - (vh - T) ^ 2) / 2)) ≤ sval (nexpNegUp E_dn : ℤ) :=
              (exp_le_exp.mpr (by linarith only [hE_le])).trans (le_nexpNegUp E_dn)
          have hcmp : 8000 * (-r) * exp (-(((T - r) ^ 2 - (vh - T) ^ 2) / 2)) ≤ vh := by
              have h1 : 8000 * (-r) * exp (-(((T - r) ^ 2 - (vh - T) ^ 2) / 2)) ≤
                      sval (Nat.mul 8000 b1f : ℤ) * sval (nexpNegUp E_dn : ℤ) := by
                  rw [sval_natMul 8000 b1f, Nat.cast_ofNat]
                  exact mul_le_mul (by linarith only [hnr_le]) hexp (exp_pos _).le (mul_nonneg (by norm_num) (sval_nat_nonneg b1f))
              exact h1.trans ((le_nmulUp _ _).trans ((sval_le (Int.ofNat_le.mpr h8000_le)).trans hvh_ge))
          have hmul := mul_le_mul_of_nonneg_right hcmp (exp_pos (-((vh - T) ^ 2 / 2))).le
          have hcomb : exp (-(((T - r) ^ 2 - (vh - T) ^ 2) / 2)) * exp (-((vh - T) ^ 2 / 2)) =
                  exp (-((T - r) ^ 2 / 2)) := by rw [← exp_add]; exact congrArg exp (by ring)
          have hstep : 8000 * ((-r) * exp (-((T - r) ^ 2 / 2))) ≤ vh * exp (-((vh - T) ^ 2 / 2)) := by
              calc 8000 * ((-r) * exp (-((T - r) ^ 2 / 2)))
                      = 8000 * (-r) * exp (-(((T - r) ^ 2 - (vh - T) ^ 2) / 2)) * exp (-((vh - T) ^ 2 / 2)) := by
                          rw [mul_assoc, mul_assoc, hcomb]
                  _ ≤ vh * exp (-((vh - T) ^ 2 / 2)) := hmul
          have hmn := mul_le_mul_of_nonneg_right h8000 (mul_nonneg hnr_pos.le (exp_pos (-((T - r) ^ 2 / 2))).le)
          nlinarith only [hmn, hstep, hn]
        · rw [hmode, if_pos rfl] at hsign
          obtain ⟨hT_ok, hsign⟩ := bool_and_not_false hsign
          simp only [Bool.not_eq_false'] at hT_ok
          have h2T_ge : W362_UP ≤ Nat.mul 2 Tf := Nat.ble_eq.mp hT_ok
          set term1_dn := nmulDn (Nat.add (Nat.mul 2 b1f) W362_DN) (Nat.sub (Nat.mul 2 Tf) W362_UP)
          set term2_up := nmulUp (Nat.sub (Nat.mul 2 b1f) C157_DN) (Nat.sub (Nat.mul 2 b1f) C157_DN)
          set pen_up := if Nat.blt b0f (Nat.add Tf C157_UP) then
              Nat.mul 2 (nmulUp w_lo_up (Nat.sub (Nat.add Tf C157_UP) b0f)) else 0
          set pos2E := Nat.add term1_dn C1932_SQ_DN
          set neg2E := Nat.add term2_up pen_up
          set E_inst := ((T - r) ^ 2 - (vh - T) ^ 2 - ((u - r - 1.57) ^ 2 - (1.57 + 0.362) ^ 2)) / 2
          have h2E : sval (pos2E : ℤ) - sval (neg2E : ℤ) ≤ 2 * E_inst := by
              have hid1 : 2 * E_inst =
                      ((2 * sval (b1f : ℤ) + 0.362) * (2 * T - 0.362) - (2 * sval (b1f : ℤ) - 1.57) ^ 2 + (1.57 + 0.362) ^ 2) +
                      (sval (b1f : ℤ) - b) * (4 * (b + sval (b1f : ℤ)) - 4 * T - 5.556) +
                      sR * (6 * b - 2 * sL - 2 * sR - 2 * T - 2.416) +
                      2 * sL * (b - T - 1.57) := by
                  dsimp only [E_inst, sL, sR, vh]; ring
              have hterm_b : 0 ≤ (sval (b1f : ℤ) - b) * (4 * (b + sval (b1f : ℤ)) - 4 * T - 5.556) :=
                  mul_nonneg (sub_nonneg.mpr hb1_r) (by linarith only [hb0_256, hb0_r, hb1_r, hT_2])
              have hterm_sR : 0 ≤ sR * (6 * b - 2 * sL - 2 * sR - 2 * T - 2.416) :=
                  mul_nonneg hsR_nn (by linarith only [hb0_256, hb0_r, hsL_362, hsR_362, hT_2])
              have ht1 : sval (term1_dn : ℤ) ≤ (2 * sval (b1f : ℤ) + 0.362) * (2 * T - 0.362) := by
                  have h := nmulDn_le (Nat.add (Nat.mul 2 b1f) W362_DN) (Nat.sub (Nat.mul 2 Tf) W362_UP)
                  rw [sval_natAdd, sval_natMul 2 b1f, Nat.cast_ofNat, sval_natSub h2T_ge, sval_natMul 2 Tf, Nat.cast_ofNat] at h
                  have hf2 : 0 ≤ 2 * T - sval (W362_UP : ℤ) := by
                      have := sval_le (Int.ofNat_le.mpr h2T_ge); rw [sval_natMul 2 Tf, Nat.cast_ofNat] at this; linarith only [this]
                  exact h.trans (mul_le_mul (by linarith only [hW_dn]) (by linarith only [hW_up]) hf2 (by linarith only [hb0_256, hb0_r, hb1_r]))
              have ht2 : (2 * sval (b1f : ℤ) - 1.57) ^ 2 ≤ sval (term2_up : ℤ) := by
                  have hf : 2 * sval (b1f : ℤ) - 1.57 ≤ sval (Nat.sub (Nat.mul 2 b1f) C157_DN : ℤ) := by
                      rw [sval_natSub h157_le, sval_natMul 2 b1f, Nat.cast_ofNat]; linarith only [h157_dn]
                  rw [sq]
                  exact (mul_le_mul hf hf (by linarith only [hb0_256, hb0_r, hb1_r]) (sval_nat_nonneg _)).trans (le_nmulUp _ _)
              have hpen : -sval (pen_up : ℤ) ≤ 2 * sL * (b - T - 1.57) := by
                  dsimp only [pen_up]
                  split_ifs with hlt
                  · have hle : b0f ≤ Nat.add Tf C157_UP := by
                        have := Nat.blt_eq.mp hlt; omega
                    have h1 : T + 1.57 - b ≤ sval (Nat.sub (Nat.add Tf C157_UP) b0f : ℤ) := by
                        rw [sval_natSub hle, sval_natAdd]; linarith only [h157_up, hb0_r]
                    have h2 : sL * (T + 1.57 - b) ≤ sval (nmulUp w_lo_up (Nat.sub (Nat.add Tf C157_UP) b0f) : ℤ) := by
                        rcases le_total 0 (T + 1.57 - b) with hp | hp
                        · exact (mul_le_mul hsL_w h1 hp (sval_nat_nonneg _)).trans (le_nmulUp _ _)
                        · exact (mul_nonpos_of_nonneg_of_nonpos hsL_nn hp).trans (sval_nat_nonneg _)
                    rw [sval_natMul, Nat.cast_ofNat]; linarith only [h2]
                  · rw [sval_natZero]
                    have hge : Nat.add Tf C157_UP ≤ b0f := by
                        by_contra hc; exact hlt (Nat.blt_eq.mpr (by omega))
                    have : T + 1.57 ≤ b := by
                        have := sval_le (Int.ofNat_le.mpr hge); rw [sval_natAdd] at this
                        linarith only [this, h157_up, hb0_r]
                    have : 0 ≤ 2 * sL * (b - T - 1.57) := mul_nonneg (by linarith only [hsL_nn]) (by linarith only [this])
                    linarith only [this]
              have hpos_eq : sval (pos2E : ℤ) = sval (term1_dn : ℤ) + sval (C1932_SQ_DN : ℤ) := sval_natAdd _ _
              have hneg_eq : sval (neg2E : ℤ) = sval (term2_up : ℤ) + sval (pen_up : ℤ) := sval_natAdd _ _
              linarith only [hid1, hterm_b, hterm_sR, ht1, ht2, hpen, h1932, hpos_eq, hneg_eq]
          have hcmp : (-r) * exp (-E_inst) ≤ vh := by
              by_cases hpn : Nat.ble neg2E pos2E = true
              · rw [if_pos hpn] at hsign
                have hle : neg2E ≤ pos2E := Nat.ble_eq.mp hpn
                have hcheck : nmulUp b1f (nexpNegUp (Nat.div (Nat.sub pos2E neg2E) 2)) ≤ vh_lo :=
                    Nat.ble_eq.mp hsign
                have hE_dn : sval (Nat.div (Nat.sub pos2E neg2E) 2 : ℤ) ≤ E_inst := by
                    have h1 := sval_natDiv_le (Nat.sub pos2E neg2E) 2 (by norm_num)
                    rw [Nat.cast_ofNat, sval_natSub hle] at h1; linarith only [h1, h2E]
                have hexp : exp (-E_inst) ≤ sval (nexpNegUp (Nat.div (Nat.sub pos2E neg2E) 2) : ℤ) :=
                    (exp_le_exp.mpr (by linarith only [hE_dn])).trans (le_nexpNegUp _)
                exact (mul_le_mul hnr_le hexp (exp_pos _).le (sval_nat_nonneg b1f)).trans
                    ((le_nmulUp _ _).trans ((sval_le (Int.ofNat_le.mpr hcheck)).trans hvh_ge))
              · rw [if_neg hpn] at hsign
                have hlt : pos2E ≤ neg2E := by
                    by_contra hc; exact hpn (Nat.ble_eq.mpr (by omega))
                have hcheck : b1f ≤ nmulDn vh_lo (nexpNegDn (cdiv (Nat.sub neg2E pos2E) 2)) :=
                    Nat.ble_eq.mp hsign
                have hnegE_up : -E_inst ≤ sval (cdiv (Nat.sub neg2E pos2E) 2 : ℤ) := by
                    have h1 := le_sval_cdiv (Nat.sub neg2E pos2E) 2 (by norm_num)
                    rw [Nat.cast_ofNat, sval_natSub hlt] at h1; linarith only [h1, h2E]
                have hexp : sval (nexpNegDn (cdiv (Nat.sub neg2E pos2E) 2) : ℤ) ≤ exp E_inst :=
                    (nexpNegDn_le _).trans (exp_le_exp.mpr (by linarith only [hnegE_up]))
                have h1 : -r ≤ vh * exp E_inst :=
                    hnr_le.trans ((sval_le (Int.ofNat_le.mpr hcheck)).trans
                        ((nmulDn_le _ _).trans (mul_le_mul hvh_ge hexp (sval_nat_nonneg _) hvh_pos.le)))
                have h2 := mul_le_mul_of_nonneg_right h1 (exp_pos (-E_inst)).le
                rw [mul_assoc, ← exp_add, add_neg_cancel, exp_zero, mul_one] at h2
                exact h2
          have hcomb : oddsLimit (u - r) * exp (-((T - r) ^ 2 / 2)) =
                  exp (-E_inst) * exp (-((vh - T) ^ 2 / 2)) := by
              unfold oddsLimit; rw [← exp_add, ← exp_add]
              exact congrArg exp (by dsimp only [E_inst]; ring)
          have hstep : oddsLimit (u - r) * ((-r) * exp (-((T - r) ^ 2 / 2))) ≤
                  vh * exp (-((vh - T) ^ 2 / 2)) := by
              have h1 := mul_le_mul_of_nonneg_right hcmp (exp_pos (-((vh - T) ^ 2 / 2))).le
              calc oddsLimit (u - r) * ((-r) * exp (-((T - r) ^ 2 / 2)))
                      = (-r) * (oddsLimit (u - r) * exp (-((T - r) ^ 2 / 2))) := by ring
                  _ = (-r) * exp (-E_inst) * exp (-((vh - T) ^ 2 / 2)) := by rw [hcomb]; ring
                  _ ≤ vh * exp (-((vh - T) ^ 2 / 2)) := h1
          have hmn := mul_le_mul_of_nonneg_right hz.small (mul_nonneg hnr_pos.le (exp_pos (-((T - r) ^ 2 / 2))).le)
          nlinarith only [hmn, hstep, hn]
    intro x hx z hz'
    have hleft := neg_mul_exp_mono hT_nn hx.2 hr_le_neg1
    have hright := pos_mul_exp_anti hu_pos huT_ge1 hz'.1 (hz'.2.trans hv_le_vh)
    have hphi_l : phi (T - x) = phi 0 * exp (-((T - x) ^ 2 / 2)) := phi_exp (T - x)
    have hphi_z : phi (T - z) = phi 0 * exp (-((z - T) ^ 2 / 2)) := by
        rw [phi_exp (T - z)]
        exact congrArg (phi 0 * ·) (congrArg exp (by ring))
    have h1 : m * ((-x) * exp (-((T - x) ^ 2 / 2))) ≤ n * (z * exp (-((z - T) ^ 2 / 2))) :=
        (mul_le_mul_of_nonneg_left hleft hm.le).trans
            (hmain.trans (mul_le_mul_of_nonneg_left hright hn.le))
    have h2 := mul_le_mul_of_nonneg_left h1 (phi_pos 0).le
    rw [hphi_l, hphi_z]
    linarith only [h2]

private theorem acrossCell_of_box {b0 b1 T256 t0q : ℕ} {useOdds : Bool} {nstepPow : ℕ}
        {m n l r u v b : ℝ} (hm : 0 < m) (hn : 0 < n) (hz : Zone m n l r u v)
        (h8000 : m ≤ 8000 * n) (hbl : -b ∈ Icc l r) (hbr : b ∈ Icc u v)
        (hb0 : (b0 : ℝ) / 256 ≤ b) (hb1 : b ≤ (b1 : ℝ) / 256)
        (hchk : checkBox b0 b1 T256 t0q useOdds nstepPow = true) :
        AcrossCell m n l r u v b := by
    unfold checkBox at hchk
    obtain ⟨hguards, hchk⟩ := bool_and_not_false hchk
    simp only [Bool.or_eq_false_iff, Bool.not_eq_false'] at hguards
    have hb0_ge : 656 ≤ b0 := Nat.ble_eq.mp hguards.1.1.1.1
    have hb0_le_b1 : b0 ≤ b1 := Nat.ble_eq.mp hguards.1.1.1.2
    have hb1_le : b1 ≤ 1280 := Nat.ble_eq.mp hguards.1.1.2
    have ht0_pos : 0 < t0q := by
        have : ¬(t0q ≤ 0) := fun hc => by simp [Nat.ble_eq.mpr hc] at hguards
        omega
    have hsp_le : nstepPow ≤ 8 := Nat.ble_eq.mp hguards.2
    dsimp only at hchk
    set b0f := Nat.mul b0 4194304
    set b1f := Nat.mul b1 4194304
    set Tf := Nat.mul T256 4194304
    set t0f := Nat.mul t0q 268435456
    set w_lo_up := min W362_UP (Nat.sub (Nat.mul 2 b1f) C5125)
    obtain ⟨hw_lt, hchk⟩ := bool_and_not_false hchk
    have hw_le_b0 : w_lo_up < b0f := by
        by_contra hc; exact (Bool.eq_false_iff.mp hw_lt) (Nat.ble_eq.mpr (by omega))
    set L0 := Nat.sub b0f w_lo_up
    set L1 := Nat.sub b1f w_lo_up
    set H0 := Nat.add b0f W362_DN
    set H1 := Nat.add b1f W362_UP
    obtain ⟨hL_ok, hchk⟩ := bool_and_not_false hchk
    simp only [Bool.or_eq_false_iff, Bool.not_eq_false'] at hL_ok
    have hL0_ge1 : N1 ≤ L0 := Nat.ble_eq.mp hL_ok.1.1.1
    have hT_lt_L0 : Tf < L0 := by
        by_contra hc; exact (Bool.eq_false_iff.mp hL_ok.1.1.2) (Nat.ble_eq.mpr (by omega))
    have hLT_ge1 : N1 ≤ nmulDn L0 (Nat.sub L0 Tf) := Nat.ble_eq.mp hL_ok.1.2
    have hT_le2 : Tf ≤ Nat.mul 2 N1 := Nat.ble_eq.mp hL_ok.2
    set diff_sq_up := nmulUp (Nat.add W362_UP w_lo_up) (Nat.sub (Nat.add (Nat.mul 2 b1f) W362_UP) w_lo_up)
    set b0_2_dn := nmulDn b0f b0f
    obtain ⟨hdiff_ok, hchk⟩ := bool_and_not_false hchk
    simp only [Bool.not_eq_false'] at hdiff_ok
    have ht0_cond : Nat.add t0f (cdiv diff_sq_up 2) ≤ b0_2_dn := Nat.ble_eq.mp hdiff_ok
    obtain ⟨hvh_ok, hchk⟩ := bool_and_not_false hchk
    have hw_lt_b0W : w_lo_up < Nat.add b0f W362_DN := by
        by_contra hc; exact (Bool.eq_false_iff.mp hvh_ok) (Nat.ble_eq.mpr (by omega))
    set vh_lo := Nat.sub (Nat.add b0f W362_DN) w_lo_up
    obtain ⟨hsign_not_false, hchk⟩ := bool_and_not_false hchk
    simp only [Bool.not_eq_false'] at hsign_not_false
    set b0_2_up := nmulUp b0f b0f
    set b0_4_dn := nmulDn b0_2_dn b0_2_dn
    set b0H_up := Nat.add b0f W362_UP
    set b0H2_up := nmulUp b0H_up b0H_up
    set t0_2_up := nmulUp t0f t0f
    set c_neg := Nat.add (Nat.add (cdiv (Nat.mul 3 b0_2_up) 2) (cdiv (nmulUp b0_2_up b0H2_up) 2)) (cdiv t0_2_up 2)
    obtain ⟨hc_ok, hchk⟩ := bool_and_not_false hchk
    have hc_gt : c_neg < b0_4_dn := by
        by_contra hc; exact (Bool.eq_false_iff.mp hc_ok) (Nat.ble_eq.mpr (by omega))
    set c_dn := Nat.sub b0_4_dn c_neg
    set b1_2_up := nmulUp b1f b1f
    set d_pos := Nat.add b1_2_up (Nat.div N1 2)
    set d_neg := Nat.add (Nat.add (nmulDn W362_DN b1f) (Nat.div (nmulDn W362_DN W362_DN) 2)) t0f
    set d0_pos := Nat.add b0_2_dn (Nat.div N1 2)
    set d0_neg := Nat.add (Nat.add (nmulUp W362_UP b0f) (cdiv (nmulUp W362_UP W362_UP) 2)) t0f
    obtain ⟨hd_ok, hchk⟩ := bool_and_not_false hchk
    simp only [Bool.or_eq_false_iff] at hd_ok
    have hd_gt : d_neg < d_pos := by
        by_contra hc; exact (Bool.eq_false_iff.mp hd_ok.1) (Nat.ble_eq.mpr (by omega))
    have hd0_gt : d0_neg < d0_pos := by
        by_contra hc; exact (Bool.eq_false_iff.mp hd_ok.2) (Nat.ble_eq.mpr (by omega))
    set d_up := Nat.sub d_pos d_neg
    -- Real-valued coordinates and basic bounds
    have hb0f_eq : sval (b0f : ℤ) = (b0 : ℝ) / 256 := by
        unfold b0f sval; change ((b0 * 4194304 : ℕ) : ℝ) / _ = _; push_cast; ring
    have hb1f_eq : sval (b1f : ℤ) = (b1 : ℝ) / 256 := by
        unfold b1f sval; change ((b1 * 4194304 : ℕ) : ℝ) / _ = _; push_cast; ring
    have hb0_256 : (2.5625 : ℝ) ≤ sval (b0f : ℤ) := by
        rw [hb0f_eq]; have : (656 : ℝ) ≤ (b0 : ℝ) := by exact_mod_cast hb0_ge
        linarith only [this]
    have hb0_r : sval (b0f : ℤ) ≤ b := hb0f_eq.symm ▸ hb0
    have hb1_r : b ≤ sval (b1f : ℤ) := hb1f_eq.symm ▸ hb1
    have hW_dn : sval (W362_DN : ℤ) ≤ (0.362 : ℝ) := by unfold sval W362_DN; norm_num
    have hW_up : (0.362 : ℝ) ≤ sval (W362_UP : ℤ) := by unfold sval W362_UP; norm_num
    have h5125 : sval (C5125 : ℤ) = 5.125 := by unfold sval C5125; norm_num
    have h157_dn : sval (C157_DN : ℤ) ≤ 1.57 := by unfold sval C157_DN; norm_num
    have h157_up : (1.57 : ℝ) ≤ sval (C157_UP : ℤ) := by unfold sval C157_UP; norm_num
    have h1932 : sval (C1932_SQ_DN : ℤ) ≤ (1.57 + 0.362) ^ 2 := by unfold sval C1932_SQ_DN; norm_num
    have h5125_le : C5125 ≤ Nat.mul 2 b1f := by
        change 5502926848 ≤ 2 * (b1 * 4194304); omega
    have hw_eq : sval (w_lo_up : ℤ) = min (sval (W362_UP : ℤ)) (2 * sval (b1f : ℤ) - 5.125) := by
        dsimp only [w_lo_up]
        rcases le_total W362_UP (Nat.sub (Nat.mul 2 b1f) C5125) with h | h
        · rw [min_eq_left h]
          have h' := sval_le (Int.ofNat_le.mpr h)
          rw [sval_natSub h5125_le, sval_natMul, Nat.cast_ofNat, h5125] at h'
          exact (min_eq_left h').symm
        · rw [min_eq_right h]
          have h' := sval_le (Int.ofNat_le.mpr h)
          rw [sval_natSub h5125_le, sval_natMul, Nat.cast_ofNat, h5125] at h' ⊢
          exact (min_eq_right h').symm
    -- Offsets sL = b + r and sR = b - u
    set sL := b + r
    set sR := b - u
    have hsL_nn : 0 ≤ sL := by linarith only [hbl.2]
    have hsR_nn : 0 ≤ sR := by linarith only [hbr.1]
    have hsL_362 : sL ≤ 0.362 := by linarith only [hbl.1, hz.left]
    have hsR_362 : sR ≤ 0.362 := by linarith only [hbr.2, hz.right]
    have hsLR_gap : sL + sR ≤ 2 * b - 5.125 := by linarith only [hz.gap]
    have hsL_w : sL ≤ sval (w_lo_up : ℤ) := by
        rw [hw_eq]; exact le_min (hsL_362.trans hW_up) (by linarith only [hsLR_gap, hsR_nn, hb1_r])
    have hsR_w : sR ≤ sval (w_lo_up : ℤ) := by
        rw [hw_eq]; exact le_min (hsR_362.trans hW_up) (by linarith only [hsLR_gap, hsL_nn, hb1_r])
    -- Instantiate witnesses
    set T := sval (Tf : ℤ)
    set t0 := sval (t0f : ℤ)
    set L := b - sval (w_lo_up : ℤ)
    set H := b + 0.362
    set c := cFun t0 b
    set d := dFun t0 b
    have hL0_le : sval (L0 : ℤ) ≤ L := by
        rw [sval_natSub hw_le_b0.le]; linarith only [hb0_r]
    have hL_le1 : L ≤ sval (L1 : ℤ) := by
        have hw_le_b1 : w_lo_up ≤ b1f := hw_le_b0.le.trans (Nat.mul_le_mul_right _ hb0_le_b1)
        rw [sval_natSub hw_le_b1]; linarith only [hb1_r]
    have hH0_le : sval (H0 : ℤ) ≤ H := by
        dsimp only [H]; rw [sval_natAdd]; linarith only [hb0_r, hW_dn]
    have hH_le1 : H ≤ sval (H1 : ℤ) := by
        dsimp only [H]; rw [sval_natAdd]; linarith only [hb1_r, hW_up]
    have hL0_1 : (1 : ℝ) ≤ sval (L0 : ℤ) := by
        rw [← sval_N1]; exact sval_le (Int.ofNat_le.mpr hL0_ge1)
    have hT_nn : 0 ≤ T := sval_nat_nonneg Tf
    have hT_2 : T ≤ 2 := by
        have h := sval_le (Int.ofNat_le.mpr hT_le2)
        rw [sval_natMul 2 N1, sval_N1] at h; norm_num at h; exact h
    have hL_nn : 0 ≤ L := by linarith only [hL0_1, hL0_le]
    have hL_leH : L ≤ H := by dsimp only [L, H]; linarith only [sval_nat_nonneg w_lo_up]
    -- Positivity & bounds on c and d
    have hc_dn_le : sval (c_dn : ℤ) ≤ c := by
        have hc0 : sval (c_dn : ℤ) ≤ cFun t0 (sval (b0f : ℤ)) := by
            rw [sval_natSub hc_gt.le]
            have h4 : sval (b0_4_dn : ℤ) ≤ sval (b0f : ℤ) ^ 4 := by
                have h2 : sval (b0_2_dn : ℤ) ≤ sval (b0f : ℤ) ^ 2 := by rw [sq]; exact nmulDn_le _ _
                calc sval (b0_4_dn : ℤ) ≤ sval (b0_2_dn : ℤ) * sval (b0_2_dn : ℤ) := nmulDn_le _ _
                    _ ≤ sval (b0f : ℤ) ^ 2 * sval (b0f : ℤ) ^ 2 := mul_le_mul h2 h2 (sval_nat_nonneg _) (sq_nonneg _)
                    _ = sval (b0f : ℤ) ^ 4 := by ring
            have h2u : sval (b0f : ℤ) ^ 2 ≤ sval (b0_2_up : ℤ) := by rw [sq]; exact le_nmulUp _ _
            have h15 : 1.5 * sval (b0f : ℤ) ^ 2 ≤ sval (cdiv (Nat.mul 3 b0_2_up) 2 : ℤ) := by
                have h := le_sval_cdiv (Nat.mul 3 b0_2_up) 2 (by norm_num)
                rw [sval_natMul, Nat.cast_ofNat, Nat.cast_ofNat] at h; linarith only [h, h2u]
            have hb0H : sval (b0f : ℤ) + 0.362 ≤ sval (b0H_up : ℤ) := by rw [sval_natAdd]; linarith only [hW_up]
            have hb0H2 : (sval (b0f : ℤ) + 0.362) ^ 2 ≤ sval (b0H2_up : ℤ) := by
                rw [sq]; exact (mul_le_mul hb0H hb0H (by linarith only [hb0_256]) (sval_nat_nonneg _)).trans (le_nmulUp _ _)
            have h05H : 0.5 * sval (b0f : ℤ) ^ 2 * (sval (b0f : ℤ) + 0.362) ^ 2 ≤
                    sval (cdiv (nmulUp b0_2_up b0H2_up) 2 : ℤ) := by
                have h := le_sval_cdiv (nmulUp b0_2_up b0H2_up) 2 (by norm_num)
                rw [Nat.cast_ofNat] at h
                have hm := (mul_le_mul h2u hb0H2 (sq_nonneg _) (sval_nat_nonneg _)).trans (le_nmulUp _ _)
                linarith only [h, hm]
            have ht02 : 0.5 * t0 ^ 2 ≤ sval (cdiv t0_2_up 2 : ℤ) := by
                have h := le_sval_cdiv t0_2_up 2 (by norm_num); rw [Nat.cast_ofNat] at h
                have hm : t0 ^ 2 ≤ sval (t0_2_up : ℤ) := by rw [sq]; exact le_nmulUp _ _
                linarith only [h, hm]
            have hcn : sval (c_neg : ℤ) = sval (cdiv (Nat.mul 3 b0_2_up) 2 : ℤ) +
                    sval (cdiv (nmulUp b0_2_up b0H2_up) 2 : ℤ) + sval (cdiv t0_2_up 2 : ℤ) := by
                simp only [c_neg, sval_natAdd]
            unfold cFun; linarith only [h4, h15, h05H, ht02, hcn]
        exact hc0.trans (cFun_mono hb0_256 hb0_r)
    have hc_pos : 0 < c := (sval_nat_pos (Nat.sub_pos_of_lt hc_gt)).trans_le hc_dn_le
    have hd_pos : 0 < d := by
        have h0 : sval (Nat.sub d0_pos d0_neg : ℤ) ≤ dFun t0 (sval (b0f : ℤ)) := by
            rw [sval_natSub hd0_gt.le]
            have h2d : sval (b0_2_dn : ℤ) ≤ sval (b0f : ℤ) ^ 2 := by rw [sq]; exact nmulDn_le _ _
            have hhalf : sval (Nat.div N1 2 : ℤ) = 0.5 := by
                have h : Nat.div N1 2 = 536870912 := by decide
                rw [h]; unfold sval; norm_num
            have hW1 : 0.362 * sval (b0f : ℤ) ≤ sval (nmulUp W362_UP b0f : ℤ) :=
                (mul_le_mul_of_nonneg_right hW_up (sval_nat_nonneg b0f)).trans (le_nmulUp _ _)
            have hW2 : 0.5 * 0.362 ^ 2 ≤ sval (cdiv (nmulUp W362_UP W362_UP) 2 : ℤ) := by
                have h := le_sval_cdiv (nmulUp W362_UP W362_UP) 2 (by norm_num); rw [Nat.cast_ofNat] at h
                have hm : (0.362 : ℝ) ^ 2 ≤ sval (nmulUp W362_UP W362_UP : ℤ) := by
                    rw [sq]; exact (mul_le_mul hW_up hW_up (by norm_num) (sval_nat_nonneg _)).trans (le_nmulUp _ _)
                linarith only [h, hm]
            have hp : sval (d0_pos : ℤ) = sval (b0_2_dn : ℤ) + 0.5 := by simp only [d0_pos, sval_natAdd, hhalf]
            have hn : sval (d0_neg : ℤ) = sval (nmulUp W362_UP b0f : ℤ) +
                sval (cdiv (nmulUp W362_UP W362_UP) 2 : ℤ) + t0 := by dsimp only [t0]; simp only [d0_neg, sval_natAdd]
            unfold dFun; linarith only [h2d, hW1, hW2, hp, hn]
        exact (sval_nat_pos (Nat.sub_pos_of_lt hd0_gt)).trans_le (h0.trans (dFun_mono hb0_256 hb0_r))
    have hd_le_up : d ≤ sval (d_up : ℤ) := by
        have h1 : dFun t0 (sval (b1f : ℤ)) ≤ sval (d_up : ℤ) := by
            rw [sval_natSub hd_gt.le]
            have h2u : sval (b1f : ℤ) ^ 2 ≤ sval (b1_2_up : ℤ) := by rw [sq]; exact le_nmulUp _ _
            have hhalf : sval (Nat.div N1 2 : ℤ) = 0.5 := by
                have h : Nat.div N1 2 = 536870912 := by decide
                rw [h]; unfold sval; norm_num
            have hW1 : sval (nmulDn W362_DN b1f : ℤ) ≤ 0.362 * sval (b1f : ℤ) :=
                (nmulDn_le _ _).trans (mul_le_mul_of_nonneg_right hW_dn (sval_nat_nonneg b1f))
            have hW2 : sval (Nat.div (nmulDn W362_DN W362_DN) 2 : ℤ) ≤ 0.5 * 0.362 ^ 2 := by
                have h := sval_natDiv_le (nmulDn W362_DN W362_DN) 2 (by norm_num); rw [Nat.cast_ofNat] at h
                have hm : sval (nmulDn W362_DN W362_DN : ℤ) ≤ (0.362 : ℝ) ^ 2 := by
                    rw [sq]; exact (nmulDn_le _ _).trans (mul_le_mul hW_dn hW_dn (sval_nat_nonneg _) (by norm_num))
                linarith only [h, hm]
            have hp : sval (d_pos : ℤ) = sval (b1_2_up : ℤ) + 0.5 := by simp only [d_pos, sval_natAdd, hhalf]
            have hn : sval (d_neg : ℤ) = sval (nmulDn W362_DN b1f : ℤ) +
                sval (Nat.div (nmulDn W362_DN W362_DN) 2 : ℤ) + t0 := by dsimp only [t0]; simp only [d_neg, sval_natAdd]
            unfold dFun; linarith only [h2u, hW1, hW2, hp, hn]
        exact (dFun_mono (hb0_256.trans hb0_r) hb1_r).trans h1
    refine ⟨T, L, H, c, d, hc_pos, hd_pos, ?_, ?_, ?_, ?_⟩
    · -- 1. SignCell m n l r u v T
      have hr_le_neg1 : r ≤ -1 := by linarith only [hL0_1, hL0_le, hsL_w]
      have hu_ge_L0 : sval (L0 : ℤ) ≤ u := by linarith only [hL0_le, hsR_w]
      have hu_pos : 0 < u := by linarith only [hL0_1, hu_ge_L0]
      have huT_ge1 : 1 ≤ u * (u - T) := by
          have h1 : (1 : ℝ) ≤ sval (nmulDn L0 (Nat.sub L0 Tf) : ℤ) := by
              rw [← sval_N1]; exact sval_le (Int.ofNat_le.mpr hLT_ge1)
          have h2 : sval (nmulDn L0 (Nat.sub L0 Tf) : ℤ) ≤ sval (L0 : ℤ) * (sval (L0 : ℤ) - T) := by
              rw [← sval_natSub hT_lt_L0.le]; exact nmulDn_le _ _
          have h3 : 0 ≤ sval (L0 : ℤ) - T := by
              have := sval_le (Int.ofNat_le.mpr hT_lt_L0.le); linarith only [this]
          nlinarith only [h1, h2, h3, hu_ge_L0, hL0_1]
      have hvh_ge : sval (vh_lo : ℤ) ≤ b + 0.362 - (b - u) := by
          rw [sval_natSub hw_lt_b0W.le, sval_natAdd]; linarith only [hb0_r, hW_dn, hsR_w]
      have h157_le : C157_DN ≤ Nat.mul 2 b1f := by
          change 1685774663 ≤ 2 * (b1 * 4194304); omega
      exact signCell_of_checkSign hm hn hz h8000 hbl hbr hb0_256 hb0_r hb1_r hT_2
          hr_le_neg1 hu_pos huT_ge1 hsL_w hsR_w (Nat.sub_pos_of_lt hw_lt_b0W) hvh_ge h157_le hsign_not_false
    · -- 2. Support squared bounds
      intro x hx
      rcases hx with hx | hx
      · have hx_lo : L ≤ -x := by dsimp only [L]; linarith only [hx.2, hsL_w]
        have hx_hi : -x ≤ H := by dsimp only [H]; linarith only [hx.1, hbl.2, hz.left]
        constructor <;> nlinarith only [hL_nn, hx_lo, hx_hi]
      · have hx_lo : L ≤ x := by dsimp only [L]; linarith only [hx.1, hsR_w]
        have hx_hi : x ≤ H := by dsimp only [H]; linarith only [hx.2, hbr.1, hz.right]
        constructor <;> nlinarith only [hL_nn, hx_lo, hx_hi]
    · -- 3. Moment lower bound
      intro y U hU
      have ht0_ineq : t0 + ((b + 0.362) ^ 2 - L ^ 2) / 2 ≤ b ^ 2 := by
          have h1 : sval (t0f : ℤ) + sval (cdiv diff_sq_up 2 : ℤ) ≤ sval (b0_2_dn : ℤ) := by
              rw [← sval_natAdd]; exact sval_le (Int.ofNat_le.mpr ht0_cond)
          have h2 : sval (b0_2_dn : ℤ) ≤ b ^ 2 := by
              have hb02 : sval (b0_2_dn : ℤ) ≤ sval (b0f : ℤ) ^ 2 := by rw [sq]; exact nmulDn_le _ _
              nlinarith only [hb02, hb0_256, hb0_r]
          have h3 : ((b + 0.362) ^ 2 - L ^ 2) / 2 ≤ sval (cdiv diff_sq_up 2 : ℤ) := by
              have hcd := le_sval_cdiv diff_sq_up 2 (by norm_num); rw [Nat.cast_ofNat] at hcd
              have hfac1 : 0.362 + sval (w_lo_up : ℤ) ≤ sval (Nat.add W362_UP w_lo_up : ℤ) := by
                  rw [sval_natAdd]; linarith only [hW_up]
              have hw_le_2b1W : w_lo_up ≤ Nat.add (Nat.mul 2 b1f) W362_UP :=
                  (min_le_left _ _).trans (Nat.le_add_left _ _)
              have hfac2 : 2 * b + 0.362 - sval (w_lo_up : ℤ) ≤
                      sval (Nat.sub (Nat.add (Nat.mul 2 b1f) W362_UP) w_lo_up : ℤ) := by
                  rw [sval_natSub hw_le_2b1W, sval_natAdd, sval_natMul, Nat.cast_ofNat]
                  linarith only [hb1_r, hW_up]
              have hfac2_nn : 0 ≤ 2 * b + 0.362 - sval (w_lo_up : ℤ) := by
                  have h1' : sval (w_lo_up : ℤ) ≤ sval (W362_UP : ℤ) := sval_le (Int.ofNat_le.mpr (min_le_left _ _))
                  have hW_lt : sval (W362_UP : ℤ) ≤ 0.37 := by unfold sval W362_UP; norm_num
                  linarith only [hb0_256, hb0_r, h1', hW_lt]
              have hprod : (b + 0.362) ^ 2 - L ^ 2 ≤ sval (diff_sq_up : ℤ) := by
                  have hid : (b + 0.362) ^ 2 - L ^ 2 = (0.362 + sval (w_lo_up : ℤ)) * (2 * b + 0.362 - sval (w_lo_up : ℤ)) := by
                      dsimp only [L]; ring
                  rw [hid]
                  exact (mul_le_mul hfac1 hfac2 hfac2_nn (sval_nat_nonneg _)).trans (le_nmulUp _ _)
              linarith only [hcd, hprod]
          linarith only [h1, h2, h3]
      exact moment_ge_tangent hU ht0_ineq
    · -- 4. Positive envelope integral
      exact integral_pos_of_body hsp_le rfl hL0_le hL_le1 hH0_le hH_le1 hc_pos hd_pos hc_dn_le hd_le_up hchk

private theorem acrossCell_of_tree {b0 b1 : ℕ} {tree : CoverTree}
        {m n l r u v b : ℝ} (hm : 0 < m) (hn : 0 < n) (hz : Zone m n l r u v)
        (h8000 : m ≤ 8000 * n) (hbl : -b ∈ Icc l r) (hbr : b ∈ Icc u v)
        (hb0 : (b0 : ℝ) / 256 ≤ b) (hb1 : b ≤ (b1 : ℝ) / 256)
        (hchk : checkTree b0 b1 tree = true) :
        AcrossCell m n l r u v b := by
    induction tree generalizing b0 b1 with
    | leaf T256 t0q useOdds nstepPow =>
        exact acrossCell_of_box hm hn hz h8000 hbl hbr hb0 hb1 hchk
    | split bm lo hi ih_lo ih_hi =>
        simp only [checkTree, Bool.and_eq_true] at hchk
        rcases le_total b ((bm : ℝ) / 256) with hle | hge
        · exact ih_lo hb0 hle hchk.1.2
        · exact ih_hi hge hb1 hchk.2

theorem opposite_cells : Cloud.OppositeCells := by
    intro m n l r u v b hm hn hz h8000 _ hbl hbr
    have hb_lo : (656 : ℝ) / 256 ≤ b := by
        have : 5.125 ≤ 2 * b := by linarith only [hz.gap, hbl.2, hbr.1]
        linarith only [this]
    have hb_hi : b ≤ (1280 : ℝ) / 256 := by
        have : 2 * b ≤ 10 := by linarith only [hz.span, hbl.1, hbr.2]
        linarith only [this]
    exact acrossCell_of_tree hm hn hz h8000 hbl hbr hb_lo hb_hi opposite_cert

end

end Witsenhausen.Anchor.Discharge.OppositeCells

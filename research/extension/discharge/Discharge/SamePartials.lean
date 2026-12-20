import Discharge.Shell
import AnchorSamePrice
import AnchorOuterTest

/-! Discharges all three same-population kernel prefix-integral leaves:
  * `ShapeCells.convexity.kernel.same.partials`
  * `LocationCells.kernel.common.same.partials`
  * `LocationCells.kernel.wide.partials`

Both `Cloud.SameCells.partials` (`c = 0.362, b² = 0.032761, dmin = 5.125, thresh = -0.155`)
and `Cloud.Outer.SameCells.partials` (`c = 0.412, b² = 0.042436, dmin = 7, thresh = -0.12`)
are proved by one parametric theorem over a shifted Gaussian weight
`W(y) = φ(0) exp(c²) exp(-(y - c)² / 2)` using a 30-bit fixed-point checker,
midpoint/trapezoid weight enclosures on the convex tail `y ≥ 3/2`, a local-refinement
32-block `y`-grid on `[0, 8]`, and a 2D binary `CoverTree` verified by `decide +kernel`. -/

open MeasureTheory ProbabilityTheory Real Set Filter Topology

namespace Witsenhausen.Anchor.Discharge.SamePartials

/-! ### Section 1: Pure-`ℕ`/`ℤ` 30-bit fixed-point arithmetic and checker -/

private def N1 : ℕ := 1073741824        -- 2^30
private def CUT32 : ℕ := 34359738368    -- 32 * 2^30
private def Y_CONV : ℕ := 1610612736    -- (3/2) * 2^30
private def Q_STEP : ℕ := 268435456     -- (1/4) * 2^30
private def RAD34 : ℕ := 805306368      -- (3/4) * 2^30

private def cdiv (a d : ℕ) : ℕ := Nat.div (Nat.add a (Nat.sub d 1)) d

private def nmulDn (a b : ℕ) : ℕ := Nat.shiftRight (Nat.mul a b) 30

private def nmulUp (a b : ℕ) : ℕ := cdiv (Nat.mul a b) N1

private def ndivDn (a b : ℕ) : ℕ := Nat.div (Nat.shiftLeft a 30) b

private def ndivUp (a b : ℕ) : ℕ := cdiv (Nat.shiftLeft a 30) b

private def natDist (a b : ℕ) : ℕ :=
    if Nat.ble a b then Nat.sub b a else Nat.sub a b

private def nexpSmallDn (x : ℕ) : ℕ :=
    let x2 := nmulDn x x
    let x3 := nmulUp (nmulUp x x) x
    let x4 := nmulDn x2 x2
    let x5 := nmulUp x3 (nmulUp x x)
    Nat.sub (Nat.add (Nat.add N1 (Nat.div x2 2)) (Nat.div x4 24))
        (Nat.add (Nat.add x (cdiv x3 6)) (cdiv x5 120))

private def nexpSmallUp (x : ℕ) : ℕ :=
    let x2 := nmulUp x x
    let x3 := nmulDn (nmulDn x x) x
    let x4 := nmulUp x2 x2
    let x5 := nmulDn x3 (nmulDn x x)
    let x6 := nmulUp x2 x4
    Nat.sub (Nat.add (Nat.add (Nat.add N1 (cdiv x2 2)) (cdiv x4 24)) (cdiv x6 720))
        (Nat.add (Nat.add x (Nat.div x3 6)) (Nat.div x5 120))

private def nsqDn6 (r : ℕ) : ℕ :=
    let r1 := nmulDn r r
    let r2 := nmulDn r1 r1
    let r3 := nmulDn r2 r2
    let r4 := nmulDn r3 r3
    let r5 := nmulDn r4 r4
    nmulDn r5 r5

private def nsqUp6 (r : ℕ) : ℕ :=
    let r1 := nmulUp r r
    let r2 := nmulUp r1 r1
    let r3 := nmulUp r2 r2
    let r4 := nmulUp r3 r3
    let r5 := nmulUp r4 r4
    nmulUp r5 r5

private def nexpNegDn (x : ℕ) : ℕ :=
    if Nat.ble CUT32 x then 0
    else nsqDn6 (nexpSmallDn (cdiv x 64))

private def nexpNegUp (x : ℕ) : ℕ :=
    if Nat.ble CUT32 x then 1
    else nsqUp6 (nexpSmallUp (Nat.div x 64))

private def logisticDn : ℤ → ℕ
    | Int.ofNat n => ndivDn N1 (Nat.add N1 (nexpNegUp n))
    | Int.negSucc k =>
        let ed := nexpNegDn (Nat.add k 1)
        ndivDn ed (Nat.add N1 ed)

private def logisticUp : ℤ → ℕ
    | Int.ofNat n => min N1 (ndivUp N1 (Nat.add N1 (nexpNegDn n)))
    | Int.negSucc k =>
        let eu := nexpNegUp (Nat.add k 1)
        min N1 (ndivUp eu (Nat.add N1 eu))

private def varDn (uAbs : ℕ) : ℕ :=
    let ed := nexpNegDn uAbs
    let den := nmulUp (Nat.add N1 ed) (Nat.add N1 ed)
    ndivDn ed den

private def dsLo (d0f d1f : ℕ) : ℤ → ℤ
    | Int.ofNat n => Int.ofNat (nmulDn d0f n)
    | Int.negSucc k => -(Int.ofNat (nmulUp d1f (Nat.add k 1)))

private def dsHi (d0f d1f : ℕ) : ℤ → ℤ
    | Int.ofNat n => Int.ofNat (nmulUp d1f n)
    | Int.negSucc k => -(Int.ofNat (nmulDn d0f (Nat.add k 1)))

private def mainPartDn (c2_up y : ℕ) : ℤ :=
    let y2_dn := nmulDn y y
    let y2_up := nmulUp y y
    let y4_up := nmulUp y2_up y2_up
    let t1 := nmulDn y2_dn (Nat.sub N1 c2_up)
    if Nat.ble y4_up t1 then Int.ofNat (Nat.div (Nat.sub t1 y4_up) 2)
    else -(Int.ofNat (cdiv (Nat.sub y4_up t1) 2))

private def scaleMain (x_lo z_hi : ℕ) : ℤ → ℤ
    | Int.ofNat n => Int.ofNat (nmulDn x_lo n)
    | Int.negSucc k => -(Int.ofNat (nmulUp z_hi (Nat.add k 1)))

private def cellIntegralDn (w_dn w_up h : ℕ) : ℤ → ℤ
    | Int.ofNat n => Int.ofNat (nmulDn (nmulDn w_dn h) n)
    | Int.negSucc k => -(Int.ofNat (nmulUp (nmulUp w_up h) (Nat.add k 1)))

private def expGaussDn (y c_dn c_up : ℕ) : ℕ :=
    let d := max (natDist y c_dn) (natDist y c_up)
    nexpNegDn (cdiv (nmulUp d d) 2)

private def expGaussUp (y c_dn c_up : ℕ) : ℕ :=
    let d := if Nat.ble y c_dn then Nat.sub c_dn y
             else if Nat.ble c_up y then Nat.sub y c_up
             else 0
    nexpNegUp (Nat.div (nmulDn d d) 2)

private structure Spec where
    c_dn : ℕ
    c_up : ℕ
    c2_up : ℕ
    b2_up : ℕ
    dmin_dn : ℕ
    pref_dn : ℕ
    pref_up : ℕ
    thresh_up : ℤ

private def weightBounds (P : Spec) (y0 y1 : ℕ) : ℕ × ℕ :=
    if Nat.ble Y_CONV y0 then
        let ym := Nat.shiftRight (Nat.add y0 y1) 1
        let w_dn := nmulDn P.pref_dn (expGaussDn ym P.c_dn P.c_up)
        let e0 := expGaussUp y0 P.c_dn P.c_up
        let e1 := expGaussUp y1 P.c_dn P.c_up
        let w_up := nmulUp P.pref_up (cdiv (Nat.add e0 e1) 2)
        (w_dn, w_up)
    else
        let dist_min :=
            if Nat.ble y1 P.c_dn then Nat.sub P.c_dn y1
            else if Nat.ble P.c_up y0 then Nat.sub y0 P.c_up
            else 0
        let dist_max :=
            max (max (natDist y0 P.c_up) (natDist y1 P.c_dn))
                (max (natDist y0 P.c_dn) (natDist y1 P.c_up))
        let w_dn := nmulDn P.pref_dn (nexpNegDn (cdiv (nmulUp dist_max dist_max) 2))
        let w_up := nmulUp P.pref_up (nexpNegUp (Nat.div (nmulDn dist_min dist_min) 2))
        (w_dn, w_up)

private def paneCellDn (P : Spec) (t0f t1f d0f d1f y0 y1 : ℕ) : ℤ :=
    let s_lo : ℤ := (y0 : ℤ) - (t1f : ℤ)
    let s_hi : ℤ := (y1 : ℤ) - (t0f : ℤ)
    let s_abs : ℕ := max s_lo.natAbs s_hi.natAbs
    let a_hi : ℕ := cdiv (nmulUp P.b2_up (nmulUp s_abs s_abs)) 2
    let u_lo : ℤ := dsLo d0f d1f s_lo - (a_hi : ℤ)
    let u_hi : ℤ := dsHi d0f d1f s_hi + (a_hi : ℤ)
    let x_lo : ℕ := logisticDn u_lo
    let z_hi : ℕ := logisticUp u_hi
    let m_lo : ℤ := min (mainPartDn P.c2_up y0) (mainPartDn P.c2_up y1)
    let term1 : ℤ := scaleMain x_lo z_hi m_lo
    let y02 : ℕ := nmulDn y0 y0
    let term2 : ℤ :=
        if Nat.blt P.b2_up y02 then
            let gl := Nat.div (Nat.sub y02 P.b2_up) 2
            let vl := varDn (max u_lo.natAbs u_hi.natAbs)
            let sf_alt := Nat.sub (Nat.sub d0f P.c_up) (nmulUp P.b2_up s_abs)
            let sf := max P.dmin_dn sf_alt
            let sf2m := Nat.sub (nmulDn sf sf) P.c2_up
            Int.ofNat (nmulDn (nmulDn gl vl) sf2m)
        else 0
    let term3 : ℤ :=
        if Nat.blt y02 P.b2_up then
            -(Int.ofNat (nmulUp z_hi (Nat.mul (Nat.sub P.b2_up y02) 50)))
        else 0
    term1 + term2 + term3

private def cellDelta (P : Spec) (t0f t1f d0f d1f y0 h : ℕ) : ℤ :=
    let y1 := Nat.add y0 h
    let wb := weightBounds P y0 y1
    let p_lo := paneCellDn P t0f t1f d0f d1f y0 y1
    cellIntegralDn wb.1 wb.2 h p_lo

/-- Generic prefix-min fold over `n` cells starting at index `i`. -/
private def foldN (f : ℕ → ℤ) : ℕ → ℕ → ℤ × ℤ → ℤ × ℤ
    | _, 0, st => st
    | i, n + 1, (acc, mn) =>
        let acc' := acc + f i
        foldN f (i + 1) n (acc', min mn acc')

/-- Generic fold over `n` blocks starting at index `k`. -/
private def foldBlocks (blk : ℕ → ℤ × ℤ → ℤ × ℤ) : ℕ → ℕ → ℤ × ℤ → ℤ × ℤ
    | _, 0, st => st
    | k, n + 1, st => foldBlocks blk (k + 1) n (blk k st)

private def blockSubPow (t0f t1f m_sub k : ℕ) : ℕ :=
    let yA := Nat.mul k Q_STEP
    let yB := Nat.mul (Nat.add k 1) Q_STEP
    if Nat.ble yA (Nat.add t1f RAD34) && Nat.ble t0f (Nat.add yB RAD34) then m_sub
    else if Nat.blt k 4 then 1
    else if Nat.blt k 16 then 2
    else 0

private def runBlock (P : Spec) (t0f t1f d0f d1f m_sub k : ℕ) (st : ℤ × ℤ) : ℤ × ℤ :=
    let sp := blockSubPow t0f t1f m_sub k
    let yA := Nat.mul k Q_STEP
    let n := Nat.shiftLeft 1 sp
    let h := Nat.shiftRight Q_STEP sp
    foldN (fun j => cellDelta P t0f t1f d0f d1f (Nat.add yA (Nat.mul j h)) h) 0 n st

private def leInt (a b : ℤ) : Bool := decide (a ≤ b)

private def checkBoxBody (P : Spec) (t0f t1f d0f d1f m_sub : ℕ) : Bool :=
    let res := foldBlocks (runBlock P t0f t1f d0f d1f m_sub) 0 32 (0, 0)
    leInt P.thresh_up res.2

private def checkBox (P : Spec) (t0 t1 d0 d1 m_sub : ℕ) : Bool :=
    if !Nat.ble m_sub 8 then false
    else
        let t0f := Nat.div (Nat.mul t0 N1) 1000
        let t1f := cdiv (Nat.mul t1 N1) 1000
        let d0f := Nat.div (Nat.mul d0 N1) 8
        let d1f := cdiv (Nat.mul d1 N1) 8
        checkBoxBody P t0f t1f d0f d1f m_sub

private inductive CoverTree
    | leaf (m_sub : ℕ)
    | splitT (tm : ℕ) (lo hi : CoverTree)
    | splitD (dm : ℕ) (lo hi : CoverTree)

private def checkTree (P : Spec) (t0 t1 d0 d1 : ℕ) : CoverTree → Bool
    | .leaf m_sub => checkBox P t0 t1 d0 d1 m_sub
    | .splitT tm lo hi =>
        Nat.blt t0 tm && Nat.blt tm t1 &&
        checkTree P t0 tm d0 d1 lo && checkTree P tm t1 d0 d1 hi
    | .splitD dm lo hi =>
        Nat.blt d0 dm && Nat.blt dm d1 &&
        checkTree P t0 t1 d0 dm lo && checkTree P t0 t1 dm d1 hi

private def sameSpec : Spec :=
    { c_dn := 388694540, c_up := 388694541, c2_up := 140707424, b2_up := 35176856,
      dmin_dn := 5502926848, pref_dn := 488338164, pref_up := 488340313, thresh_up := -166429982 }

private def outerSpec : Spec :=
    { c_dn := 442381631, c_up := 442381632, c2_up := 182261233, b2_up := 45565309,
      dmin_dn := 7516192768, pref_dn := 507607347, pref_up := 507609495, thresh_up := -128849018 }

private def outerTree : CoverTree :=
    (.splitT 4052 (.splitT 3016 (.splitT 2498 (.splitT 2239 (.splitT 2109 (.splitT 2044
    (.splitD 68 (.leaf 3) (.leaf 3)) (.splitD 68 (.leaf 3) (.leaf 3))) (.splitT 2174
    (.splitD 68 (.leaf 3) (.leaf 3)) (.splitD 68 (.leaf 3) (.leaf 3)))) (.splitT 2368
    (.splitT 2303 (.splitD 68 (.leaf 3) (.leaf 3)) (.splitD 68 (.leaf 3) (.leaf 3)))
    (.splitT 2433 (.splitD 68 (.leaf 3) (.leaf 2)) (.splitD 68 (.leaf 3) (.leaf 2)))))
    (.splitT 2757 (.splitT 2627 (.splitT 2562 (.splitD 68 (.leaf 3) (.leaf 2)) (.splitD 68
    (.leaf 3) (.leaf 2))) (.splitT 2692 (.splitD 68 (.leaf 3) (.leaf 2)) (.splitD 68
    (.leaf 3) (.leaf 2)))) (.splitT 2886 (.splitT 2821 (.splitD 68 (.leaf 3) (.leaf 2))
    (.splitD 68 (.leaf 3) (.leaf 2))) (.splitT 2951 (.leaf 4) (.leaf 4))))) (.splitT 3534
    (.splitT 3275 (.splitT 3145 (.splitT 3080 (.leaf 4) (.leaf 3)) (.splitT 3210 (.leaf 3)
    (.leaf 3))) (.splitT 3404 (.splitT 3339 (.leaf 2) (.leaf 2)) (.leaf 2))) (.splitT 3793
    (.leaf 2) (.leaf 1)))) (.leaf 1))

private def sameTree : CoverTree :=
    (.splitT 3847 (.splitT 2708 (.splitT 2139 (.splitT 1854 (.splitT 1712 (.splitD 60 (.splitT
    1641 (.splitD 50 (.splitT 1605 (.splitD 45 (.splitT 1587 (.splitD 43 (.leaf 4) (.splitT 1578
    (.splitD 44 (.leaf 5) (.splitT 1574 (.leaf 5) (.leaf 5))) (.splitT 1582 (.leaf 5) (.leaf
    5)))) (.splitT 1596 (.splitD 43 (.leaf 4) (.splitT 1591 (.leaf 5) (.leaf 5))) (.leaf 5)))
    (.splitT 1587 (.splitD 47 (.splitT 1578 (.leaf 5) (.leaf 5)) (.leaf 4)) (.splitD 47 (.splitT
    1596 (.leaf 5) (.leaf 5)) (.leaf 4)))) (.splitD 45 (.splitT 1623 (.splitT 1614 (.leaf 5)
    (.leaf 5)) (.leaf 5)) (.splitT 1623 (.splitD 47 (.leaf 5) (.leaf 4)) (.splitD 47 (.leaf 5)
    (.leaf 4))))) (.splitT 1605 (.splitD 55 (.leaf 4) (.leaf 3)) (.splitD 55 (.leaf 4) (.leaf
    3)))) (.splitD 50 (.splitT 1676 (.splitD 45 (.splitT 1658 (.leaf 5) (.leaf 5)) (.splitT 1658
    (.splitD 47 (.leaf 5) (.leaf 4)) (.splitD 47 (.leaf 4) (.leaf 4)))) (.splitD 45 (.splitT
    1694 (.leaf 4) (.leaf 4)) (.splitT 1694 (.splitD 47 (.leaf 4) (.leaf 4)) (.splitD 47 (.leaf
    4) (.leaf 3))))) (.splitT 1676 (.splitD 55 (.leaf 4) (.leaf 3)) (.splitD 55 (.leaf 4) (.leaf
    3))))) (.splitT 1641 (.splitD 70 (.splitT 1605 (.leaf 3) (.leaf 3)) (.leaf 3)) (.splitD 70
    (.leaf 3) (.leaf 2)))) (.splitD 60 (.splitT 1783 (.splitD 50 (.splitT 1747 (.splitD 45
    (.splitT 1729 (.leaf 4) (.leaf 4)) (.splitT 1729 (.splitD 47 (.leaf 4) (.leaf 3)) (.splitD
    47 (.leaf 4) (.leaf 3)))) (.splitD 45 (.leaf 4) (.splitT 1765 (.leaf 5) (.leaf 5))))
    (.splitT 1747 (.splitD 55 (.leaf 3) (.leaf 2)) (.splitD 55 (.leaf 3) (.leaf 2)))) (.splitD
    50 (.splitT 1818 (.splitD 45 (.leaf 4) (.splitT 1800 (.leaf 5) (.leaf 4))) (.splitD 45
    (.leaf 4) (.splitT 1836 (.leaf 4) (.leaf 4)))) (.splitT 1818 (.leaf 4) (.leaf 4)))) (.splitT
    1783 (.splitD 70 (.leaf 3) (.leaf 2)) (.splitD 70 (.leaf 3) (.leaf 2))))) (.splitT 1996
    (.splitD 60 (.splitT 1925 (.splitD 50 (.splitT 1889 (.splitD 45 (.leaf 4) (.splitT 1871
    (.leaf 4) (.leaf 4))) (.splitD 45 (.leaf 3) (.splitT 1907 (.leaf 4) (.leaf 4)))) (.splitT
    1889 (.leaf 4) (.leaf 4))) (.splitD 50 (.splitT 1960 (.splitD 45 (.leaf 3) (.leaf 4))
    (.splitD 45 (.leaf 3) (.leaf 4))) (.splitT 1960 (.leaf 4) (.leaf 4)))) (.splitT 1925
    (.splitD 70 (.leaf 3) (.leaf 2)) (.splitD 70 (.leaf 3) (.leaf 2)))) (.splitD 60 (.splitT
    2067 (.splitD 50 (.splitT 2031 (.splitD 45 (.leaf 3) (.leaf 4)) (.splitD 45 (.leaf 3) (.leaf
    4))) (.splitT 2031 (.leaf 3) (.leaf 3))) (.splitD 50 (.splitT 2103 (.splitD 45 (.leaf 3)
    (.leaf 4)) (.splitD 45 (.leaf 3) (.leaf 4))) (.splitT 2103 (.leaf 3) (.leaf 3)))) (.splitT
    2067 (.splitD 70 (.leaf 3) (.leaf 2)) (.splitD 70 (.leaf 3) (.leaf 2)))))) (.splitT 2423
    (.splitT 2281 (.splitD 60 (.splitT 2210 (.splitD 50 (.splitT 2174 (.leaf 4) (.leaf 4))
    (.splitT 2174 (.leaf 3) (.leaf 3))) (.splitD 50 (.splitT 2245 (.leaf 4) (.leaf 4)) (.splitT
    2245 (.leaf 3) (.leaf 3)))) (.splitT 2210 (.splitD 70 (.leaf 3) (.leaf 2)) (.splitD 70
    (.leaf 2) (.leaf 2)))) (.splitD 60 (.splitT 2352 (.splitD 50 (.splitT 2316 (.leaf 4) (.leaf
    4)) (.splitT 2316 (.leaf 3) (.leaf 3))) (.splitD 50 (.splitT 2387 (.leaf 4) (.leaf 4))
    (.splitT 2387 (.leaf 3) (.leaf 3)))) (.splitT 2352 (.splitD 70 (.leaf 2) (.leaf 2)) (.splitD
    70 (.leaf 2) (.leaf 2))))) (.splitT 2565 (.splitD 60 (.splitT 2494 (.splitD 50 (.splitT 2458
    (.leaf 3) (.leaf 3)) (.splitT 2458 (.leaf 3) (.leaf 3))) (.splitD 50 (.splitT 2529 (.leaf 3)
    (.leaf 3)) (.leaf 3))) (.splitT 2494 (.leaf 3) (.leaf 3))) (.splitD 60 (.splitT 2636
    (.splitD 50 (.splitT 2600 (.leaf 3) (.leaf 3)) (.leaf 3)) (.splitD 50 (.splitT 2672 (.leaf
    3) (.leaf 3)) (.leaf 3))) (.splitT 2636 (.leaf 3) (.leaf 3)))))) (.splitT 3277 (.splitT 2992
    (.splitT 2850 (.splitD 60 (.splitT 2779 (.splitD 50 (.splitT 2743 (.leaf 3) (.leaf 3))
    (.leaf 3)) (.splitD 50 (.leaf 3) (.leaf 3))) (.splitT 2779 (.leaf 3) (.leaf 3))) (.splitD 60
    (.splitT 2921 (.splitD 50 (.leaf 3) (.leaf 3)) (.splitD 50 (.leaf 3) (.leaf 2))) (.splitT
    2921 (.leaf 3) (.leaf 2)))) (.splitT 3134 (.splitD 60 (.splitT 3063 (.splitD 50 (.leaf 2)
    (.leaf 2)) (.splitD 50 (.leaf 2) (.leaf 2))) (.splitT 3063 (.leaf 2) (.leaf 2))) (.splitD 60
    (.splitT 3205 (.leaf 3) (.leaf 2)) (.leaf 2)))) (.splitT 3562 (.splitT 3419 (.splitD 60
    (.leaf 2) (.leaf 2)) (.leaf 2)) (.leaf 1)))) (.leaf 1))

private theorem outer_cert : checkTree outerSpec 1980 6125 56 80 outerTree = true := by
    decide +kernel

private theorem same_cert : checkTree sameSpec 1570 6125 41 80 sameTree = true := by
    decide +kernel

/-! ### Section 2: Soundness of 30-bit fixed-point arithmetic and `exp` / `logistic` bounds -/

noncomputable section

private def sval (z : ℤ) : ℝ := (z : ℝ) / (2 : ℝ) ^ 30

private theorem sval_zero : sval 0 = 0 := by unfold sval; simp

private theorem sval_natZero : sval ((0 : ℕ) : ℤ) = 0 := by unfold sval; simp

private theorem add_N1_pos (n : ℕ) : 0 < Nat.add N1 n := by
    change 0 < 1073741824 + n; omega

private theorem sval_N1 : sval (N1 : ℤ) = 1 := by unfold sval N1; norm_num

private theorem sval_nat_nonneg (n : ℕ) : 0 ≤ sval (n : ℤ) := by unfold sval; positivity

private theorem sval_le {a b : ℤ} (h : a ≤ b) : sval a ≤ sval b := by
    unfold sval; exact div_le_div_of_nonneg_right (by exact_mod_cast h) (by positivity)

private theorem sval_add (a b : ℤ) : sval (a + b) = sval a + sval b := by
    unfold sval; push_cast; ring

private theorem sval_sub (a b : ℤ) : sval (a - b) = sval a - sval b := by
    unfold sval; push_cast; ring

private theorem sval_neg (a : ℤ) : sval (-a) = -sval a := by
    unfold sval; push_cast; ring

private theorem sval_natAdd (a b : ℕ) : sval (Nat.add a b : ℤ) = sval (a : ℤ) + sval (b : ℤ) := by
    change sval ((a + b : ℕ) : ℤ) = _; rw [Nat.cast_add, sval_add]

private theorem sval_natSub {a b : ℕ} (h : b ≤ a) :
        sval (Nat.sub a b : ℤ) = sval (a : ℤ) - sval (b : ℤ) := by
    change sval ((a - b : ℕ) : ℤ) = _; rw [Nat.cast_sub h, sval_sub]

private theorem sval_natMul (a b : ℕ) : sval (Nat.mul a b : ℤ) = (a : ℝ) * sval (b : ℤ) := by
    change sval ((a * b : ℕ) : ℤ) = _; unfold sval; push_cast; ring

private theorem sval_natMul_right (a b : ℕ) : sval (Nat.mul a b : ℤ) = sval (a : ℤ) * (b : ℝ) := by
    change sval ((a * b : ℕ) : ℤ) = _; unfold sval; push_cast; ring

private theorem sval_natDiv_le (a d : ℕ) (hd : 0 < d) :
        sval ((Nat.div a d : ℕ) : ℤ) ≤ sval (a : ℤ) / (d : ℝ) := by
    change ((a / d : ℕ) : ℝ) / (2 : ℝ) ^ 30 ≤ (a : ℝ) / (2 : ℝ) ^ 30 / (d : ℝ)
    have hd' : (0 : ℝ) < (d : ℝ) := Nat.cast_pos.mpr hd
    rw [div_div, div_le_div_iff₀ (by positivity) (by positivity)]
    have hmul : (a / d) * d ≤ a := Nat.div_mul_le_self a d
    have hmul' : ((a / d : ℕ) : ℝ) * (d : ℝ) ≤ (a : ℝ) := by exact_mod_cast hmul
    have h2 : (0 : ℝ) < (2 : ℝ) ^ 30 := by positivity
    nlinarith only [hmul', h2]

private theorem le_sval_cdiv (a d : ℕ) (hd : 0 < d) :
        sval (a : ℤ) / (d : ℝ) ≤ sval (cdiv a d : ℤ) := by
    unfold cdiv
    change (a : ℝ) / (2 : ℝ) ^ 30 / (d : ℝ) ≤ (((a + (d - 1)) / d : ℕ) : ℝ) / (2 : ℝ) ^ 30
    have hd' : (0 : ℝ) < (d : ℝ) := Nat.cast_pos.mpr hd
    rw [div_div, div_le_div_iff₀ (by positivity) (by positivity)]
    have hmul : a ≤ ((a + (d - 1)) / d) * d := by
        have h := Nat.div_add_mod (a + (d - 1)) d
        have hm := Nat.mod_lt (a + (d - 1)) hd
        have hc : d * ((a + (d - 1)) / d) = ((a + (d - 1)) / d) * d := mul_comm _ _
        omega
    have hmul' : (a : ℝ) ≤ (((a + (d - 1)) / d : ℕ) : ℝ) * (d : ℝ) := by exact_mod_cast hmul
    have h2 : (0 : ℝ) < (2 : ℝ) ^ 30 := by positivity
    nlinarith only [hmul', h2]

private theorem sval_natAbs (z : ℤ) : sval (z.natAbs : ℤ) = |sval z| := by
    unfold sval
    rw [abs_div, abs_of_pos (by positivity : (0 : ℝ) < (2 : ℝ) ^ 30)]
    congr 1
    rw [← Int.cast_abs, Int.abs_eq_natAbs]

private theorem sval_natDist (a b : ℕ) : sval (natDist a b : ℤ) = |sval (a : ℤ) - sval (b : ℤ)| := by
    unfold natDist
    by_cases h : a ≤ b
    · rw [if_pos (Nat.ble_eq.mpr h), sval_natSub h,
          abs_of_nonpos (sub_nonpos.mpr (sval_le (Int.ofNat_le.mpr h)))]
      ring
    · have hb : b ≤ a := by omega
      rw [if_neg (fun hc => h (Nat.ble_eq.mp hc)), sval_natSub hb,
          abs_of_nonneg (sub_nonneg.mpr (sval_le (Int.ofNat_le.mpr hb)))]

private theorem nmulDn_le (a b : ℕ) : sval (nmulDn a b : ℤ) ≤ sval (a : ℤ) * sval (b : ℤ) := by
    unfold nmulDn sval
    have hsh : Nat.shiftRight (Nat.mul a b) 30 = (a * b) / 2 ^ 30 := by
        change (a * b) >>> 30 = _; rw [Nat.shiftRight_eq_div_pow]
    rw [hsh, Int.cast_natCast, Int.cast_natCast, Int.cast_natCast]
    have h1 : ((a * b / 2 ^ 30 : ℕ) : ℝ) ≤ ((a : ℝ) * (b : ℝ)) / (2 : ℝ) ^ 30 := by
        rw [le_div_iff₀ (by positivity)]
        exact_mod_cast Nat.div_mul_le_self (a * b) (2 ^ 30)
    have h2 : ((a * b / 2 ^ 30 : ℕ) : ℝ) / (2 : ℝ) ^ 30 ≤ ((a : ℝ) * (b : ℝ)) / (2 : ℝ) ^ 30 / (2 : ℝ) ^ 30 :=
        div_le_div_of_nonneg_right h1 (by positivity)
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
    refine h.trans_eq ?_
    have hsh : Nat.shiftLeft a 30 = a * 2 ^ 30 := by change a <<< 30 = _; rw [Nat.shiftLeft_eq]
    rw [hsh]; unfold sval; field_simp; push_cast; ring

private theorem le_ndivUp (a : ℕ) {b : ℕ} (hb : 0 < b) :
        sval (a : ℤ) / sval (b : ℤ) ≤ sval (ndivUp a b : ℤ) := by
    unfold ndivUp
    have h := le_sval_cdiv (Nat.shiftLeft a 30) b hb
    refine (le_of_eq ?_).trans h
    have hsh : Nat.shiftLeft a 30 = a * 2 ^ 30 := by change a <<< 30 = _; rw [Nat.shiftLeft_eq]
    rw [hsh]; unfold sval; field_simp; push_cast; ring

private theorem le_of_deriv_Icc {f f' : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
        (hd : ∀ x, a ≤ x → x ≤ b → HasDerivAt f (f' x) x)
        (hnn : ∀ x, a ≤ x → x ≤ b → 0 ≤ f' x) : f a ≤ f b := by
    have hm : MonotoneOn f (Icc a b) := monotoneOn_of_deriv_nonneg (convex_Icc a b)
        (fun x hx => (hd x hx.1 hx.2).continuousAt.continuousWithinAt)
        (fun x hx => (hd x (interior_subset hx).1 (interior_subset hx).2).differentiableAt.differentiableWithinAt)
        (fun x hx => by
            rw [(hd x (interior_subset hx).1 (interior_subset hx).2).deriv]
            exact hnn x (interior_subset hx).1 (interior_subset hx).2)
    exact hm ⟨le_rfl, hab⟩ ⟨hab, le_rfl⟩ hab

private theorem exp_neg_taylor_bounds {t : ℝ} (ht : 0 ≤ t) :
        1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 ≤ exp (-t) ∧
        exp (-t) ≤ 1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 := by
    have step : ∀ (P P' : ℝ → ℝ),
            (∀ x, HasDerivAt P (P' x) x) → P 0 = 1 →
            (∀ x, 0 ≤ x → P' x ≤ -P x) → ∀ x, 0 ≤ x → P x ≤ exp (-x) := fun P P' hd h0 hle x hx => by
        have h := le_of_deriv_Icc hx
            (f := fun y => -(exp y * P y))
            (f' := fun y => -(exp y * (P y + P' y)))
            (fun y _ _ => (((Real.hasDerivAt_exp y).mul (hd y)).neg).congr_deriv (by ring))
            (fun y hy _ => by
                have hnn : 0 ≤ -(P y + P' y) := by linarith [hle y hy]
                have := mul_nonneg (exp_pos y).le hnn
                linarith)
        have h1 : exp x * P x ≤ 1 := by
            simp only [exp_zero, h0, mul_one] at h; linarith
        calc P x = exp (-x) * (exp x * P x) := by rw [← mul_assoc, ← exp_add]; simp
            _ ≤ exp (-x) * 1 := mul_le_mul_of_nonneg_left h1 (exp_pos _).le
            _ = exp (-x) := mul_one _
    have stepUp : ∀ (P P' : ℝ → ℝ),
            (∀ x, HasDerivAt P (P' x) x) → P 0 = 1 →
            (∀ x, 0 ≤ x → -P x ≤ P' x) → ∀ x, 0 ≤ x → exp (-x) ≤ P x := fun P P' hd h0 hge x hx => by
        have h := le_of_deriv_Icc hx
            (fun y _ _ => ((Real.hasDerivAt_exp y).mul (hd y)).congr_deriv
                (by ring : exp y * P y + exp y * P' y = exp y * (P y + P' y)))
            (fun y hy _ => mul_nonneg (exp_pos y).le (by linarith [hge y hy]))
        have h1 : 1 ≤ exp x * P x := by simpa [h0] using h
        calc exp (-x) = exp (-x) * 1 := (mul_one _).symm
            _ ≤ exp (-x) * (exp x * P x) := mul_le_mul_of_nonneg_left h1 (exp_pos _).le
            _ = P x := by rw [← mul_assoc, ← exp_add]; simp
    constructor
    · refine step (fun x => 1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - x ^ 5 / 120)
          (fun x => -1 + x - x ^ 2 / 2 + x ^ 3 / 6 - x ^ 4 / 24) (fun x => ?_) (by norm_num)
          (fun x hx => by
              dsimp only
              have h5 : 0 ≤ x ^ 5 / 120 := by positivity
              linarith) t ht
      have h1 := (((hasDerivAt_const x (1 : ℝ)).sub (hasDerivAt_id x)).add
          ((hasDerivAt_pow 2 x).div_const 2)).sub ((hasDerivAt_pow 3 x).div_const 6)
      exact ((h1.add ((hasDerivAt_pow 4 x).div_const 24)).sub
          ((hasDerivAt_pow 5 x).div_const 120)).congr_deriv (by norm_num; ring)
    · refine stepUp (fun x => 1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - x ^ 5 / 120 + x ^ 6 / 720)
          (fun x => -1 + x - x ^ 2 / 2 + x ^ 3 / 6 - x ^ 4 / 24 + x ^ 5 / 120) (fun x => ?_) (by norm_num)
          (fun x hx => by
              dsimp only
              have h6 : 0 ≤ x ^ 6 / 720 := by positivity
              linarith) t ht
      have h1 := (((hasDerivAt_const x (1 : ℝ)).sub (hasDerivAt_id x)).add
          ((hasDerivAt_pow 2 x).div_const 2)).sub ((hasDerivAt_pow 3 x).div_const 6)
      exact (((h1.add ((hasDerivAt_pow 4 x).div_const 24)).sub
          ((hasDerivAt_pow 5 x).div_const 120)).add ((hasDerivAt_pow 6 x).div_const 720)).congr_deriv
          (by norm_num; ring)

private theorem exp_taylor_lo {t : ℝ} (ht0 : 0 ≤ t) :
        1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 ≤ exp (-t) :=
    (exp_neg_taylor_bounds ht0).1

private theorem exp_taylor_hi {t : ℝ} (ht0 : 0 ≤ t) (_ht1 : t ≤ 1) :
        exp (-t) ≤ 1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 :=
    (exp_neg_taylor_bounds ht0).2

private theorem nexpSmallDn_le (x : ℕ) : sval (nexpSmallDn x : ℤ) ≤ exp (-sval (x : ℤ)) := by
    unfold nexpSmallDn
    set x2 := nmulDn x x
    set x3 := nmulUp (nmulUp x x) x
    set x4 := nmulDn x2 x2
    set x5 := nmulUp x3 (nmulUp x x)
    set pos := Nat.add (Nat.add N1 (Nat.div x2 2)) (Nat.div x4 24)
    set neg := Nat.add (Nat.add x (cdiv x3 6)) (cdiv x5 120)
    by_cases hle : neg ≤ pos
    · rw [sval_natSub hle, sval_natAdd, sval_natAdd, sval_natAdd, sval_natAdd, sval_N1]
      have ht : 0 ≤ sval (x : ℤ) := sval_nat_nonneg x
      have hx2 : sval (x2 : ℤ) ≤ sval (x : ℤ) ^ 2 := by rw [sq]; exact nmulDn_le x x
      have hx2u : sval (x : ℤ) ^ 2 ≤ sval (nmulUp x x : ℤ) := by rw [sq]; exact le_nmulUp x x
      have hx3 : sval (x : ℤ) ^ 3 ≤ sval (x3 : ℤ) := by
          have h1 : sval (x : ℤ) ^ 3 ≤ sval (nmulUp x x : ℤ) * sval (x : ℤ) := by
              nlinarith only [mul_le_mul_of_nonneg_right hx2u ht]
          exact h1.trans (le_nmulUp _ _)
      have hx4 : sval (x4 : ℤ) ≤ sval (x : ℤ) ^ 4 := by
          have h1 : sval (x2 : ℤ) * sval (x2 : ℤ) ≤ sval (x : ℤ) ^ 2 * sval (x : ℤ) ^ 2 :=
              mul_le_mul hx2 hx2 (sval_nat_nonneg _) (sq_nonneg _)
          exact (nmulDn_le x2 x2).trans (by nlinarith)
      have hx5 : sval (x : ℤ) ^ 5 ≤ sval (x5 : ℤ) := by
          have h1 : sval (x : ℤ) ^ 3 * sval (x : ℤ) ^ 2 ≤ sval (x3 : ℤ) * sval (nmulUp x x : ℤ) :=
              mul_le_mul hx3 hx2u (sq_nonneg _) (sval_nat_nonneg _)
          exact (by nlinarith : sval (x : ℤ) ^ 5 ≤ sval (x3 : ℤ) * sval (nmulUp x x : ℤ)).trans (le_nmulUp _ _)
      have hd2 := sval_natDiv_le x2 2 (by norm_num); rw [Nat.cast_ofNat] at hd2
      have hd4 := sval_natDiv_le x4 24 (by norm_num); rw [Nat.cast_ofNat] at hd4
      have hc3 := le_sval_cdiv x3 6 (by norm_num); rw [Nat.cast_ofNat] at hc3
      have hc5 := le_sval_cdiv x5 120 (by norm_num); rw [Nat.cast_ofNat] at hc5
      linarith only [exp_taylor_lo ht, hx2, hx3, hx4, hx5, hd2, hd4, hc3, hc5]
    · have h0 : Nat.sub pos neg = 0 := Nat.sub_eq_zero_of_le (by omega)
      rw [h0, sval_natZero]; exact (exp_pos _).le

private theorem le_nexpSmallUp (x : ℕ) (hx : sval (x : ℤ) ≤ 1) :
        exp (-sval (x : ℤ)) ≤ sval (nexpSmallUp x : ℤ) := by
    unfold nexpSmallUp
    set x2 := nmulUp x x
    set x3 := nmulDn (nmulDn x x) x
    set x4 := nmulUp x2 x2
    set x5 := nmulDn x3 (nmulDn x x)
    set x6 := nmulUp x2 x4
    set pos := Nat.add (Nat.add (Nat.add N1 (cdiv x2 2)) (cdiv x4 24)) (cdiv x6 720)
    set neg := Nat.add (Nat.add x (Nat.div x3 6)) (Nat.div x5 120)
    have ht : 0 ≤ sval (x : ℤ) := sval_nat_nonneg x
    have hx2u : sval (x : ℤ) ^ 2 ≤ sval (x2 : ℤ) := by rw [sq]; exact le_nmulUp x x
    have hx2d : sval (nmulDn x x : ℤ) ≤ sval (x : ℤ) ^ 2 := by rw [sq]; exact nmulDn_le x x
    have hx3 : sval (x3 : ℤ) ≤ sval (x : ℤ) ^ 3 :=
        (nmulDn_le _ _).trans (by nlinarith [mul_le_mul_of_nonneg_right hx2d ht])
    have hx4 : sval (x : ℤ) ^ 4 ≤ sval (x4 : ℤ) :=
        (by nlinarith [mul_le_mul hx2u hx2u (sq_nonneg _) (sval_nat_nonneg _)] :
            sval (x : ℤ) ^ 4 ≤ sval (x2 : ℤ) * sval (x2 : ℤ)).trans (le_nmulUp _ _)
    have hx5 : sval (x5 : ℤ) ≤ sval (x : ℤ) ^ 5 :=
        (nmulDn_le _ _).trans (by
            have h1 := mul_le_mul hx3 hx2d (sval_nat_nonneg _) (pow_nonneg ht 3)
            nlinarith)
    have hx6 : sval (x : ℤ) ^ 6 ≤ sval (x6 : ℤ) :=
        (by nlinarith [mul_le_mul hx2u hx4 (pow_nonneg ht 4) (sval_nat_nonneg _)] :
            sval (x : ℤ) ^ 6 ≤ sval (x2 : ℤ) * sval (x4 : ℤ)).trans (le_nmulUp _ _)
    have hc2 := le_sval_cdiv x2 2 (by norm_num); rw [Nat.cast_ofNat] at hc2
    have hc4 := le_sval_cdiv x4 24 (by norm_num); rw [Nat.cast_ofNat] at hc4
    have hc6 := le_sval_cdiv x6 720 (by norm_num); rw [Nat.cast_ofNat] at hc6
    have hd3 := sval_natDiv_le x3 6 (by norm_num); rw [Nat.cast_ofNat] at hd3
    have hd5 := sval_natDiv_le x5 120 (by norm_num); rw [Nat.cast_ofNat] at hd5
    have hpos_val : sval (pos : ℤ) = 1 + sval (cdiv x2 2 : ℤ) + sval (cdiv x4 24 : ℤ) + sval (cdiv x6 720 : ℤ) := by
        unfold pos; rw [sval_natAdd, sval_natAdd, sval_natAdd, sval_N1]
    have hneg_val : sval (neg : ℤ) = sval (x : ℤ) + sval (Nat.div x3 6 : ℤ) + sval (Nat.div x5 120 : ℤ) := by
        unfold neg; rw [sval_natAdd, sval_natAdd]
    have hdiff : exp (-sval (x : ℤ)) ≤ sval (pos : ℤ) - sval (neg : ℤ) := by
        rw [hpos_val, hneg_val]
        linarith only [exp_taylor_hi ht hx, hx2u, hx3, hx4, hx5, hx6, hc2, hc4, hc6, hd3, hd5]
    have hle : neg ≤ pos := by
        have hlt : sval (neg : ℤ) < sval (pos : ℤ) := by linarith only [hdiff, exp_pos (-sval (x : ℤ))]
        unfold sval at hlt
        have h2 : (neg : ℝ) < (pos : ℝ) := (div_lt_div_iff_of_pos_right (by positivity)).mp hlt
        exact_mod_cast h2.le
    rw [sval_natSub hle]; exact hdiff

private theorem nsqDn6_le (r : ℕ) : sval (nsqDn6 r : ℤ) ≤ sval (r : ℤ) ^ 64 := by
    unfold nsqDn6
    have hstep : ∀ (a : ℕ) (x : ℝ), sval (a : ℤ) ≤ x → sval (nmulDn a a : ℤ) ≤ x ^ 2 := fun a x h =>
        (nmulDn_le a a).trans (by rw [sq]; exact mul_le_mul h h (sval_nat_nonneg a) ((sval_nat_nonneg a).trans h))
    have h1 := hstep r _ le_rfl
    have h2 := hstep _ _ h1
    have h3 := hstep _ _ h2
    have h4 := hstep _ _ h3
    have h5 := hstep _ _ h4
    have h6 := hstep _ _ h5
    refine h6.trans_eq (by ring)

private theorem le_nsqUp6 (r : ℕ) {x : ℝ} (hx0 : 0 ≤ x) (hr : x ≤ sval (r : ℤ)) :
        x ^ 64 ≤ sval (nsqUp6 r : ℤ) := by
    unfold nsqUp6
    have hstep : ∀ (a : ℕ) (y : ℝ), 0 ≤ y → y ≤ sval (a : ℤ) → y ^ 2 ≤ sval (nmulUp a a : ℤ) := fun a y hy h =>
        (show y ^ 2 ≤ sval (a : ℤ) * sval (a : ℤ) by rw [sq]; exact mul_le_mul h h hy (hy.trans h)).trans (le_nmulUp a a)
    have h1 := hstep r x hx0 hr
    have h2 := hstep _ _ (sq_nonneg _) h1
    have h3 := hstep _ _ (sq_nonneg _) h2
    have h4 := hstep _ _ (sq_nonneg _) h3
    have h5 := hstep _ _ (sq_nonneg _) h4
    have h6 := hstep _ _ (sq_nonneg _) h5
    have heq : x ^ 64 = (((((x ^ 2) ^ 2) ^ 2) ^ 2) ^ 2) ^ 2 := by ring
    rw [heq]; exact h6

private theorem nexpNegDn_le (x : ℕ) : sval (nexpNegDn x : ℤ) ≤ exp (-sval (x : ℤ)) := by
    unfold nexpNegDn
    split_ifs with hcut
    · rw [sval_natZero]; exact (exp_pos _).le
    · have h1 := nsqDn6_le (nexpSmallDn (cdiv x 64))
      have h2 := nexpSmallDn_le (cdiv x 64)
      have h3 : sval (nexpSmallDn (cdiv x 64) : ℤ) ^ 64 ≤ exp (-sval (cdiv x 64 : ℤ)) ^ 64 :=
          pow_le_pow_left₀ (sval_nat_nonneg _) h2 64
      have h4 : exp (-sval (cdiv x 64 : ℤ)) ^ 64 = exp (-(64 * sval (cdiv x 64 : ℤ))) := by
          rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
      have hc := le_sval_cdiv x 64 (by norm_num); rw [Nat.cast_ofNat] at hc
      exact h1.trans (h3.trans (by rw [h4]; exact exp_le_exp.mpr (by linarith only [hc])))

private theorem le_nexpNegUp (x : ℕ) : exp (-sval (x : ℤ)) ≤ sval (nexpNegUp x : ℤ) := by
    unfold nexpNegUp
    split_ifs with hcut
    · have hge : CUT32 ≤ x := Nat.ble_eq.mp hcut
      have hx32 : (32 : ℝ) ≤ sval (x : ℤ) := by
          have : sval (CUT32 : ℤ) = 32 := by unfold sval CUT32; norm_num
          rw [← this]; exact sval_le (Int.ofNat_le.mpr hge)
      have h2e : (2 : ℝ) ≤ exp 1 := by linarith only [Real.add_one_le_exp (1 : ℝ)]
      have hexp32 : (2 : ℝ) ^ 30 ≤ exp 32 := by
          have h1 : (2 : ℝ) ^ 30 ≤ (2 : ℝ) ^ 32 := by norm_num
          have h2 : (2 : ℝ) ^ 32 ≤ (exp 1) ^ 32 := pow_le_pow_left₀ (by norm_num) h2e 32
          rw [← Real.exp_nat_mul, show ((32 : ℕ) : ℝ) * (1 : ℝ) = 32 by norm_num] at h2
          exact h1.trans h2
      have hval1 : sval ((1 : ℕ) : ℤ) = ((2 : ℝ) ^ 30)⁻¹ := by unfold sval; norm_num
      rw [hval1]
      have h3 : exp (-sval (x : ℤ)) ≤ exp (-32) := exp_le_exp.mpr (by linarith only [hx32])
      exact h3.trans (by rw [Real.exp_neg]; exact inv_anti₀ (by positivity) hexp32)
    · have hlt : x < CUT32 := by
          have : ¬ CUT32 ≤ x := fun hc => hcut (Nat.ble_eq.mpr hc)
          omega
      have hx64 : sval (Nat.div x 64 : ℤ) ≤ 1 := by
          have hdiv := sval_natDiv_le x 64 (by norm_num); rw [Nat.cast_ofNat] at hdiv
          have h32 : sval (x : ℤ) ≤ 32 := by
              have : sval (CUT32 : ℤ) = 32 := by unfold sval CUT32; norm_num
              rw [← this]; exact sval_le (Int.ofNat_le.mpr hlt.le)
          linarith only [hdiv, h32]
      have h1 := le_nexpSmallUp (Nat.div x 64) hx64
      have h2 := le_nsqUp6 (nexpSmallUp (Nat.div x 64)) (exp_pos _).le h1
      have h3 : exp (-sval (Nat.div x 64 : ℤ)) ^ 64 = exp (-(64 * sval (Nat.div x 64 : ℤ))) := by
          rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
      have hd := sval_natDiv_le x 64 (by norm_num); rw [Nat.cast_ofNat] at hd
      have h4 : exp (-sval (x : ℤ)) ≤ exp (-(64 * sval (Nat.div x 64 : ℤ))) :=
          exp_le_exp.mpr (by linarith only [hd])
      exact h4.trans (by rw [← h3]; exact h2)

private theorem logistic_pos (u : ℝ) : 0 < Cloud.logistic u := by
    unfold Cloud.logistic; positivity

private theorem logistic_lt_one (u : ℝ) : Cloud.logistic u < 1 := by
    unfold Cloud.logistic; rw [div_lt_one (by positivity)]; linarith [exp_pos u]

private theorem logistic_eq_inv (u : ℝ) : Cloud.logistic u = 1 / (1 + exp (-u)) := by
    unfold Cloud.logistic
    rw [Real.exp_neg]; field_simp [exp_pos u |>.ne']; ring

private theorem logisticDn_le (u : ℤ) : sval (logisticDn u : ℤ) ≤ Cloud.logistic (sval u) := by
    cases u with
    | ofNat n =>
        unfold logisticDn
        have hpos : 0 < Nat.add N1 (nexpNegUp n) := add_N1_pos _
        have hd := ndivDn_le N1 hpos
        rw [sval_N1, sval_natAdd, sval_N1] at hd
        change _ ≤ Cloud.logistic (sval (n : ℤ))
        rw [logistic_eq_inv]
        have he := le_nexpNegUp n
        exact hd.trans (div_le_div_of_nonneg_left (by norm_num) (by positivity) (by linarith only [he]))
    | negSucc k =>
        unfold logisticDn
        set m := Nat.add k 1
        set ed := nexpNegDn m
        have hpos : 0 < Nat.add N1 ed := add_N1_pos _
        have hd := ndivDn_le ed hpos
        rw [sval_natAdd, sval_N1] at hd
        have hu : sval (Int.negSucc k) = -sval (m : ℤ) := by
            change sval (-((k + 1 : ℕ) : ℤ)) = -sval ((k + 1 : ℕ) : ℤ); exact sval_neg _
        rw [hu]; unfold Cloud.logistic
        have he : sval (ed : ℤ) ≤ exp (-sval (m : ℤ)) := nexpNegDn_le m
        have h1 : sval (ed : ℤ) / (1 + sval (ed : ℤ)) ≤ exp (-sval (m : ℤ)) / (1 + exp (-sval (m : ℤ))) := by
            rw [div_le_div_iff₀ (by linarith only [sval_nat_nonneg ed]) (by positivity)]
            nlinarith only [he]
        exact hd.trans h1

private theorem le_logisticUp (u : ℤ) : Cloud.logistic (sval u) ≤ sval (logisticUp u : ℤ) := by
    cases u with
    | ofNat n =>
        unfold logisticUp
        set ed := nexpNegDn n
        have hpos : 0 < Nat.add N1 ed := add_N1_pos _
        have h1 : Cloud.logistic (sval (n : ℤ)) ≤ sval (ndivUp N1 (Nat.add N1 ed) : ℤ) := by
            rw [logistic_eq_inv]
            have hu := le_ndivUp N1 hpos
            rw [sval_N1, sval_natAdd, sval_N1] at hu
            have he := nexpNegDn_le n
            exact (div_le_div_of_nonneg_left (by norm_num) (by linarith only [sval_nat_nonneg ed])
                (by linarith only [he])).trans hu
        change Cloud.logistic (sval (n : ℤ)) ≤ sval ((min N1 (ndivUp N1 (Nat.add N1 ed)) : ℕ) : ℤ)
        rcases le_total N1 (ndivUp N1 (Nat.add N1 ed)) with hm | hm
        · rw [min_eq_left hm, sval_N1]; exact (logistic_lt_one _).le
        · rw [min_eq_right hm]; exact h1
    | negSucc k =>
        unfold logisticUp
        set m := Nat.add k 1
        set eu := nexpNegUp m
        have hpos : 0 < Nat.add N1 eu := add_N1_pos _
        have h1 : Cloud.logistic (sval (Int.negSucc k)) ≤ sval (ndivUp eu (Nat.add N1 eu) : ℤ) := by
            have hu : sval (Int.negSucc k) = -sval (m : ℤ) := by
                change sval (-((k + 1 : ℕ) : ℤ)) = -sval ((k + 1 : ℕ) : ℤ); exact sval_neg _
            rw [hu]; unfold Cloud.logistic
            have he : exp (-sval (m : ℤ)) ≤ sval (eu : ℤ) := le_nexpNegUp m
            have hfrac : exp (-sval (m : ℤ)) / (1 + exp (-sval (m : ℤ))) ≤ sval (eu : ℤ) / (1 + sval (eu : ℤ)) := by
                rw [div_le_div_iff₀ (by positivity) (by linarith only [sval_nat_nonneg eu])]
                nlinarith only [he]
            have hdiv := le_ndivUp eu hpos
            rw [sval_natAdd, sval_N1] at hdiv
            exact hfrac.trans hdiv
        change Cloud.logistic (sval (Int.negSucc k)) ≤ sval ((min N1 (ndivUp eu (Nat.add N1 eu)) : ℕ) : ℤ)
        rcases le_total N1 (ndivUp eu (Nat.add N1 eu)) with hm | hm
        · rw [min_eq_left hm, sval_N1]; exact (logistic_lt_one _).le
        · rw [min_eq_right hm]; exact h1

private theorem logistic_var_eq (u : ℝ) :
        Cloud.logistic u * (1 - Cloud.logistic u) = exp (-|u|) / (1 + exp (-|u|)) ^ 2 := by
    unfold Cloud.logistic
    rcases le_total 0 u with hu | hu
    · rw [abs_of_nonneg hu, Real.exp_neg]
      have he : exp u ≠ 0 := (exp_pos u).ne'
      have h1 : 1 + exp u ≠ 0 := by positivity
      have h2 : 1 + (exp u)⁻¹ ≠ 0 := by positivity
      field_simp; ring
    · rw [abs_of_nonpos hu, neg_neg]
      have h1 : 1 + exp u ≠ 0 := by positivity
      field_simp; ring

private theorem varDn_le {uAbs : ℕ} {u : ℝ} (hu : |u| ≤ sval (uAbs : ℤ)) :
        sval (varDn uAbs : ℤ) ≤ Cloud.logistic u * (1 - Cloud.logistic u) := by
    unfold varDn
    set ed := nexpNegDn uAbs
    set den := nmulUp (Nat.add N1 ed) (Nat.add N1 ed)
    have hden_ge : (1 + sval (ed : ℤ)) ^ 2 ≤ sval (den : ℤ) := by
        have h := le_nmulUp (Nat.add N1 ed) (Nat.add N1 ed)
        rw [sval_natAdd, sval_N1] at h
        rw [sq]; exact h
    have hed0 : 0 ≤ sval (ed : ℤ) := sval_nat_nonneg ed
    have h1ed_pos : 0 < 1 + sval (ed : ℤ) := by linarith only [hed0]
    have hden_pos : 0 < den := by
        have h1 : (0 : ℝ) < sval (den : ℤ) := lt_of_lt_of_le (sq_pos_of_pos h1ed_pos) hden_ge
        unfold sval at h1
        have h2 : (0 : ℝ) < (den : ℝ) := by
            have h3 := (div_pos_iff_of_pos_right (by positivity : (0 : ℝ) < (2 : ℝ) ^ 30)).mp h1
            exact_mod_cast h3
        exact_mod_cast h2
    have hnd := ndivDn_le ed hden_pos
    have hfrac1 : sval (ed : ℤ) / sval (den : ℤ) ≤ sval (ed : ℤ) / (1 + sval (ed : ℤ)) ^ 2 :=
        div_le_div_of_nonneg_left hed0 (sq_pos_of_pos h1ed_pos) hden_ge
    have hed_le : sval (ed : ℤ) ≤ exp (-|u|) :=
        (nexpNegDn_le uAbs).trans (exp_le_exp.mpr (by linarith only [hu]))
    have he_le1 : exp (-|u|) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith only [abs_nonneg u])
    have hed_le1 : sval (ed : ℤ) ≤ 1 := hed_le.trans he_le1
    have hfrac2 : sval (ed : ℤ) / (1 + sval (ed : ℤ)) ^ 2 ≤ exp (-|u|) / (1 + exp (-|u|)) ^ 2 := by
        rw [div_le_div_iff₀ (sq_pos_of_pos h1ed_pos) (sq_pos_of_pos (by positivity))]
        have hid : exp (-|u|) * (1 + sval (ed : ℤ)) ^ 2 - sval (ed : ℤ) * (1 + exp (-|u|)) ^ 2 =
                (exp (-|u|) - sval (ed : ℤ)) * (1 - sval (ed : ℤ) * exp (-|u|)) := by ring
        have hprod : sval (ed : ℤ) * exp (-|u|) ≤ 1 := by
            have := mul_le_mul hed_le1 he_le1 (exp_pos _).le (by norm_num)
            linarith only [this]
        nlinarith only [hid, hed_le, hprod]
    rw [logistic_var_eq]
    exact hnd.trans (hfrac1.trans hfrac2)

/-! ### Section 3: Parametric integrand `genPane`, convexity of `exp(-u²/2)`, and cell soundness -/

private def genMainPart (c y : ℝ) : ℝ := (y ^ 2 * (1 - c ^ 2) - y ^ 4) / 2
private def genGainPart (b2 y : ℝ) : ℝ := max (y ^ 2 - b2) 0 / 2
private def genLossPart (b2 y : ℝ) : ℝ := min (y ^ 2 - b2) 0 * 50
private def genSignalFloor (c b2 dmin t d y : ℝ) : ℝ := max dmin (d - c - b2 * |y - t|)

private def genPane (c b2 dmin t d y : ℝ) : ℝ :=
    let a := b2 * (y - t) ^ 2 / 2
    let x := Cloud.logistic (d * (y - t) - a)
    let z := Cloud.logistic (d * (y - t) + a)
    min (x * genMainPart c y) (z * genMainPart c y) +
        genGainPart b2 y * min (x * (1 - x)) (z * (1 - z)) * (genSignalFloor c b2 dmin t d y ^ 2 - c ^ 2) +
        z * genLossPart b2 y

private theorem genPane_continuous (c b2 dmin t d : ℝ) : Continuous (genPane c b2 dmin t d) := by
    unfold genPane genMainPart genGainPart genLossPart genSignalFloor Cloud.logistic
    have hlog : ∀ (f : ℝ → ℝ), Continuous f → Continuous (fun y => exp (f y) / (1 + exp (f y))) :=
        fun f hf => Continuous.div (Real.continuous_exp.comp hf)
            (continuous_const.add (Real.continuous_exp.comp hf)) (fun y => by positivity)
    have hx := hlog (fun y => d * (y - t) - b2 * (y - t) ^ 2 / 2) (by fun_prop)
    have hz := hlog (fun y => d * (y - t) + b2 * (y - t) ^ 2 / 2) (by fun_prop)
    have hm : Continuous (fun y : ℝ => (y ^ 2 * (1 - c ^ 2) - y ^ 4) / 2) := by fun_prop
    have hg : Continuous (fun y : ℝ => max (y ^ 2 - b2) 0 / 2) := by fun_prop
    have hl : Continuous (fun y : ℝ => min (y ^ 2 - b2) 0 * 50) := by fun_prop
    have hsf : Continuous (fun y : ℝ => max dmin (d - c - b2 * |y - t|) ^ 2 - c ^ 2) := by fun_prop
    exact (((hx.mul hm).min (hz.mul hm)).add
        ((hg.mul ((hx.mul (continuous_const.sub hx)).min (hz.mul (continuous_const.sub hz)))).mul hsf)).add
        (hz.mul hl)

private theorem genMainPart_ge_endpoints {c y0 y1 y : ℝ}
        (hy0 : 0 ≤ y0) (hy : y ∈ Icc y0 y1) :
        min (genMainPart c y0) (genMainPart c y1) ≤ genMainPart c y := by
    have hu0 : y0 ^ 2 ≤ y ^ 2 := by rw [sq, sq]; exact mul_le_mul hy.1 hy.1 hy0 (hy0.trans hy.1)
    have hu1 : y ^ 2 ≤ y1 ^ 2 := by rw [sq, sq]; exact mul_le_mul hy.2 hy.2 (hy0.trans hy.1) (hy0.trans (hy.1.trans hy.2))
    rcases eq_or_lt_of_le (hu0.trans hu1) with heq | hlt
    · have hye : y ^ 2 = y0 ^ 2 := le_antisymm (hu1.trans heq.symm.le) hu0
      unfold genMainPart
      have h4 : y ^ 4 = y0 ^ 4 := by
          calc y ^ 4 = (y ^ 2) ^ 2 := by ring
              _ = (y0 ^ 2) ^ 2 := by rw [hye]
              _ = y0 ^ 4 := by ring
      rw [hye, h4]; exact min_le_left _ _
    · have hpos : 0 < y1 ^ 2 - y0 ^ 2 := sub_pos.mpr hlt
      have hid : (y1 ^ 2 - y0 ^ 2) * genMainPart c y -
              ((y1 ^ 2 - y ^ 2) * genMainPart c y0 + (y ^ 2 - y0 ^ 2) * genMainPart c y1) =
              (y1 ^ 2 - y0 ^ 2) * (y ^ 2 - y0 ^ 2) * (y1 ^ 2 - y ^ 2) / 2 := by
          unfold genMainPart; ring
      have hnn : 0 ≤ (y1 ^ 2 - y0 ^ 2) * (y ^ 2 - y0 ^ 2) * (y1 ^ 2 - y ^ 2) / 2 :=
          div_nonneg (mul_nonneg (mul_nonneg hpos.le (sub_nonneg.mpr hu0)) (sub_nonneg.mpr hu1)) (by norm_num)
      have hm0 := min_le_left (genMainPart c y0) (genMainPart c y1)
      have hm1 := min_le_right (genMainPart c y0) (genMainPart c y1)
      nlinarith only [hid, hnn, hpos, hu0, hu1, hm0, hm1]

private theorem mainPartDn_le {c2_up y : ℕ} {c : ℝ}
        (hc2 : c ^ 2 ≤ sval (c2_up : ℤ)) (hc2_le : c2_up ≤ N1) :
        sval (mainPartDn c2_up y) ≤ genMainPart c (sval (y : ℤ)) := by
    unfold mainPartDn genMainPart
    set y2_dn := nmulDn y y
    set y2_up := nmulUp y y
    set y4_up := nmulUp y2_up y2_up
    set t1 := nmulDn y2_dn (Nat.sub N1 c2_up)
    have hy2_dn : sval (y2_dn : ℤ) ≤ sval (y : ℤ) ^ 2 := by rw [sq]; exact nmulDn_le y y
    have hy2_up : sval (y : ℤ) ^ 2 ≤ sval (y2_up : ℤ) := by rw [sq]; exact le_nmulUp y y
    have hy4_up : sval (y : ℤ) ^ 4 ≤ sval (y4_up : ℤ) :=
        (by nlinarith [mul_le_mul hy2_up hy2_up (sq_nonneg _) (sval_nat_nonneg _)] :
            sval (y : ℤ) ^ 4 ≤ sval (y2_up : ℤ) * sval (y2_up : ℤ)).trans (le_nmulUp _ _)
    have h1mc2 : sval (Nat.sub N1 c2_up : ℤ) ≤ 1 - c ^ 2 := by
        rw [sval_natSub hc2_le, sval_N1]; linarith only [hc2]
    have ht1 : sval (t1 : ℤ) ≤ sval (y : ℤ) ^ 2 * (1 - c ^ 2) :=
        (nmulDn_le _ _).trans (mul_le_mul hy2_dn h1mc2 (sval_nat_nonneg _) (sq_nonneg _))
    dsimp only
    split_ifs with hle_b
    · have hle : y4_up ≤ t1 := Nat.ble_eq.mp hle_b
      have hd := sval_natDiv_le (Nat.sub t1 y4_up) 2 (by norm_num)
      rw [Nat.cast_ofNat, sval_natSub hle] at hd
      change sval ((Nat.div (Nat.sub t1 y4_up) 2 : ℕ) : ℤ) ≤ _
      linarith only [hd, ht1, hy4_up]
    · have hlt : t1 ≤ y4_up := by
          have : ¬ y4_up ≤ t1 := fun hc => hle_b (Nat.ble_eq.mpr hc)
          omega
      rw [sval_neg]
      have hc := le_sval_cdiv (Nat.sub y4_up t1) 2 (by norm_num)
      rw [Nat.cast_ofNat, sval_natSub hlt] at hc
      change -sval ((cdiv (Nat.sub y4_up t1) 2 : ℕ) : ℤ) ≤ _
      linarith only [hc, ht1, hy4_up]

private theorem dsLo_le {d0f d1f : ℕ} {d s : ℝ} {s_lo : ℤ}
        (hd0 : sval (d0f : ℤ) ≤ d) (hd1 : d ≤ sval (d1f : ℤ))
        (hs : sval s_lo ≤ s) :
        sval (dsLo d0f d1f s_lo) ≤ d * s := by
    have hd_nn : 0 ≤ d := (sval_nat_nonneg d0f).trans hd0
    cases s_lo with
    | ofNat n =>
        unfold dsLo
        exact (nmulDn_le d0f n).trans (mul_le_mul hd0 hs (sval_nat_nonneg n) hd_nn)
    | negSucc k =>
        unfold dsLo
        rw [sval_neg]
        set m := Nat.add k 1
        have hs' : -sval (m : ℤ) ≤ s := by
            have heq : sval (Int.negSucc k) = -sval (m : ℤ) := by
                change sval (-((k + 1 : ℕ) : ℤ)) = -sval ((k + 1 : ℕ) : ℤ); exact sval_neg _
            rwa [heq] at hs
        have h1 : d * sval (m : ℤ) ≤ sval (d1f : ℤ) * sval (m : ℤ) :=
            mul_le_mul_of_nonneg_right hd1 (sval_nat_nonneg m)
        have h2 := le_nmulUp d1f m
        have h3 : -(d * sval (m : ℤ)) ≤ d * s := by
            have := mul_le_mul_of_nonneg_left hs' hd_nn; linarith only [this]
        change -sval (nmulUp d1f m : ℤ) ≤ d * s
        linarith only [h1, h2, h3]

private theorem le_dsHi {d0f d1f : ℕ} {d s : ℝ} {s_hi : ℤ}
        (hd0 : sval (d0f : ℤ) ≤ d) (hd1 : d ≤ sval (d1f : ℤ))
        (hs : s ≤ sval s_hi) :
        d * s ≤ sval (dsHi d0f d1f s_hi) := by
    have hd_nn : 0 ≤ d := (sval_nat_nonneg d0f).trans hd0
    cases s_hi with
    | ofNat n =>
        unfold dsHi
        have h1 : d * s ≤ d * sval (n : ℤ) := mul_le_mul_of_nonneg_left hs hd_nn
        have h2 : d * sval (n : ℤ) ≤ sval (d1f : ℤ) * sval (n : ℤ) :=
            mul_le_mul_of_nonneg_right hd1 (sval_nat_nonneg n)
        exact h1.trans (h2.trans (le_nmulUp d1f n))
    | negSucc k =>
        unfold dsHi
        rw [sval_neg]
        set m := Nat.add k 1
        have hs' : s ≤ -sval (m : ℤ) := by
            have heq : sval (Int.negSucc k) = -sval (m : ℤ) := by
                change sval (-((k + 1 : ℕ) : ℤ)) = -sval ((k + 1 : ℕ) : ℤ); exact sval_neg _
            rwa [heq] at hs
        have h1 : d * s ≤ -(d * sval (m : ℤ)) := by
            have := mul_le_mul_of_nonneg_left hs' hd_nn; linarith only [this]
        have h2 : sval (d0f : ℤ) * sval (m : ℤ) ≤ d * sval (m : ℤ) :=
            mul_le_mul_of_nonneg_right hd0 (sval_nat_nonneg m)
        have h3 := nmulDn_le d0f m
        change d * s ≤ -sval (nmulDn d0f m : ℤ)
        linarith only [h1, h2, h3]

private theorem scaleMain_le {x_lo z_hi : ℕ} {m_lo : ℤ} {x z m : ℝ}
        (hx0 : 0 ≤ x) (hxz : x ≤ z) (hxlo : sval (x_lo : ℤ) ≤ x) (hzhi : z ≤ sval (z_hi : ℤ))
        (hm : sval m_lo ≤ m) :
        sval (scaleMain x_lo z_hi m_lo) ≤ min (x * m) (z * m) := by
    cases m_lo with
    | ofNat n =>
        unfold scaleMain
        have hm0 : 0 ≤ m := (sval_nat_nonneg n).trans hm
        have h1 : sval (nmulDn x_lo n : ℤ) ≤ x * m :=
            (nmulDn_le x_lo n).trans (mul_le_mul hxlo hm (sval_nat_nonneg n) hx0)
        exact le_min h1 (h1.trans (mul_le_mul_of_nonneg_right hxz hm0))
    | negSucc k =>
        unfold scaleMain
        rw [sval_neg]
        set q := Nat.add k 1
        have hm' : -sval (q : ℤ) ≤ m := by
            have heq : sval (Int.negSucc k) = -sval (q : ℤ) := by
                change sval (-((k + 1 : ℕ) : ℤ)) = -sval ((k + 1 : ℕ) : ℤ); exact sval_neg _
            rwa [heq] at hm
        have hz_nn : 0 ≤ z := hx0.trans hxz
        have hneg : -sval (nmulUp z_hi q : ℤ) ≤ -sval (z_hi : ℤ) * sval (q : ℤ) := by
            linarith only [le_nmulUp z_hi q]
        rcases le_total 0 m with hm0 | hm0
        · have h0 : -sval (nmulUp z_hi q : ℤ) ≤ 0 := by linarith only [sval_nat_nonneg (nmulUp z_hi q)]
          exact le_min (h0.trans (mul_nonneg hx0 hm0)) (h0.trans (mul_nonneg hz_nn hm0))
        · have hzm : -sval (z_hi : ℤ) * sval (q : ℤ) ≤ z * m := by
              have h1 : z * (-sval (q : ℤ)) ≤ z * m := mul_le_mul_of_nonneg_left hm' hz_nn
              have h2 : sval (z_hi : ℤ) * (-sval (q : ℤ)) ≤ z * (-sval (q : ℤ)) :=
                  mul_le_mul_of_nonpos_right hzhi (by linarith only [sval_nat_nonneg q])
              linarith only [h1, h2]
          have hxm : z * m ≤ x * m := mul_le_mul_of_nonpos_right hxz hm0
          exact le_min (hneg.trans (hzm.trans hxm)) (hneg.trans hzm)

private structure Spec.Valid (P : Spec) (c b2 dmin thresh : ℝ) : Prop where
    c_lo : sval (P.c_dn : ℤ) ≤ c
    c_hi : c ≤ sval (P.c_up : ℤ)
    c_nn : 0 ≤ c
    c_small : c ≤ 0.5
    c2_hi : c ^ 2 ≤ sval (P.c2_up : ℤ)
    c2_le_one : P.c2_up ≤ N1
    b2_nn : 0 ≤ b2
    b2_hi : b2 ≤ sval (P.b2_up : ℤ)
    dmin_lo : sval (P.dmin_dn : ℤ) ≤ dmin
    dmin_ge_c : c ≤ dmin
    dmin_sq_ge : P.c2_up ≤ nmulDn P.dmin_dn P.dmin_dn
    pref_lo : sval (P.pref_dn : ℤ) ≤ phi 0 * exp (c ^ 2)
    pref_hi : phi 0 * exp (c ^ 2) ≤ sval (P.pref_up : ℤ)
    thresh_hi : thresh ≤ sval P.thresh_up

private theorem paneCellDn_le {P : Spec} {c b2 dmin thresh : ℝ} (hV : P.Valid c b2 dmin thresh)
        {t0f t1f d0f d1f y0 y1 : ℕ} {t d y : ℝ}
        (ht0 : sval (t0f : ℤ) ≤ t) (ht1 : t ≤ sval (t1f : ℤ))
        (hd0 : sval (d0f : ℤ) ≤ d) (hd1 : d ≤ sval (d1f : ℤ))
        (hy : y ∈ Icc (sval (y0 : ℤ)) (sval (y1 : ℤ))) :
        sval (paneCellDn P t0f t1f d0f d1f y0 y1) ≤ genPane c b2 dmin t d y := by
    unfold paneCellDn genPane
    dsimp only
    set s_lo : ℤ := (y0 : ℤ) - (t1f : ℤ)
    set s_hi : ℤ := (y1 : ℤ) - (t0f : ℤ)
    set s_abs : ℕ := max s_lo.natAbs s_hi.natAbs
    set a_hi : ℕ := cdiv (nmulUp P.b2_up (nmulUp s_abs s_abs)) 2
    set u_lo : ℤ := dsLo d0f d1f s_lo - (a_hi : ℤ)
    set u_hi : ℤ := dsHi d0f d1f s_hi + (a_hi : ℤ)
    set x_lo : ℕ := logisticDn u_lo
    set z_hi : ℕ := logisticUp u_hi
    set m_lo : ℤ := min (mainPartDn P.c2_up y0) (mainPartDn P.c2_up y1)
    set y02 : ℕ := nmulDn y0 y0
    have hs_lo : sval s_lo ≤ y - t := by rw [show s_lo = (y0 : ℤ) - (t1f : ℤ) from rfl, sval_sub]; linarith only [hy.1, ht1]
    have hs_hi : y - t ≤ sval s_hi := by rw [show s_hi = (y1 : ℤ) - (t0f : ℤ) from rfl, sval_sub]; linarith only [hy.2, ht0]
    have hs_abs : |y - t| ≤ sval (s_abs : ℤ) := by
        have h1 : |sval s_lo| ≤ sval (s_abs : ℤ) := by
            rw [← sval_natAbs]; exact sval_le (Int.ofNat_le.mpr (le_max_left _ _))
        have h2 : |sval s_hi| ≤ sval (s_abs : ℤ) := by
            rw [← sval_natAbs]; exact sval_le (Int.ofNat_le.mpr (le_max_right _ _))
        rw [abs_le] at h1 h2 ⊢
        constructor <;> linarith only [hs_lo, hs_hi, h1.1, h2.2]
    have ha_le : b2 * (y - t) ^ 2 / 2 ≤ sval (a_hi : ℤ) := by
        have hsq : (y - t) ^ 2 ≤ sval (nmulUp s_abs s_abs : ℤ) := by
            rw [← sq_abs, sq]
            exact (mul_le_mul hs_abs hs_abs (abs_nonneg _) (sval_nat_nonneg _)).trans (le_nmulUp _ _)
        have hmul : b2 * (y - t) ^ 2 ≤ sval (nmulUp P.b2_up (nmulUp s_abs s_abs) : ℤ) :=
            (mul_le_mul hV.b2_hi hsq (sq_nonneg _) (sval_nat_nonneg _)).trans (le_nmulUp _ _)
        have hc := le_sval_cdiv (nmulUp P.b2_up (nmulUp s_abs s_abs)) 2 (by norm_num)
        rw [Nat.cast_ofNat] at hc; linarith only [hmul, hc]
    have ha_nn : 0 ≤ b2 * (y - t) ^ 2 / 2 := div_nonneg (mul_nonneg hV.b2_nn (sq_nonneg _)) (by norm_num)
    have hu_lo : sval u_lo ≤ d * (y - t) - b2 * (y - t) ^ 2 / 2 := by
        rw [show u_lo = dsLo d0f d1f s_lo - (a_hi : ℤ) from rfl, sval_sub]
        linarith only [dsLo_le hd0 hd1 hs_lo, ha_le]
    have hu_hi : d * (y - t) + b2 * (y - t) ^ 2 / 2 ≤ sval u_hi := by
        rw [show u_hi = dsHi d0f d1f s_hi + (a_hi : ℤ) from rfl, sval_add]
        linarith only [le_dsHi hd0 hd1 hs_hi, ha_le]
    have hx_lo : sval (x_lo : ℤ) ≤ Cloud.logistic (d * (y - t) - b2 * (y - t) ^ 2 / 2) :=
        (logisticDn_le u_lo).trans (Cloud.logistic_mono hu_lo)
    have hz_hi : Cloud.logistic (d * (y - t) + b2 * (y - t) ^ 2 / 2) ≤ sval (z_hi : ℤ) :=
        (Cloud.logistic_mono hu_hi).trans (le_logisticUp u_hi)
    have hxz : Cloud.logistic (d * (y - t) - b2 * (y - t) ^ 2 / 2) ≤
            Cloud.logistic (d * (y - t) + b2 * (y - t) ^ 2 / 2) :=
        Cloud.logistic_mono (by linarith only [ha_nn])
    have hm_lo : sval m_lo ≤ genMainPart c y := by
        have h0 := mainPartDn_le (y := y0) hV.c2_hi hV.c2_le_one
        have h1 := mainPartDn_le (y := y1) hV.c2_hi hV.c2_le_one
        have hmin : sval m_lo ≤ min (genMainPart c (sval (y0 : ℤ))) (genMainPart c (sval (y1 : ℤ))) := by
            rcases le_total (mainPartDn P.c2_up y0) (mainPartDn P.c2_up y1) with h | h
            · rw [show m_lo = min (mainPartDn P.c2_up y0) (mainPartDn P.c2_up y1) from rfl, min_eq_left h]
              exact le_min h0 ((sval_le h).trans h1)
            · rw [show m_lo = min (mainPartDn P.c2_up y0) (mainPartDn P.c2_up y1) from rfl, min_eq_right h]
              exact le_min ((sval_le h).trans h0) h1
        exact hmin.trans (genMainPart_ge_endpoints (sval_nat_nonneg y0) hy)
    have ht1 : sval (scaleMain x_lo z_hi m_lo) ≤
            min (Cloud.logistic (d * (y - t) - b2 * (y - t) ^ 2 / 2) * genMainPart c y)
                (Cloud.logistic (d * (y - t) + b2 * (y - t) ^ 2 / 2) * genMainPart c y) :=
        scaleMain_le (logistic_pos _).le hxz hx_lo hz_hi hm_lo
    have hy02_le : sval (y02 : ℤ) ≤ y ^ 2 := by
        have h1 : sval (y02 : ℤ) ≤ sval (y0 : ℤ) ^ 2 := by rw [sq]; exact nmulDn_le y0 y0
        have h2 : sval (y0 : ℤ) ^ 2 ≤ y ^ 2 := by
            rw [sq, sq]; exact mul_le_mul hy.1 hy.1 (sval_nat_nonneg y0) ((sval_nat_nonneg y0).trans hy.1)
        exact h1.trans h2
    have hsf_ge : dmin ≤ genSignalFloor c b2 dmin t d y := le_max_left _ _
    have hsf2_nn : 0 ≤ genSignalFloor c b2 dmin t d y ^ 2 - c ^ 2 := by
        have h1 : c ^ 2 ≤ genSignalFloor c b2 dmin t d y ^ 2 := by
            rw [sq, sq]; exact mul_le_mul (hV.dmin_ge_c.trans hsf_ge) (hV.dmin_ge_c.trans hsf_ge)
                hV.c_nn (hV.c_nn.trans (hV.dmin_ge_c.trans hsf_ge))
        linarith only [h1]
    have ht2 : sval (if Nat.blt P.b2_up y02 then
                Int.ofNat (nmulDn (nmulDn (Nat.div (Nat.sub y02 P.b2_up) 2)
                    (varDn (max u_lo.natAbs u_hi.natAbs)))
                    (Nat.sub (nmulDn (max P.dmin_dn (Nat.sub (Nat.sub d0f P.c_up) (nmulUp P.b2_up s_abs)))
                                     (max P.dmin_dn (Nat.sub (Nat.sub d0f P.c_up) (nmulUp P.b2_up s_abs)))) P.c2_up))
            else 0) ≤
            genGainPart b2 y *
                min (Cloud.logistic (d * (y - t) - b2 * (y - t) ^ 2 / 2) * (1 - Cloud.logistic (d * (y - t) - b2 * (y - t) ^ 2 / 2)))
                    (Cloud.logistic (d * (y - t) + b2 * (y - t) ^ 2 / 2) * (1 - Cloud.logistic (d * (y - t) + b2 * (y - t) ^ 2 / 2))) *
                (genSignalFloor c b2 dmin t d y ^ 2 - c ^ 2) := by
        split_ifs with hgt_b
        · have hgt : P.b2_up < y02 := Nat.blt_eq.mp hgt_b
          have hgl : sval (Nat.div (Nat.sub y02 P.b2_up) 2 : ℤ) ≤ genGainPart b2 y := by
              unfold genGainPart
              have hd := sval_natDiv_le (Nat.sub y02 P.b2_up) 2 (by norm_num)
              rw [Nat.cast_ofNat, sval_natSub hgt.le] at hd
              have hmax := le_max_left (y ^ 2 - b2) 0
              linarith only [hd, hy02_le, hV.b2_hi, hmax]
          have hU_lo : |d * (y - t) - b2 * (y - t) ^ 2 / 2| ≤ sval ((max u_lo.natAbs u_hi.natAbs : ℕ) : ℤ) := by
              have h1 : |sval u_lo| ≤ sval ((max u_lo.natAbs u_hi.natAbs : ℕ) : ℤ) := by
                  rw [← sval_natAbs]; exact sval_le (Int.ofNat_le.mpr (le_max_left _ _))
              have h2 : |sval u_hi| ≤ sval ((max u_lo.natAbs u_hi.natAbs : ℕ) : ℤ) := by
                  rw [← sval_natAbs]; exact sval_le (Int.ofNat_le.mpr (le_max_right _ _))
              rw [abs_le] at h1 h2 ⊢
              constructor <;> linarith only [hu_lo, hu_hi, ha_nn, h1.1, h2.2]
          have hU_hi : |d * (y - t) + b2 * (y - t) ^ 2 / 2| ≤ sval ((max u_lo.natAbs u_hi.natAbs : ℕ) : ℤ) := by
              have h1 : |sval u_lo| ≤ sval ((max u_lo.natAbs u_hi.natAbs : ℕ) : ℤ) := by
                  rw [← sval_natAbs]; exact sval_le (Int.ofNat_le.mpr (le_max_left _ _))
              have h2 : |sval u_hi| ≤ sval ((max u_lo.natAbs u_hi.natAbs : ℕ) : ℤ) := by
                  rw [← sval_natAbs]; exact sval_le (Int.ofNat_le.mpr (le_max_right _ _))
              rw [abs_le] at h1 h2 ⊢
              constructor <;> linarith only [hu_lo, hu_hi, ha_nn, h1.1, h2.2]
          have hvl : sval (varDn (max u_lo.natAbs u_hi.natAbs) : ℤ) ≤
                  min (Cloud.logistic (d * (y - t) - b2 * (y - t) ^ 2 / 2) * (1 - Cloud.logistic (d * (y - t) - b2 * (y - t) ^ 2 / 2)))
                      (Cloud.logistic (d * (y - t) + b2 * (y - t) ^ 2 / 2) * (1 - Cloud.logistic (d * (y - t) + b2 * (y - t) ^ 2 / 2))) :=
              le_min (varDn_le hU_lo) (varDn_le hU_hi)
          set sf := max P.dmin_dn (Nat.sub (Nat.sub d0f P.c_up) (nmulUp P.b2_up s_abs))
          have hsf_le : sval (sf : ℤ) ≤ genSignalFloor c b2 dmin t d y := by
              unfold genSignalFloor
              rcases le_total P.dmin_dn (Nat.sub (Nat.sub d0f P.c_up) (nmulUp P.b2_up s_abs)) with h | h
              · rw [show sf = max P.dmin_dn _ from rfl, max_eq_right h]
                by_cases hsub : P.c_up + nmulUp P.b2_up s_abs ≤ d0f
                · have h1 : P.c_up ≤ d0f := by omega
                  have h2 : nmulUp P.b2_up s_abs ≤ Nat.sub d0f P.c_up := by
                      change nmulUp P.b2_up s_abs ≤ d0f - P.c_up; omega
                  rw [sval_natSub h2, sval_natSub h1]
                  have hbm : b2 * |y - t| ≤ sval (nmulUp P.b2_up s_abs : ℤ) :=
                      (mul_le_mul hV.b2_hi hs_abs (abs_nonneg _) (sval_nat_nonneg _)).trans (le_nmulUp _ _)
                  have hmax := le_max_right dmin (d - c - b2 * |y - t|)
                  linarith only [hd0, hV.c_hi, hbm, hmax]
                · have h0 : Nat.sub (Nat.sub d0f P.c_up) (nmulUp P.b2_up s_abs) = 0 := by
                      change (d0f - P.c_up) - nmulUp P.b2_up s_abs = 0; omega
                  rw [h0, sval_natZero]
                  exact (hV.c_nn.trans hV.dmin_ge_c).trans (le_max_left _ _)
              · rw [show sf = max P.dmin_dn _ from rfl, max_eq_left h]
                exact hV.dmin_lo.trans (le_max_left _ _)
          have hsf_c2 : P.c2_up ≤ nmulDn sf sf := by
              have hge : P.dmin_dn ≤ sf := le_max_left _ _
              have hmono : nmulDn P.dmin_dn P.dmin_dn ≤ nmulDn sf sf := by
                  unfold nmulDn
                  have hmul : Nat.mul P.dmin_dn P.dmin_dn ≤ Nat.mul sf sf := Nat.mul_le_mul hge hge
                  change (Nat.mul P.dmin_dn P.dmin_dn) >>> 30 ≤ (Nat.mul sf sf) >>> 30
                  rw [Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow]
                  exact Nat.div_le_div_right hmul
              exact hV.dmin_sq_ge.trans hmono
          have hsf2m : sval (Nat.sub (nmulDn sf sf) P.c2_up : ℤ) ≤ genSignalFloor c b2 dmin t d y ^ 2 - c ^ 2 := by
              rw [sval_natSub hsf_c2]
              have h1 : sval (nmulDn sf sf : ℤ) ≤ sval (sf : ℤ) ^ 2 := by rw [sq]; exact nmulDn_le sf sf
              have h2 : sval (sf : ℤ) ^ 2 ≤ genSignalFloor c b2 dmin t d y ^ 2 := by
                  rw [sq, sq]; exact mul_le_mul hsf_le hsf_le (sval_nat_nonneg _) ((sval_nat_nonneg _).trans hsf_le)
              linarith only [h1, h2, hV.c2_hi]
          have hprod1 := (nmulDn_le _ _).trans (mul_le_mul hgl hvl (sval_nat_nonneg _) ((sval_nat_nonneg _).trans hgl))
          exact (nmulDn_le _ _).trans (mul_le_mul hprod1 hsf2m (sval_nat_nonneg _) ((sval_nat_nonneg _).trans hprod1))
        · rw [sval_zero]
          have hg_nn : 0 ≤ genGainPart b2 y := div_nonneg (le_max_right _ _) (by norm_num)
          have hv_nn : 0 ≤ min (Cloud.logistic (d * (y - t) - b2 * (y - t) ^ 2 / 2) * (1 - Cloud.logistic (d * (y - t) - b2 * (y - t) ^ 2 / 2)))
                               (Cloud.logistic (d * (y - t) + b2 * (y - t) ^ 2 / 2) * (1 - Cloud.logistic (d * (y - t) + b2 * (y - t) ^ 2 / 2))) :=
              le_min (mul_nonneg (logistic_pos _).le (sub_nonneg.mpr (logistic_lt_one _).le))
                     (mul_nonneg (logistic_pos _).le (sub_nonneg.mpr (logistic_lt_one _).le))
          exact mul_nonneg (mul_nonneg hg_nn hv_nn) hsf2_nn
    have ht3 : sval (if Nat.blt y02 P.b2_up then
                -(Int.ofNat (nmulUp z_hi (Nat.mul (Nat.sub P.b2_up y02) 50)))
            else 0) ≤
            Cloud.logistic (d * (y - t) + b2 * (y - t) ^ 2 / 2) * genLossPart b2 y := by
        split_ifs with hlt_b
        · have hlt : y02 < P.b2_up := Nat.blt_eq.mp hlt_b
          rw [sval_neg]
          have hloss : -sval (Nat.mul (Nat.sub P.b2_up y02) 50 : ℤ) ≤ genLossPart b2 y := by
              unfold genLossPart
              rw [sval_natMul_right, sval_natSub hlt.le]
              have : ((50 : ℕ) : ℝ) = 50 := by norm_num
              rw [this]
              rcases le_total (y ^ 2 - b2) 0 with h | h
              · rw [min_eq_left h]; linarith only [hy02_le, hV.b2_hi]
              · rw [min_eq_right h]; linarith only [sval_nat_nonneg (Nat.sub P.b2_up y02),
                    show sval (Nat.sub P.b2_up y02 : ℤ) = sval (P.b2_up : ℤ) - sval (y02 : ℤ) from sval_natSub hlt.le]
          have hmul : Cloud.logistic (d * (y - t) + b2 * (y - t) ^ 2 / 2) *
                  (-sval (Nat.mul (Nat.sub P.b2_up y02) 50 : ℤ)) ≤
                  Cloud.logistic (d * (y - t) + b2 * (y - t) ^ 2 / 2) * genLossPart b2 y :=
              mul_le_mul_of_nonneg_left hloss (logistic_pos _).le
          have hzu : -sval (nmulUp z_hi (Nat.mul (Nat.sub P.b2_up y02) 50) : ℤ) ≤
                  Cloud.logistic (d * (y - t) + b2 * (y - t) ^ 2 / 2) *
                  (-sval (Nat.mul (Nat.sub P.b2_up y02) 50 : ℤ)) := by
              have h1 := le_nmulUp z_hi (Nat.mul (Nat.sub P.b2_up y02) 50)
              have h2 := mul_le_mul_of_nonneg_right hz_hi (sval_nat_nonneg (Nat.mul (Nat.sub P.b2_up y02) 50))
              linarith only [h1, h2]
          exact hzu.trans hmul
        · have hge : P.b2_up ≤ y02 := by
              have : ¬ y02 < P.b2_up := fun hc => hlt_b (Nat.blt_eq.mpr hc)
              omega
          rw [sval_zero]; unfold genLossPart
          have hge' : b2 ≤ y ^ 2 := hV.b2_hi.trans ((sval_le (Int.ofNat_le.mpr hge)).trans hy02_le)
          rw [min_eq_right (sub_nonneg.mpr hge')]; ring_nf; exact le_rfl
    rw [sval_add, sval_add]
    linarith only [ht1, ht2, ht3]

/-! ### Section 4: Convexity bounds for the shifted Gaussian weight and prefix-min accumulation -/

private theorem exp_neg_half_sq_convex : ConvexOn ℝ (Ici (1 : ℝ)) (fun u => exp (-(u ^ 2 / 2))) := by
    refine convexOn_of_deriv2_nonneg (convex_Ici 1)
        (by fun_prop : Continuous fun u : ℝ => exp (-(u ^ 2 / 2))).continuousOn
        (by fun_prop : Differentiable ℝ fun u : ℝ => exp (-(u ^ 2 / 2))).differentiableOn
        ?_ ?_
    · have hd1 : deriv (fun u : ℝ => exp (-(u ^ 2 / 2))) = fun u => -u * exp (-(u ^ 2 / 2)) := by
          funext u
          have h : HasDerivAt (fun x : ℝ => exp (-(x ^ 2 / 2))) (exp (-(u ^ 2 / 2)) * (-u)) u := by
              have h1 : HasDerivAt (fun x : ℝ => -(x ^ 2 / 2)) (-u) u := by
                  simpa using ((hasDerivAt_pow 2 u).div_const 2).neg
              exact h1.exp
          rw [h.deriv]; ring
      rw [hd1]; exact (by fun_prop : Differentiable ℝ fun u : ℝ => -u * exp (-(u ^ 2 / 2))).differentiableOn
    · intro u hu
      have hu1 : 1 ≤ u := le_of_lt (by simpa [interior_Ici] using hu)
      have hd1 : deriv (fun x : ℝ => exp (-(x ^ 2 / 2))) = fun x => -x * exp (-(x ^ 2 / 2)) := by
          funext x
          have h : HasDerivAt (fun t : ℝ => exp (-(t ^ 2 / 2))) (exp (-(x ^ 2 / 2)) * (-x)) x := by
              have h1 : HasDerivAt (fun t : ℝ => -(t ^ 2 / 2)) (-x) x := by
                  simpa using ((hasDerivAt_pow 2 x).div_const 2).neg
              exact h1.exp
          rw [h.deriv]; ring
      have hd2 : HasDerivAt (fun x : ℝ => -x * exp (-(x ^ 2 / 2))) ((u ^ 2 - 1) * exp (-(u ^ 2 / 2))) u := by
          have he : HasDerivAt (fun x : ℝ => exp (-(x ^ 2 / 2))) (exp (-(u ^ 2 / 2)) * (-u)) u := by
              have h1 : HasDerivAt (fun x : ℝ => -(x ^ 2 / 2)) (-u) u := by
                  simpa using ((hasDerivAt_pow 2 u).div_const 2).neg
              exact h1.exp
          have hm := (hasDerivAt_id' u).neg.mul he
          convert hm using 1; simp only [Pi.neg_apply]; ring
      change 0 ≤ deriv (deriv (fun x : ℝ => exp (-(x ^ 2 / 2)))) u
      rw [hd1, hd2.deriv]
      exact mul_nonneg (by nlinarith) (exp_pos _).le

private theorem exp_neg_half_sq_tangent {m u : ℝ} (hm : 1 ≤ m) (hu : 1 ≤ u) :
        exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (u - m) ≤ exp (-(u ^ 2 / 2)) := by
    have hmono_d : MonotoneOn (fun x : ℝ => -x * exp (-(x ^ 2 / 2))) (Ici 1) := by
        refine monotoneOn_of_deriv_nonneg (convex_Ici 1)
            (by fun_prop : Continuous fun x : ℝ => -x * exp (-(x ^ 2 / 2))).continuousOn
            (by fun_prop : Differentiable ℝ fun x : ℝ => -x * exp (-(x ^ 2 / 2))).differentiableOn fun x hx => ?_
        have hx1 : 1 ≤ x := le_of_lt (by simpa [interior_Ici] using hx)
        have hd2 : HasDerivAt (fun t : ℝ => -t * exp (-(t ^ 2 / 2))) ((x ^ 2 - 1) * exp (-(x ^ 2 / 2))) x := by
            have h1 : HasDerivAt (fun t : ℝ => -(t ^ 2 / 2)) (-x) x := by
                simpa using ((hasDerivAt_pow 2 x).div_const 2).neg
            convert (hasDerivAt_id' x).neg.mul h1.exp using 1; simp only [Pi.neg_apply]; ring
        rw [hd2.deriv]; exact mul_nonneg (by nlinarith) (exp_pos _).le
    have hderiv : ∀ x : ℝ, HasDerivAt
            (fun t => exp (-(t ^ 2 / 2)) - (exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (t - m)))
            ((-x * exp (-(x ^ 2 / 2))) - (-m * exp (-(m ^ 2 / 2)))) x := fun x => by
        have h1 : HasDerivAt (fun t : ℝ => -(t ^ 2 / 2)) (-x) x := by
            simpa using ((hasDerivAt_pow 2 x).div_const 2).neg
        have h2 : HasDerivAt (fun t : ℝ => exp (-(t ^ 2 / 2))) (-x * exp (-(x ^ 2 / 2))) x := by
            simpa [mul_comm] using h1.exp
        have h3 : HasDerivAt (fun t : ℝ => exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (t - m))
                (-m * exp (-(m ^ 2 / 2))) x := by
            simpa using (((hasDerivAt_id' x).sub_const m).const_mul (-m * exp (-(m ^ 2 / 2)))).const_add (exp (-(m ^ 2 / 2)))
        exact h2.sub h3
    have hcont_g : Continuous (fun t => exp (-(t ^ 2 / 2)) - (exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (t - m))) := by
        fun_prop
    rcases lt_trichotomy m u with hlt | rfl | hgt
    · obtain ⟨c, hc, hcm⟩ := exists_hasDerivAt_eq_slope
          (fun t => exp (-(t ^ 2 / 2)) - (exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (t - m)))
          (fun t => (-t * exp (-(t ^ 2 / 2))) - (-m * exp (-(m ^ 2 / 2)))) hlt
          hcont_g.continuousOn (fun x _ => hderiv x)
      have hnn : 0 ≤ (-c * exp (-(c ^ 2 / 2))) - (-m * exp (-(m ^ 2 / 2))) :=
          sub_nonneg.mpr (hmono_d hm (hm.trans hc.1.le) hc.1.le)
      rw [hcm, sub_self, mul_zero, add_zero, sub_self, sub_zero, div_nonneg_iff] at hnn
      rcases hnn with ⟨hnum, _⟩ | ⟨_, hden⟩
      · linarith only [hnum]
      · linarith only [hlt, hden]
    · simp
    · obtain ⟨c, hc, hcm⟩ := exists_hasDerivAt_eq_slope
          (fun t => exp (-(t ^ 2 / 2)) - (exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (t - m)))
          (fun t => (-t * exp (-(t ^ 2 / 2))) - (-m * exp (-(m ^ 2 / 2)))) hgt
          hcont_g.continuousOn (fun x _ => hderiv x)
      have hnp : (-c * exp (-(c ^ 2 / 2))) - (-m * exp (-(m ^ 2 / 2))) ≤ 0 :=
          sub_nonpos.mpr (hmono_d (hu.trans hc.1.le) hm hc.2.le)
      rw [hcm, sub_self, mul_zero, add_zero, sub_self, zero_sub, div_nonpos_iff] at hnp
      rcases hnp with ⟨_, hden⟩ | ⟨hnum, _⟩
      · linarith only [hgt, hden]
      · linarith only [hnum]

private theorem integral_exp_convex_bounds {a b : ℝ} (ha : 1 ≤ a) (hab : a ≤ b) :
        exp (-(((a + b) / 2) ^ 2 / 2)) * (b - a) ≤ ∫ u in a..b, exp (-(u ^ 2 / 2)) ∧
        ∫ u in a..b, exp (-(u ^ 2 / 2)) ≤ ((exp (-(a ^ 2 / 2)) + exp (-(b ^ 2 / 2))) / 2) * (b - a) := by
    have hm1 : 1 ≤ (a + b) / 2 := by linarith only [ha, hab]
    constructor
    · set m := (a + b) / 2
      have htan : ∀ u ∈ Icc a b, exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (u - m) ≤ exp (-(u ^ 2 / 2)) :=
          fun u hu => exp_neg_half_sq_tangent hm1 (ha.trans hu.1)
      have hint := intervalIntegral.integral_mono_on (μ := volume) hab
          ((by fun_prop : Continuous fun u => exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (u - m)).intervalIntegrable a b)
          ((by fun_prop : Continuous fun u => exp (-(u ^ 2 / 2))).intervalIntegrable a b) htan
      have hlin : ∫ u in a..b, (exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (u - m)) =
              exp (-(m ^ 2 / 2)) * (b - a) := by
          have hanti : ∀ x ∈ uIcc a b, HasDerivAt (fun t => exp (-(m ^ 2 / 2)) * t + (-m * exp (-(m ^ 2 / 2))) * ((t - m) ^ 2 / 2))
                  (exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (x - m)) x := fun x _ => by
              have h1 := ((((hasDerivAt_id' x).sub_const m).pow 2).div_const 2).const_mul (-m * exp (-(m ^ 2 / 2)))
              have h2 := (hasDerivAt_id' x).const_mul (exp (-(m ^ 2 / 2)))
              convert h2.add h1 using 1; ring
          rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hanti
              ((by fun_prop : Continuous fun u => exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (u - m)).intervalIntegrable a b)]
          dsimp only [m]; ring
      linarith only [hint, hlin]
    · rcases eq_or_lt_of_le hab with rfl | hlt
      · simp
      · have hpos : 0 < b - a := sub_pos.mpr hlt
        have hsec : ∀ u ∈ Icc a b, exp (-(u ^ 2 / 2)) ≤
                exp (-(a ^ 2 / 2)) + (exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2))) / (b - a) * (u - a) := fun u hu => by
            set t := (u - a) / (b - a)
            have ht0 : 0 ≤ t := div_nonneg (sub_nonneg.mpr hu.1) hpos.le
            have ht1 : 0 ≤ 1 - t := sub_nonneg.mpr ((div_le_one hpos).mpr (sub_le_sub_right hu.2 a))
            have hconv := exp_neg_half_sq_convex.2 ha (ha.trans hab) ht1 ht0 (by ring)
            have harg : (1 - t) • a + t • b = u := by
                simp only [smul_eq_mul, t]; field_simp [hpos.ne']; ring
            rw [harg] at hconv
            refine hconv.trans_eq ?_
            simp only [smul_eq_mul, t]; field_simp [hpos.ne']; ring
        have hint := intervalIntegral.integral_mono_on (μ := volume) hab
            ((by fun_prop : Continuous fun u => exp (-(u ^ 2 / 2))).intervalIntegrable a b)
            ((by fun_prop : Continuous fun u => exp (-(a ^ 2 / 2)) + (exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2))) / (b - a) * (u - a)).intervalIntegrable a b)
            hsec
        have hlin : ∫ u in a..b, (exp (-(a ^ 2 / 2)) + (exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2))) / (b - a) * (u - a)) =
                ((exp (-(a ^ 2 / 2)) + exp (-(b ^ 2 / 2))) / 2) * (b - a) := by
            have hanti : ∀ x ∈ uIcc a b, HasDerivAt
                    (fun t => exp (-(a ^ 2 / 2)) * t + (exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2))) / (b - a) * ((t - a) ^ 2 / 2))
                    (exp (-(a ^ 2 / 2)) + (exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2))) / (b - a) * (x - a)) x := fun x _ => by
                have h1 := ((((hasDerivAt_id' x).sub_const a).pow 2).div_const 2).const_mul ((exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2))) / (b - a))
                have h2 := (hasDerivAt_id' x).const_mul (exp (-(a ^ 2 / 2)))
                convert h2.add h1 using 1; ring
            rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hanti
                ((by fun_prop : Continuous fun u => exp (-(a ^ 2 / 2)) + (exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2))) / (b - a) * (u - a)).intervalIntegrable a b)]
            field_simp [hpos.ne']; ring
        linarith only [hint, hlin]

private theorem expGaussDn_le {y c_dn c_up : ℕ} {c : ℝ}
        (hc_lo : sval (c_dn : ℤ) ≤ c) (hc_hi : c ≤ sval (c_up : ℤ)) :
        sval (expGaussDn y c_dn c_up : ℤ) ≤ exp (-((sval (y : ℤ) - c) ^ 2 / 2)) := by
    unfold expGaussDn
    set d := max (natDist y c_dn) (natDist y c_up)
    have hd : |sval (y : ℤ) - c| ≤ sval (d : ℤ) := by
        have h1 : |sval (y : ℤ) - sval (c_dn : ℤ)| ≤ sval (d : ℤ) := by
            rw [← sval_natDist]; exact sval_le (Int.ofNat_le.mpr (le_max_left _ _))
        have h2 : |sval (y : ℤ) - sval (c_up : ℤ)| ≤ sval (d : ℤ) := by
            rw [← sval_natDist]; exact sval_le (Int.ofNat_le.mpr (le_max_right _ _))
        rw [abs_le] at h1 h2 ⊢
        constructor <;> linarith only [hc_lo, hc_hi, h1.2, h2.1]
    have hsq : (sval (y : ℤ) - c) ^ 2 / 2 ≤ sval (cdiv (nmulUp d d) 2 : ℤ) := by
        have h1 : (sval (y : ℤ) - c) ^ 2 ≤ sval (nmulUp d d : ℤ) := by
            rw [← sq_abs, sq]
            exact (mul_le_mul hd hd (abs_nonneg _) (sval_nat_nonneg d)).trans (le_nmulUp d d)
        have hc := le_sval_cdiv (nmulUp d d) 2 (by norm_num); rw [Nat.cast_ofNat] at hc
        linarith only [h1, hc]
    exact (nexpNegDn_le _).trans (exp_le_exp.mpr (by linarith only [hsq]))

private theorem le_expGaussUp {y c_dn c_up : ℕ} {c : ℝ}
        (hc_lo : sval (c_dn : ℤ) ≤ c) (hc_hi : c ≤ sval (c_up : ℤ)) :
        exp (-((sval (y : ℤ) - c) ^ 2 / 2)) ≤ sval (expGaussUp y c_dn c_up : ℤ) := by
    unfold expGaussUp
    set d := if Nat.ble y c_dn then Nat.sub c_dn y
             else if Nat.ble c_up y then Nat.sub y c_up else 0
    have hd : sval (d : ℤ) ≤ |sval (y : ℤ) - c| := by
        dsimp only [d]
        split_ifs with h1 h2
        · have hle : y ≤ c_dn := Nat.ble_eq.mp h1
          rw [sval_natSub hle]
          have hle' : sval (y : ℤ) ≤ c := (sval_le (Int.ofNat_le.mpr hle)).trans hc_lo
          rw [abs_of_nonpos (sub_nonpos.mpr hle')]; linarith only [hc_lo]
        · have hle : c_up ≤ y := Nat.ble_eq.mp h2
          rw [sval_natSub hle]
          have hle' : c ≤ sval (y : ℤ) := hc_hi.trans (sval_le (Int.ofNat_le.mpr hle))
          rw [abs_of_nonneg (sub_nonneg.mpr hle')]; linarith only [hc_hi]
        · rw [sval_natZero]; exact abs_nonneg _
    have hsq : sval (Nat.div (nmulDn d d) 2 : ℤ) ≤ (sval (y : ℤ) - c) ^ 2 / 2 := by
        have h1 : sval (nmulDn d d : ℤ) ≤ (sval (y : ℤ) - c) ^ 2 := by
            rw [← sq_abs, sq]
            exact (nmulDn_le d d).trans (mul_le_mul hd hd (sval_nat_nonneg d) (abs_nonneg _))
        have h2 := sval_natDiv_le (nmulDn d d) 2 (by norm_num); rw [Nat.cast_ofNat] at h2
        linarith only [h1, h2]
    exact (exp_le_exp.mpr (by linarith only [hsq])).trans (le_nexpNegUp _)

private theorem weightBounds_spec {P : Spec} {c b2 dmin thresh : ℝ} (hV : P.Valid c b2 dmin thresh)
        {y0 h : ℕ} (heven : h % 2 = 0) :
        let wb := weightBounds P y0 (Nat.add y0 h)
        sval (nmulDn wb.1 h : ℤ) ≤
            ∫ y in sval (y0 : ℤ)..sval (Nat.add y0 h : ℤ), (phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2)) ∧
        ∫ y in sval (y0 : ℤ)..sval (Nat.add y0 h : ℤ), (phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2)) ≤
            sval (nmulUp wb.2 h : ℤ) := by
    have hlen : sval (Nat.add y0 h : ℤ) - sval (y0 : ℤ) = sval (h : ℤ) := by
        rw [sval_natAdd]; ring
    have hle : sval (y0 : ℤ) ≤ sval (Nat.add y0 h : ℤ) := by
        rw [sval_natAdd]; linarith only [sval_nat_nonneg h]
    have hpref_nn : 0 ≤ phi 0 * exp (c ^ 2) := mul_nonneg (phi_pos 0).le (exp_pos _).le
    rw [intervalIntegral.integral_const_mul]
    unfold weightBounds
    by_cases hconv : Nat.ble Y_CONV y0 = true
    · rw [if_pos hconv]; dsimp only
      have hy0_ge : Y_CONV ≤ y0 := Nat.ble_eq.mp hconv
      have h15 : (3 / 2 : ℝ) ≤ sval (y0 : ℤ) := by
          have : sval (Y_CONV : ℤ) = 3 / 2 := by unfold sval Y_CONV; norm_num
          rw [← this]; exact sval_le (Int.ofNat_le.mpr hy0_ge)
      have ha1 : 1 ≤ sval (y0 : ℤ) - c := by linarith only [h15, hV.c_small]
      have hshift : ∫ y in sval (y0 : ℤ)..sval (Nat.add y0 h : ℤ), exp (-((y - c) ^ 2 / 2)) =
              ∫ u in (sval (y0 : ℤ) - c)..(sval (Nat.add y0 h : ℤ) - c), exp (-(u ^ 2 / 2)) :=
          intervalIntegral.integral_comp_sub_right (fun u => exp (-(u ^ 2 / 2))) c
      rw [hshift]
      obtain ⟨hlo_c, hhi_c⟩ := integral_exp_convex_bounds ha1
          (by linarith only [hle] : sval (y0 : ℤ) - c ≤ sval (Nat.add y0 h : ℤ) - c)
      have hsub_len : (sval (Nat.add y0 h : ℤ) - c) - (sval (y0 : ℤ) - c) = sval (h : ℤ) := by linarith only [hlen]
      rw [hsub_len] at hlo_c hhi_c
      set ym := Nat.shiftRight (Nat.add y0 (Nat.add y0 h)) 1
      have hym_eq : sval (ym : ℤ) - c = ((sval (y0 : ℤ) - c) + (sval (Nat.add y0 h : ℤ) - c)) / 2 := by
          have hsh : ym = (y0 + (y0 + h)) / 2 := by
              change (y0 + (y0 + h)) >>> 1 = _; simp only [Nat.shiftRight_eq_div_pow, pow_one]
          have h2ym : 2 * ym = y0 + (y0 + h) := by rw [hsh]; omega
          have h2s : 2 * sval (ym : ℤ) = sval (y0 : ℤ) + sval (Nat.add y0 h : ℤ) := by
              have hcast : sval ((2 * ym : ℕ) : ℤ) = sval ((y0 + (y0 + h) : ℕ) : ℤ) := by rw [h2ym]
              rw [show sval ((2 * ym : ℕ) : ℤ) = 2 * sval (ym : ℤ) by unfold sval; push_cast; ring,
                  Nat.cast_add, sval_add] at hcast
              exact hcast
          linarith only [h2s]
      constructor
      · have he_dn := expGaussDn_le (y := ym) hV.c_lo hV.c_hi
        rw [hym_eq] at he_dn
        have hw_dn : sval (nmulDn P.pref_dn (expGaussDn ym P.c_dn P.c_up) : ℤ) ≤
                (phi 0 * exp (c ^ 2)) * exp (-((((sval (y0 : ℤ) - c) + (sval (Nat.add y0 h : ℤ) - c)) / 2) ^ 2 / 2)) :=
            (nmulDn_le _ _).trans (mul_le_mul hV.pref_lo he_dn (sval_nat_nonneg _) hpref_nn)
        have h1 : sval (nmulDn (nmulDn P.pref_dn (expGaussDn ym P.c_dn P.c_up)) h : ℤ) ≤
                ((phi 0 * exp (c ^ 2)) * exp (-((((sval (y0 : ℤ) - c) + (sval (Nat.add y0 h : ℤ) - c)) / 2) ^ 2 / 2))) * sval (h : ℤ) :=
            (nmulDn_le _ _).trans (mul_le_mul_of_nonneg_right hw_dn (sval_nat_nonneg h))
        have h2 := mul_le_mul_of_nonneg_left hlo_c hpref_nn
        linarith only [h1, h2]
      · have he0 := le_expGaussUp (y := y0) hV.c_lo hV.c_hi
        have he1 := le_expGaussUp (y := Nat.add y0 h) hV.c_lo hV.c_hi
        have havg : (exp (-((sval (y0 : ℤ) - c) ^ 2 / 2)) + exp (-((sval (Nat.add y0 h : ℤ) - c) ^ 2 / 2))) / 2 ≤
                sval (cdiv (Nat.add (expGaussUp y0 P.c_dn P.c_up) (expGaussUp (Nat.add y0 h) P.c_dn P.c_up)) 2 : ℤ) := by
            have hc := le_sval_cdiv (Nat.add (expGaussUp y0 P.c_dn P.c_up) (expGaussUp (Nat.add y0 h) P.c_dn P.c_up)) 2 (by norm_num)
            rw [Nat.cast_ofNat, sval_natAdd] at hc; linarith only [he0, he1, hc]
        have hw_up : (phi 0 * exp (c ^ 2)) *
                ((exp (-((sval (y0 : ℤ) - c) ^ 2 / 2)) + exp (-((sval (Nat.add y0 h : ℤ) - c) ^ 2 / 2))) / 2) ≤
                sval (nmulUp P.pref_up (cdiv (Nat.add (expGaussUp y0 P.c_dn P.c_up)
                    (expGaussUp (Nat.add y0 h) P.c_dn P.c_up)) 2) : ℤ) :=
            (mul_le_mul hV.pref_hi havg (by positivity) (sval_nat_nonneg _)).trans (le_nmulUp _ _)
        have h1 : (phi 0 * exp (c ^ 2)) * ∫ u in (sval (y0 : ℤ) - c)..(sval (Nat.add y0 h : ℤ) - c), exp (-(u ^ 2 / 2)) ≤
                ((phi 0 * exp (c ^ 2)) * ((exp (-((sval (y0 : ℤ) - c) ^ 2 / 2)) + exp (-((sval (Nat.add y0 h : ℤ) - c) ^ 2 / 2))) / 2)) * sval (h : ℤ) := by
            have := mul_le_mul_of_nonneg_left hhi_c hpref_nn; linarith only [this]
        exact h1.trans ((mul_le_mul_of_nonneg_right hw_up (sval_nat_nonneg h)).trans (le_nmulUp _ _))
    · rw [if_neg hconv]; dsimp only
      set y1 := Nat.add y0 h
      set dist_min := if Nat.ble y1 P.c_dn then Nat.sub P.c_dn y1
                      else if Nat.ble P.c_up y0 then Nat.sub y0 P.c_up else 0
      set dist_max := max (max (natDist y0 P.c_up) (natDist y1 P.c_dn))
                          (max (natDist y0 P.c_dn) (natDist y1 P.c_up))
      have hpt_dn : ∀ y ∈ Icc (sval (y0 : ℤ)) (sval (y1 : ℤ)),
              sval (nexpNegDn (cdiv (nmulUp dist_max dist_max) 2) : ℤ) ≤ exp (-((y - c) ^ 2 / 2)) := fun y hy => by
          have hd : |y - c| ≤ sval (dist_max : ℤ) := by
              have h0u : |sval (y0 : ℤ) - sval (P.c_up : ℤ)| ≤ sval (dist_max : ℤ) := by
                  rw [← sval_natDist]; exact sval_le (Int.ofNat_le.mpr ((le_max_left _ _).trans (le_max_left _ _)))
              have h1d : |sval (y1 : ℤ) - sval (P.c_dn : ℤ)| ≤ sval (dist_max : ℤ) := by
                  rw [← sval_natDist]; exact sval_le (Int.ofNat_le.mpr ((le_max_right _ _).trans (le_max_left _ _)))
              rw [abs_le] at h0u h1d ⊢
              constructor <;> linarith only [hy.1, hy.2, hV.c_lo, hV.c_hi, h0u.1, h1d.2]
          have hsq : (y - c) ^ 2 / 2 ≤ sval (cdiv (nmulUp dist_max dist_max) 2 : ℤ) := by
              have h1 : (y - c) ^ 2 ≤ sval (nmulUp dist_max dist_max : ℤ) := by
                  rw [← sq_abs, sq]
                  exact (mul_le_mul hd hd (abs_nonneg _) (sval_nat_nonneg _)).trans (le_nmulUp _ _)
              have hc := le_sval_cdiv (nmulUp dist_max dist_max) 2 (by norm_num); rw [Nat.cast_ofNat] at hc
              linarith only [h1, hc]
          exact (nexpNegDn_le _).trans (exp_le_exp.mpr (by linarith only [hsq]))
      have hpt_up : ∀ y ∈ Icc (sval (y0 : ℤ)) (sval (y1 : ℤ)),
              exp (-((y - c) ^ 2 / 2)) ≤ sval (nexpNegUp (Nat.div (nmulDn dist_min dist_min) 2) : ℤ) := fun y hy => by
          have hd : sval (dist_min : ℤ) ≤ |y - c| := by
              unfold dist_min
              split_ifs with h1 h2
              · have hle' : y1 ≤ P.c_dn := Nat.ble_eq.mp h1
                rw [sval_natSub hle']
                have hyc : y ≤ c := hy.2.trans ((sval_le (Int.ofNat_le.mpr hle')).trans hV.c_lo)
                rw [abs_of_nonpos (sub_nonpos.mpr hyc)]; linarith only [hy.2, hV.c_lo]
              · have hle' : P.c_up ≤ y0 := Nat.ble_eq.mp h2
                rw [sval_natSub hle']
                have hcy : c ≤ y := hV.c_hi.trans ((sval_le (Int.ofNat_le.mpr hle')).trans hy.1)
                rw [abs_of_nonneg (sub_nonneg.mpr hcy)]; linarith only [hy.1, hV.c_hi]
              · rw [sval_natZero]; exact abs_nonneg _
          have hsq : sval (Nat.div (nmulDn dist_min dist_min) 2 : ℤ) ≤ (y - c) ^ 2 / 2 := by
              have h1 : sval (nmulDn dist_min dist_min : ℤ) ≤ (y - c) ^ 2 := by
                  rw [← sq_abs, sq]
                  exact (nmulDn_le _ _).trans (mul_le_mul hd hd (sval_nat_nonneg _) (abs_nonneg _))
              have h2 := sval_natDiv_le (nmulDn dist_min dist_min) 2 (by norm_num); rw [Nat.cast_ofNat] at h2
              linarith only [h1, h2]
          exact (exp_le_exp.mpr (by linarith only [hsq])).trans (le_nexpNegUp _)
      constructor
      · have hint := intervalIntegral.integral_mono_on (μ := volume) hle
            (intervalIntegrable_const)
            ((by fun_prop : Continuous fun y => exp (-((y - c) ^ 2 / 2))).intervalIntegrable _ _) hpt_dn
        rw [intervalIntegral.integral_const, smul_eq_mul, hlen] at hint
        have hw_dn := (nmulDn_le P.pref_dn (nexpNegDn (cdiv (nmulUp dist_max dist_max) 2))).trans
            (mul_le_mul_of_nonneg_right hV.pref_lo (sval_nat_nonneg _))
        have h1 := (nmulDn_le _ h).trans (mul_le_mul_of_nonneg_right hw_dn (sval_nat_nonneg h))
        have h2 := mul_le_mul_of_nonneg_left hint hpref_nn
        linarith only [h1, h2]
      · have hint := intervalIntegral.integral_mono_on (μ := volume) hle
            ((by fun_prop : Continuous fun y => exp (-((y - c) ^ 2 / 2))).intervalIntegrable _ _)
            (intervalIntegrable_const) hpt_up
        rw [intervalIntegral.integral_const, smul_eq_mul, hlen] at hint
        have hw_up : phi 0 * exp (c ^ 2) * sval (nexpNegUp (Nat.div (nmulDn dist_min dist_min) 2) : ℤ) ≤
                sval (nmulUp P.pref_up (nexpNegUp (Nat.div (nmulDn dist_min dist_min) 2)) : ℤ) :=
            (mul_le_mul_of_nonneg_right hV.pref_hi (sval_nat_nonneg _)).trans (le_nmulUp _ _)
        have h1 := mul_le_mul_of_nonneg_left hint hpref_nn
        have h2 := (mul_le_mul_of_nonneg_right hw_up (sval_nat_nonneg h)).trans (le_nmulUp _ _)
        linarith only [h1, h2]

private theorem cellIntegralDn_spec {w_dn w_up h : ℕ} {p_lo : ℤ} {a b : ℝ} {W P : ℝ → ℝ}
        (hab : a ≤ b) (hW_cont : Continuous W) (hP_cont : Continuous P)
        (hW_nn : ∀ y, 0 ≤ W y)
        (hw_dn : sval (nmulDn w_dn h : ℤ) ≤ ∫ y in a..b, W y)
        (hw_up : ∫ y in a..b, W y ≤ sval (nmulUp w_up h : ℤ))
        (hp : ∀ y ∈ Icc a b, sval p_lo ≤ P y) :
        sval (cellIntegralDn w_dn w_up h p_lo) ≤ ∫ y in a..b, W y * P y ∧
        ∀ x ∈ Icc a b, min 0 (sval (cellIntegralDn w_dn w_up h p_lo)) ≤ ∫ y in a..x, W y * P y := by
    cases p_lo with
    | ofNat n =>
        unfold cellIntegralDn
        have hnn : ∀ y ∈ Icc a b, 0 ≤ W y * P y := fun y hy =>
            mul_nonneg (hW_nn y) ((sval_nat_nonneg n).trans (hp y hy))
        have hfull : sval (nmulDn (nmulDn w_dn h) n : ℤ) ≤ ∫ y in a..b, W y * P y := by
            have h1 := intervalIntegral.integral_mono_on (μ := volume) hab
                ((hW_cont.mul continuous_const).intervalIntegrable a b)
                ((hW_cont.mul hP_cont).intervalIntegrable a b)
                fun y hy => mul_le_mul_of_nonneg_left (hp y hy) (hW_nn y)
            rw [intervalIntegral.integral_mul_const] at h1
            exact ((nmulDn_le _ _).trans (mul_le_mul_of_nonneg_right hw_dn (sval_nat_nonneg n))).trans h1
        refine ⟨hfull, fun x hx => ?_⟩
        have h0 : 0 ≤ ∫ y in a..x, W y * P y :=
            intervalIntegral.integral_nonneg hx.1 fun y hy => hnn y ⟨hy.1, hy.2.trans hx.2⟩
        exact (min_le_left _ _).trans h0
    | negSucc k =>
        unfold cellIntegralDn
        set m := Nat.add k 1
        have hp' : ∀ y ∈ Icc a b, -sval (m : ℤ) ≤ P y := fun y hy => by
            have heq : sval (Int.negSucc k) = -sval (m : ℤ) := by
                change sval (-((k + 1 : ℕ) : ℤ)) = -sval ((k + 1 : ℕ) : ℤ); exact sval_neg _
            rw [← heq]; exact hp y hy
        have hpart : ∀ x ∈ Icc a b, -sval (nmulUp (nmulUp w_up h) m : ℤ) ≤ ∫ y in a..x, W y * P y := fun x hx => by
            have h1 := intervalIntegral.integral_mono_on (μ := volume) hx.1
                ((hW_cont.mul continuous_const).intervalIntegrable a x)
                ((hW_cont.mul hP_cont).intervalIntegrable a x)
                fun y hy => mul_le_mul_of_nonneg_left (hp' y ⟨hy.1, hy.2.trans hx.2⟩) (hW_nn y)
            rw [intervalIntegral.integral_mul_const] at h1
            have hW_sub : ∫ y in a..x, W y ≤ ∫ y in a..b, W y := by
                have hsplit := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
                    (hW_cont.intervalIntegrable a x) (hW_cont.intervalIntegrable x b)
                have hrest : 0 ≤ ∫ y in x..b, W y := intervalIntegral.integral_nonneg hx.2 fun y _ => hW_nn y
                linarith only [hsplit, hrest]
            have hW_le := hW_sub.trans hw_up
            have hmul := (mul_le_mul_of_nonneg_right hW_le (sval_nat_nonneg m)).trans (le_nmulUp _ _)
            linarith only [h1, hmul]
        rw [sval_neg]
        exact ⟨hpart b ⟨hab, le_rfl⟩, fun x hx => (min_le_right _ _).trans (hpart x hx)⟩

private theorem foldN_spec {F : ℝ → ℝ} (hF : Continuous F) (f : ℕ → ℤ)
        {yStart h : ℝ} (i0 n : ℕ) (acc mn : ℤ) (I0 : ℝ)
        (hacc : sval acc ≤ I0) (hmn : sval mn ≤ I0)
        (hcell : ∀ j, i0 ≤ j → j < i0 + n →
            sval (f j) ≤ ∫ y in (yStart + (j : ℝ) * h)..(yStart + ((j + 1 : ℕ) : ℝ) * h), F y ∧
            ∀ x ∈ Icc (yStart + (j : ℝ) * h) (yStart + ((j + 1 : ℕ) : ℝ) * h),
                min 0 (sval (f j)) ≤ ∫ y in (yStart + (j : ℝ) * h)..x, F y) :
        let res := foldN f i0 n (acc, mn)
        sval res.1 ≤ I0 + ∫ y in (yStart + (i0 : ℝ) * h)..(yStart + ((i0 + n : ℕ) : ℝ) * h), F y ∧
        sval res.2 ≤ sval mn ∧
        ∀ x ∈ Icc (yStart + (i0 : ℝ) * h) (yStart + ((i0 + n : ℕ) : ℝ) * h),
            sval res.2 ≤ I0 + ∫ y in (yStart + (i0 : ℝ) * h)..x, F y := by
    induction n generalizing i0 acc mn I0 with
    | zero =>
        simp only [foldN, intervalIntegral.integral_same, add_zero]
        refine ⟨hacc, le_rfl, fun x hx => ?_⟩
        have hxe : x = yStart + (i0 : ℝ) * h := le_antisymm hx.2 hx.1
        rw [hxe, intervalIntegral.integral_same, add_zero]; exact hmn
    | succ m ih =>
        dsimp only [foldN]
        have h0 := hcell i0 le_rfl (by omega)
        set yA := yStart + (i0 : ℝ) * h
        set yB := yStart + ((i0 + 1 : ℕ) : ℝ) * h
        set I1 := I0 + ∫ y in yA..yB, F y
        have hacc' : sval (acc + f i0) ≤ I1 := by rw [sval_add]; linarith only [hacc, h0.1]
        have hmn' : sval (min mn (acc + f i0)) ≤ I1 :=
            (sval_le (min_le_right _ _)).trans hacc'
        obtain ⟨hih_acc, hih_mn, hih_part⟩ := ih (i0 + 1) (acc + f i0) (min mn (acc + f i0)) I1
            hacc' hmn' (fun j hj1 hj2 => hcell j (by omega) (by omega))
        have hlen_eq : i0 + 1 + m = i0 + (m + 1) := by omega
        rw [hlen_eq] at hih_acc hih_part
        have hsplit := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
            (hF.intervalIntegrable yA yB) (hF.intervalIntegrable yB (yStart + ((i0 + (m + 1) : ℕ) : ℝ) * h))
        refine ⟨by linarith only [hih_acc, hsplit],
                hih_mn.trans (sval_le (min_le_left _ _)),
                fun x hx => ?_⟩
        rcases le_total x yB with hle | hge
        · have hpart := h0.2 x ⟨hx.1, hle⟩
          have h1 : sval (min mn (acc + f i0)) ≤ I0 + ∫ y in yA..x, F y := by
              rcases le_total 0 (sval (f i0)) with hf | hf
              · rw [min_eq_left hf] at hpart
                exact ((sval_le (min_le_left _ _)).trans hmn).trans (by linarith only [hpart])
              · rw [min_eq_right hf] at hpart
                have hle_m : sval (min mn (acc + f i0)) ≤ sval (acc + f i0) := sval_le (min_le_right _ _)
                rw [sval_add] at hle_m; linarith only [hle_m, hacc, hpart]
          exact hih_mn.trans h1
        · have hsplit_x := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
              (hF.intervalIntegrable yA yB) (hF.intervalIntegrable yB x)
          have hp := hih_part x ⟨hge, hx.2⟩
          linarith only [hp, hsplit_x]

private theorem foldBlocks_spec {F : ℝ → ℝ} (hF : Continuous F) (blk : ℕ → ℤ × ℤ → ℤ × ℤ)
        (k0 n : ℕ) (acc mn : ℤ) (I0 : ℝ)
        (hacc : sval acc ≤ I0) (hmn : sval mn ≤ I0)
        (hblk : ∀ k, k0 ≤ k → k < k0 + n → ∀ (a m : ℤ) (I : ℝ), sval a ≤ I → sval m ≤ I →
            let res := blk k (a, m)
            sval res.1 ≤ I + ∫ y in ((k : ℝ) / 4)..(((k + 1 : ℕ) : ℝ) / 4), F y ∧
            sval res.2 ≤ sval m ∧
            ∀ x ∈ Icc ((k : ℝ) / 4) (((k + 1 : ℕ) : ℝ) / 4),
                sval res.2 ≤ I + ∫ y in ((k : ℝ) / 4)..x, F y) :
        let res := foldBlocks blk k0 n (acc, mn)
        sval res.1 ≤ I0 + ∫ y in ((k0 : ℝ) / 4)..(((k0 + n : ℕ) : ℝ) / 4), F y ∧
        sval res.2 ≤ sval mn ∧
        ∀ x ∈ Icc ((k0 : ℝ) / 4) (((k0 + n : ℕ) : ℝ) / 4),
            sval res.2 ≤ I0 + ∫ y in ((k0 : ℝ) / 4)..x, F y := by
    induction n generalizing k0 acc mn I0 with
    | zero =>
        simp only [foldBlocks, intervalIntegral.integral_same, add_zero]
        refine ⟨hacc, le_rfl, fun x hx => ?_⟩
        have hxe : x = (k0 : ℝ) / 4 := le_antisymm hx.2 hx.1
        rw [hxe, intervalIntegral.integral_same, add_zero]; exact hmn
    | succ m ih =>
        dsimp only [foldBlocks]
        obtain ⟨hb_acc, hb_mn, hb_part⟩ := hblk k0 le_rfl (by omega) acc mn I0 hacc hmn
        set r1 := blk k0 (acc, mn)
        set I1 := I0 + ∫ y in ((k0 : ℝ) / 4)..(((k0 + 1 : ℕ) : ℝ) / 4), F y
        have hr1_mn : sval r1.2 ≤ I1 := hb_part (((k0 + 1 : ℕ) : ℝ) / 4) ⟨by
            have : (k0 : ℝ) ≤ (k0 + 1 : ℕ) := by exact_mod_cast Nat.le_succ k0
            linarith only [this], le_rfl⟩
        obtain ⟨hih_acc, hih_mn, hih_part⟩ := ih (k0 + 1) r1.1 r1.2 I1 hb_acc hr1_mn
            (fun k hk1 hk2 => hblk k (by omega) (by omega))
        have hlen_eq : k0 + 1 + m = k0 + (m + 1) := by omega
        rw [hlen_eq] at hih_acc hih_part
        have hsplit := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
            (hF.intervalIntegrable ((k0 : ℝ) / 4) (((k0 + 1 : ℕ) : ℝ) / 4))
            (hF.intervalIntegrable (((k0 + 1 : ℕ) : ℝ) / 4) (((k0 + (m + 1) : ℕ) : ℝ) / 4))
        refine ⟨by linarith only [hih_acc, hsplit], hih_mn.trans hb_mn, fun x hx => ?_⟩
        rcases le_total x (((k0 + 1 : ℕ) : ℝ) / 4) with hle | hge
        · exact hih_mn.trans (hb_part x ⟨hx.1, hle⟩)
        · have hsplit_x := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
              (hF.intervalIntegrable ((k0 : ℝ) / 4) (((k0 + 1 : ℕ) : ℝ) / 4))
              (hF.intervalIntegrable (((k0 + 1 : ℕ) : ℝ) / 4) x)
          have hp := hih_part x ⟨hge, hx.2⟩
          linarith only [hp, hsplit_x]

/-! ### Section 5: Box soundness, tree induction, and final theorems -/

private theorem sub_step_props {sp : ℕ} (hsp : sp ≤ 8) :
        Nat.shiftRight Q_STEP sp % 2 = 0 ∧
        ((Nat.shiftLeft 1 sp : ℕ) : ℝ) * sval (Nat.shiftRight Q_STEP sp : ℤ) = 1 / 4 := by
    have hsh_n : Nat.shiftLeft 1 sp = 2 ^ sp := by
        change 1 <<< sp = _; rw [Nat.shiftLeft_eq, one_mul]
    have hsh_h : Nat.shiftRight Q_STEP sp = 2 ^ (28 - sp) := by
        change 268435456 >>> sp = _
        rw [Nat.shiftRight_eq_div_pow]
        have h28 : (268435456 : ℕ) = 2 ^ 28 := by norm_num
        rw [h28, Nat.pow_div (by omega : sp ≤ 28) (by norm_num)]
    constructor
    · rw [hsh_h]
      have : 2 ^ (28 - sp) = 2 * 2 ^ (28 - sp - 1) := by
          conv_lhs => rw [show 28 - sp = (28 - sp - 1) + 1 by omega, pow_succ']
      rw [this]; omega
    · rw [hsh_n, hsh_h]; unfold sval; push_cast
      rw [mul_div_assoc', ← pow_add, show sp + (28 - sp) = 28 by omega]; norm_num

private theorem blockSubPow_le (t0f t1f m_sub k : ℕ) (hm : m_sub ≤ 8) :
        blockSubPow t0f t1f m_sub k ≤ 8 := by
    unfold blockSubPow; dsimp only; split_ifs <;> omega

private theorem cellDelta_spec {P : Spec} {c b2 dmin thresh : ℝ} (hV : P.Valid c b2 dmin thresh)
        {t0f t1f d0f d1f y0 h : ℕ} {t d : ℝ} (hh_even : h % 2 = 0)
        (ht0f : sval (t0f : ℤ) ≤ t) (ht1f : t ≤ sval (t1f : ℤ))
        (hd0f : sval (d0f : ℤ) ≤ d) (hd1f : d ≤ sval (d1f : ℤ)) :
        sval (cellDelta P t0f t1f d0f d1f y0 h) ≤
            ∫ y in sval (y0 : ℤ)..sval (Nat.add y0 h : ℤ),
                ((phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))) * genPane c b2 dmin t d y ∧
        ∀ x ∈ Icc (sval (y0 : ℤ)) (sval (Nat.add y0 h : ℤ)),
            min 0 (sval (cellDelta P t0f t1f d0f d1f y0 h)) ≤
                ∫ y in sval (y0 : ℤ)..x,
                    ((phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))) * genPane c b2 dmin t d y := by
    unfold cellDelta
    have hW_cont : Continuous fun y => (phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2)) := by fun_prop
    have hG_cont : Continuous (genPane c b2 dmin t d) := genPane_continuous c b2 dmin t d
    have hW_nn : ∀ y, 0 ≤ (phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2)) :=
        fun y => mul_nonneg (mul_nonneg (phi_pos 0).le (exp_pos _).le) (exp_pos _).le
    obtain ⟨hw_dn, hw_up⟩ := weightBounds_spec hV (y0 := y0) hh_even
    have hab : sval (y0 : ℤ) ≤ sval (Nat.add y0 h : ℤ) := by
        rw [sval_natAdd]; linarith only [sval_nat_nonneg h]
    exact cellIntegralDn_spec hab hW_cont hG_cont hW_nn hw_dn hw_up
        (fun y hy => paneCellDn_le hV ht0f ht1f hd0f hd1f hy)

private theorem leInt_spec {a b : ℤ} (h : leInt a b = true) : a ≤ b :=
    of_decide_eq_true h

private theorem runBlock_aux {P : Spec} {c b2 dmin thresh : ℝ} (hV : P.Valid c b2 dmin thresh)
        {t0f t1f d0f d1f yA n h k : ℕ} {t d : ℝ}
        (ht0f : sval (t0f : ℤ) ≤ t) (ht1f : t ≤ sval (t1f : ℤ))
        (hd0f : sval (d0f : ℤ) ≤ d) (hd1f : d ≤ sval (d1f : ℤ))
        (hh_even : h % 2 = 0) (hyA : sval (yA : ℤ) = (k : ℝ) / 4)
        (hnh : (n : ℝ) * sval (h : ℤ) = 1 / 4)
        (a m : ℤ) (I : ℝ) (ha : sval a ≤ I) (hm_I : sval m ≤ I) :
        let res := foldN (fun j => cellDelta P t0f t1f d0f d1f (Nat.add yA (Nat.mul j h)) h) 0 n (a, m)
        sval res.1 ≤ I + ∫ y in ((k : ℝ) / 4)..(((k + 1 : ℕ) : ℝ) / 4),
            ((phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))) * genPane c b2 dmin t d y ∧
        sval res.2 ≤ sval m ∧
        ∀ x ∈ Icc ((k : ℝ) / 4) (((k + 1 : ℕ) : ℝ) / 4),
            sval res.2 ≤ I + ∫ y in ((k : ℝ) / 4)..x,
                ((phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))) * genPane c b2 dmin t d y := by
    have hcont : Continuous fun y =>
            ((phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))) * genPane c b2 dmin t d y :=
        (by fun_prop : Continuous fun y => (phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))).mul
            (genPane_continuous c b2 dmin t d)
    have hcell : ∀ j, 0 ≤ j → j < 0 + n →
            sval (cellDelta P t0f t1f d0f d1f (Nat.add yA (Nat.mul j h)) h) ≤
                ∫ y in (sval (yA : ℤ) + (j : ℝ) * sval (h : ℤ))..(sval (yA : ℤ) + ((j + 1 : ℕ) : ℝ) * sval (h : ℤ)),
                    ((phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))) * genPane c b2 dmin t d y ∧
            ∀ x ∈ Icc (sval (yA : ℤ) + (j : ℝ) * sval (h : ℤ)) (sval (yA : ℤ) + ((j + 1 : ℕ) : ℝ) * sval (h : ℤ)),
                min 0 (sval (cellDelta P t0f t1f d0f d1f (Nat.add yA (Nat.mul j h)) h)) ≤
                    ∫ y in (sval (yA : ℤ) + (j : ℝ) * sval (h : ℤ))..x,
                        ((phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))) * genPane c b2 dmin t d y := by
        intro j _ _
        have hy0_eq : sval ((Nat.add yA (Nat.mul j h) : ℕ) : ℤ) =
                sval (yA : ℤ) + (j : ℝ) * sval (h : ℤ) := by
            rw [sval_natAdd, sval_natMul j h]
        have hy1_eq : sval ((Nat.add (Nat.add yA (Nat.mul j h)) h : ℕ) : ℤ) =
                sval (yA : ℤ) + ((j + 1 : ℕ) : ℝ) * sval (h : ℤ) := by
            rw [sval_natAdd, hy0_eq]; push_cast; ring
        rw [← hy0_eq, ← hy1_eq]
        exact cellDelta_spec hV hh_even ht0f ht1f hd0f hd1f
    have hfold := foldN_spec hcont
        (fun j => cellDelta P t0f t1f d0f d1f (Nat.add yA (Nat.mul j h)) h)
        0 n a m I ha hm_I hcell
    have hstart : sval (yA : ℤ) + ((0 : ℕ) : ℝ) * sval (h : ℤ) = (k : ℝ) / 4 := by
        rw [hyA]; simp
    have hend : sval (yA : ℤ) + ((0 + n : ℕ) : ℝ) * sval (h : ℤ) = ((k + 1 : ℕ) : ℝ) / 4 := by
        rw [hyA, zero_add, hnh]; push_cast; ring
    rw [hstart, hend] at hfold
    exact hfold

private theorem runBlock_spec {P : Spec} {c b2 dmin thresh : ℝ} (hV : P.Valid c b2 dmin thresh)
        {t0f t1f d0f d1f m_sub : ℕ} {t d : ℝ} (hm_le : m_sub ≤ 8)
        (ht0f : sval (t0f : ℤ) ≤ t) (ht1f : t ≤ sval (t1f : ℤ))
        (hd0f : sval (d0f : ℤ) ≤ d) (hd1f : d ≤ sval (d1f : ℤ))
        (k : ℕ) (a m : ℤ) (I : ℝ) (ha : sval a ≤ I) (hm_I : sval m ≤ I) :
        let res := runBlock P t0f t1f d0f d1f m_sub k (a, m)
        sval res.1 ≤ I + ∫ y in ((k : ℝ) / 4)..(((k + 1 : ℕ) : ℝ) / 4),
            ((phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))) * genPane c b2 dmin t d y ∧
        sval res.2 ≤ sval m ∧
        ∀ x ∈ Icc ((k : ℝ) / 4) (((k + 1 : ℕ) : ℝ) / 4),
            sval res.2 ≤ I + ∫ y in ((k : ℝ) / 4)..x,
                ((phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))) * genPane c b2 dmin t d y := by
    have hsp_le : blockSubPow t0f t1f m_sub k ≤ 8 := blockSubPow_le t0f t1f m_sub k hm_le
    obtain ⟨hh_even, hnh_real⟩ := sub_step_props hsp_le
    have hyA : sval ((Nat.mul k Q_STEP : ℕ) : ℤ) = (k : ℝ) / 4 := by
        rw [sval_natMul]
        have hq : sval (Q_STEP : ℤ) = 1 / 4 := by unfold sval Q_STEP; norm_num
        rw [hq]; ring
    exact runBlock_aux hV ht0f ht1f hd0f hd1f hh_even hyA hnh_real a m I ha hm_I

private theorem samePartials_of_foldBlocks {P : Spec} {c b2 dmin thresh : ℝ} (hV : P.Valid c b2 dmin thresh)
        {t0f t1f d0f d1f m_sub : ℕ} {t d : ℝ} (hm_le : m_sub ≤ 8)
        (ht0f : sval (t0f : ℤ) ≤ t) (ht1f : t ≤ sval (t1f : ℤ))
        (hd0f : sval (d0f : ℤ) ≤ d) (hd1f : d ≤ sval (d1f : ℤ))
        (nblk : ℕ) (hthresh : P.thresh_up ≤ (foldBlocks (runBlock P t0f t1f d0f d1f m_sub) 0 nblk (0, 0)).2) :
        ∀ x ∈ Icc (0 : ℝ) ((nblk : ℝ) / 4),
            thresh ≤ ∫ y in (0 : ℝ)..x, ((phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))) * genPane c b2 dmin t d y := by
    have hcont : Continuous fun y =>
            ((phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))) * genPane c b2 dmin t d y :=
        (by fun_prop : Continuous fun y => (phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))).mul
            (genPane_continuous c b2 dmin t d)
    have hall := foldBlocks_spec hcont (runBlock P t0f t1f d0f d1f m_sub) 0 nblk 0 0 0
        (by rw [sval_zero]) (by rw [sval_zero])
        (fun k _ _ a m I ha hm_I => runBlock_spec hV hm_le ht0f ht1f hd0f hd1f k a m I ha hm_I)
    intro x hx
    have hx' : x ∈ Icc (((0 : ℕ) : ℝ) / 4) (((0 + nblk : ℕ) : ℝ) / 4) := by
        simpa [Nat.cast_zero, zero_div, zero_add] using hx
    have hpx := hall.2.2 x hx'
    rw [Nat.cast_zero, zero_div, zero_add] at hpx
    exact hV.thresh_hi.trans ((sval_le hthresh).trans hpx)

private theorem samePartials_of_boxBody {P : Spec} {c b2 dmin thresh : ℝ} (hV : P.Valid c b2 dmin thresh)
        {t0f t1f d0f d1f m_sub : ℕ} {t d : ℝ} (hm_le : m_sub ≤ 8)
        (ht0f : sval (t0f : ℤ) ≤ t) (ht1f : t ≤ sval (t1f : ℤ))
        (hd0f : sval (d0f : ℤ) ≤ d) (hd1f : d ≤ sval (d1f : ℤ))
        (hchk : checkBoxBody P t0f t1f d0f d1f m_sub = true) :
        ∀ x ∈ Icc (0 : ℝ) 8,
            thresh ≤ ∫ y in (0 : ℝ)..x, ((phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))) * genPane c b2 dmin t d y := by
    have hthresh : P.thresh_up ≤ (foldBlocks (runBlock P t0f t1f d0f d1f m_sub) 0 32 (0, 0)).2 :=
        leInt_spec hchk
    have h := samePartials_of_foldBlocks hV hm_le ht0f ht1f hd0f hd1f 32 hthresh
    intro x hx
    exact h x ⟨hx.1, by norm_num; exact hx.2⟩

private theorem samePartials_of_box {P : Spec} {c b2 dmin thresh : ℝ} (hV : P.Valid c b2 dmin thresh)
        {t0 t1 d0 d1 m_sub : ℕ} {t d : ℝ}
        (ht0 : (t0 : ℝ) / 1000 ≤ t) (ht1 : t ≤ (t1 : ℝ) / 1000)
        (hd0 : (d0 : ℝ) / 8 ≤ d) (hd1 : d ≤ (d1 : ℝ) / 8)
        (hchk : checkBox P t0 t1 d0 d1 m_sub = true) :
        ∀ x ∈ Icc (0 : ℝ) 8,
            thresh ≤ ∫ y in (0 : ℝ)..x, ((phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))) * genPane c b2 dmin t d y := by
    unfold checkBox at hchk
    have hm_le : m_sub ≤ 8 := by
        by_contra h
        have hf : Nat.ble m_sub 8 = false := Bool.eq_false_iff.mpr fun hc => h (Nat.ble_eq.mp hc)
        simp [hf] at hchk
    rw [if_neg (by simp [Nat.ble_eq.mpr hm_le])] at hchk
    have ht0f : sval ((Nat.div (Nat.mul t0 N1) 1000 : ℕ) : ℤ) ≤ t := by
        have h := sval_natDiv_le (Nat.mul t0 N1) 1000 (by norm_num)
        rw [sval_natMul, sval_N1, mul_one, Nat.cast_ofNat] at h; exact h.trans ht0
    have ht1f : t ≤ sval (cdiv (Nat.mul t1 N1) 1000 : ℤ) := by
        have h := le_sval_cdiv (Nat.mul t1 N1) 1000 (by norm_num)
        rw [sval_natMul, sval_N1, mul_one, Nat.cast_ofNat] at h; exact ht1.trans h
    have hd0f : sval ((Nat.div (Nat.mul d0 N1) 8 : ℕ) : ℤ) ≤ d := by
        have h := sval_natDiv_le (Nat.mul d0 N1) 8 (by norm_num)
        rw [sval_natMul, sval_N1, mul_one, Nat.cast_ofNat] at h; exact h.trans hd0
    have hd1f : d ≤ sval (cdiv (Nat.mul d1 N1) 8 : ℤ) := by
        have h := le_sval_cdiv (Nat.mul d1 N1) 8 (by norm_num)
        rw [sval_natMul, sval_N1, mul_one, Nat.cast_ofNat] at h; exact hd1.trans h
    exact samePartials_of_boxBody hV hm_le ht0f ht1f hd0f hd1f hchk

private theorem samePartials_of_tree {P : Spec} {c b2 dmin thresh : ℝ} (hV : P.Valid c b2 dmin thresh)
        {t0 t1 d0 d1 : ℕ} {tree : CoverTree} {t d : ℝ}
        (ht0 : (t0 : ℝ) / 1000 ≤ t) (ht1 : t ≤ (t1 : ℝ) / 1000)
        (hd0 : (d0 : ℝ) / 8 ≤ d) (hd1 : d ≤ (d1 : ℝ) / 8)
        (hchk : checkTree P t0 t1 d0 d1 tree = true) :
        ∀ x ∈ Icc (0 : ℝ) 8,
            thresh ≤ ∫ y in (0 : ℝ)..x, ((phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2))) * genPane c b2 dmin t d y := by
    induction tree generalizing t0 t1 d0 d1 with
    | leaf m_sub =>
        exact samePartials_of_box hV ht0 ht1 hd0 hd1 hchk
    | splitT tm lo hi ih_lo ih_hi =>
        simp only [checkTree, Bool.and_eq_true] at hchk
        rcases le_total t ((tm : ℝ) / 1000) with hle | hge
        · exact ih_lo ht0 hle hd0 hd1 hchk.1.2
        · exact ih_hi hge ht1 hd0 hd1 hchk.2
    | splitD dm lo hi ih_lo ih_hi =>
        simp only [checkTree, Bool.and_eq_true] at hchk
        rcases le_total d ((dm : ℝ) / 8) with hle | hge
        · exact ih_lo ht0 ht1 hd0 hle hchk.1.2
        · exact ih_hi ht0 ht1 hge hd1 hchk.2

private theorem sqrt_two_pi_bounds :
        (2.5066282746310002 : ℝ) < Real.sqrt (2 * Real.pi) ∧
        Real.sqrt (2 * Real.pi) < 2.5066282746310008 := by
    constructor
    · rw [Real.lt_sqrt (by norm_num)]; nlinarith [Real.pi_gt_d20]
    · rw [Real.sqrt_lt' (by norm_num)]; nlinarith [Real.pi_lt_d20]

private theorem exp_pos_bounds {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1 / 5) :
        1 + x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24 ≤ exp x ∧
        exp x ≤ 1 + x + x ^ 2 / 2 + x ^ 3 / 6 + x ^ 4 / 24 + x ^ 5 / 100 := by
    constructor
    · have h := Real.sum_le_exp_of_nonneg hx0 5
      simp [Finset.sum_range_succ, Nat.factorial] at h; linarith
    · have h := Real.exp_bound (x := x) (by rw [abs_of_nonneg hx0]; linarith) (n := 5) (by norm_num)
      simp [Finset.sum_range_succ, Nat.factorial] at h
      rw [abs_le] at h
      have hrem : |x| ^ 5 * (6 / (120 * 5)) ≤ x ^ 5 / 100 := by
          rw [abs_of_nonneg hx0]; nlinarith [pow_nonneg hx0 5]
      linarith only [h.2, hrem]

private theorem sameSpec_valid : sameSpec.Valid 0.362 0.032761 5.125 (-0.155) := by
    obtain ⟨hsp_lo, hsp_hi⟩ := sqrt_two_pi_bounds
    have hphi0 : phi 0 = (Real.sqrt (2 * Real.pi))⁻¹ := by
        simp [phi, ProbabilityTheory.gaussianPDFReal]
    have hexp := exp_pos_bounds (x := (0.362 : ℝ) ^ 2) (by norm_num) (by norm_num)
    refine ⟨by unfold sval sameSpec; norm_num,
            by unfold sval sameSpec; norm_num,
            by norm_num, by norm_num,
            by unfold sval sameSpec; norm_num,
            by decide,
            by norm_num,
            by unfold sval sameSpec; norm_num,
            by unfold sval sameSpec; norm_num,
            by norm_num,
            by decide,
            ?_, ?_,
            by unfold sval sameSpec; norm_num⟩
    · rw [hphi0]
      have h1 : (2.5066282746310008 : ℝ)⁻¹ < (Real.sqrt (2 * Real.pi))⁻¹ :=
          inv_strictAnti₀ (Real.sqrt_pos.mpr (by positivity)) hsp_hi
      have h2 : sval (sameSpec.pref_dn : ℤ) ≤
              (2.5066282746310008 : ℝ)⁻¹ * (1 + (0.362 : ℝ) ^ 2 + ((0.362 : ℝ) ^ 2) ^ 2 / 2 +
              ((0.362 : ℝ) ^ 2) ^ 3 / 6 + ((0.362 : ℝ) ^ 2) ^ 4 / 24) := by
          unfold sval sameSpec; norm_num
      exact h2.trans (mul_le_mul h1.le hexp.1 (by norm_num) (inv_nonneg.mpr (Real.sqrt_nonneg _)))
    · rw [hphi0]
      have h1 : (Real.sqrt (2 * Real.pi))⁻¹ < (2.5066282746310002 : ℝ)⁻¹ :=
          inv_strictAnti₀ (by norm_num) hsp_lo
      have h2 : (2.5066282746310002 : ℝ)⁻¹ * (1 + (0.362 : ℝ) ^ 2 + ((0.362 : ℝ) ^ 2) ^ 2 / 2 +
              ((0.362 : ℝ) ^ 2) ^ 3 / 6 + ((0.362 : ℝ) ^ 2) ^ 4 / 24 + ((0.362 : ℝ) ^ 2) ^ 5 / 100) ≤
              sval (sameSpec.pref_up : ℤ) := by
          unfold sval sameSpec; norm_num
      exact (mul_le_mul h1.le hexp.2 (exp_pos _).le (by norm_num)).trans h2

private theorem outerSpec_valid : outerSpec.Valid 0.412 0.042436 7 (-0.12) := by
    obtain ⟨hsp_lo, hsp_hi⟩ := sqrt_two_pi_bounds
    have hphi0 : phi 0 = (Real.sqrt (2 * Real.pi))⁻¹ := by
        simp [phi, ProbabilityTheory.gaussianPDFReal]
    have hexp := exp_pos_bounds (x := (0.412 : ℝ) ^ 2) (by norm_num) (by norm_num)
    refine ⟨by unfold sval outerSpec; norm_num,
            by unfold sval outerSpec; norm_num,
            by norm_num, by norm_num,
            by unfold sval outerSpec; norm_num,
            by decide,
            by norm_num,
            by unfold sval outerSpec; norm_num,
            by unfold sval outerSpec; norm_num,
            by norm_num,
            by decide,
            ?_, ?_,
            by unfold sval outerSpec; norm_num⟩
    · rw [hphi0]
      have h1 : (2.5066282746310008 : ℝ)⁻¹ < (Real.sqrt (2 * Real.pi))⁻¹ :=
          inv_strictAnti₀ (Real.sqrt_pos.mpr (by positivity)) hsp_hi
      have h2 : sval (outerSpec.pref_dn : ℤ) ≤
              (2.5066282746310008 : ℝ)⁻¹ * (1 + (0.412 : ℝ) ^ 2 + ((0.412 : ℝ) ^ 2) ^ 2 / 2 +
              ((0.412 : ℝ) ^ 2) ^ 3 / 6 + ((0.412 : ℝ) ^ 2) ^ 4 / 24) := by
          unfold sval outerSpec; norm_num
      exact h2.trans (mul_le_mul h1.le hexp.1 (by norm_num) (inv_nonneg.mpr (Real.sqrt_nonneg _)))
    · rw [hphi0]
      have h1 : (Real.sqrt (2 * Real.pi))⁻¹ < (2.5066282746310002 : ℝ)⁻¹ :=
          inv_strictAnti₀ (by norm_num) hsp_lo
      have h2 : (2.5066282746310002 : ℝ)⁻¹ * (1 + (0.412 : ℝ) ^ 2 + ((0.412 : ℝ) ^ 2) ^ 2 / 2 +
              ((0.412 : ℝ) ^ 2) ^ 3 / 6 + ((0.412 : ℝ) ^ 2) ^ 4 / 24 + ((0.412 : ℝ) ^ 2) ^ 5 / 100) ≤
              sval (outerSpec.pref_up : ℤ) := by
          unfold sval outerSpec; norm_num
      exact (mul_le_mul h1.le hexp.2 (exp_pos _).le (by norm_num)).trans h2

private theorem phi_mul_upperW_eq (c y : ℝ) :
        phi y * exp (c * y + c ^ 2 / 2) = (phi 0 * exp (c ^ 2)) * exp (-((y - c) ^ 2 / 2)) := by
    have hphi : phi y = phi 0 * exp (-(y ^ 2 / 2)) := by
        simp [phi, ProbabilityTheory.gaussianPDFReal, mul_comm, neg_div]
    rw [hphi, mul_assoc, mul_assoc, ← exp_add, ← exp_add]
    congr 2; ring

theorem same_partials :
        ∀ t ∈ Icc (1.57 : ℝ) 6.125, ∀ d ∈ Icc (5.125 : ℝ) 10,
        ∀ x ∈ Icc (0 : ℝ) 8, -0.155 ≤ ∫ y in Icc 0 x, Cloud.upperW y * Cloud.pane t d y ∂noise := by
    intro t ht d hd x hx
    rw [setIntegral_noise _ measurableSet_Icc, MeasureTheory.integral_Icc_eq_integral_Ioc,
        ← intervalIntegral.integral_of_le hx.1]
    have hcongr : ∫ y in (0 : ℝ)..x, phi y * (Cloud.upperW y * Cloud.pane t d y) =
            ∫ y in (0 : ℝ)..x, ((phi 0 * exp (0.362 ^ 2)) * exp (-((y - 0.362) ^ 2 / 2))) *
                genPane 0.362 0.032761 5.125 t d y := by
        refine intervalIntegral.integral_congr fun y _ => ?_
        rw [← mul_assoc, show Cloud.upperW y = exp (0.362 * y + 0.362 ^ 2 / 2) from rfl,
            phi_mul_upperW_eq 0.362 y]
        rfl
    rw [hcongr]
    exact samePartials_of_tree sameSpec_valid
        (by linarith only [ht.1]) (by linarith only [ht.2])
        (by linarith only [hd.1]) (by linarith only [hd.2])
        same_cert x hx

theorem outer_partials :
        ∀ t ∈ Icc (1.98 : ℝ) 6.125, ∀ d ∈ Icc (7 : ℝ) 10,
        ∀ x ∈ Icc (0 : ℝ) 8, -0.12 ≤ ∫ y in Icc 0 x, Cloud.Outer.upperW y * Cloud.Outer.pane t d y ∂noise := by
    intro t ht d hd x hx
    rw [setIntegral_noise _ measurableSet_Icc, MeasureTheory.integral_Icc_eq_integral_Ioc,
        ← intervalIntegral.integral_of_le hx.1]
    have hcongr : ∫ y in (0 : ℝ)..x, phi y * (Cloud.Outer.upperW y * Cloud.Outer.pane t d y) =
            ∫ y in (0 : ℝ)..x, ((phi 0 * exp (0.412 ^ 2)) * exp (-((y - 0.412) ^ 2 / 2))) *
                genPane 0.412 0.042436 7 t d y := by
        refine intervalIntegral.integral_congr fun y _ => ?_
        rw [← mul_assoc, show Cloud.Outer.upperW y = exp (0.412 * y + 0.412 ^ 2 / 2) from rfl,
            phi_mul_upperW_eq 0.412 y]
        rfl
    rw [hcongr]
    exact samePartials_of_tree outerSpec_valid
        (by linarith only [ht.1]) (by linarith only [ht.2])
        (by linarith only [hd.1]) (by linarith only [hd.2])
        outer_cert x hx

end

end Witsenhausen.Anchor.Discharge.SamePartials

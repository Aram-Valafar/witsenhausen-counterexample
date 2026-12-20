import AnchorIncident
import Discharge.Fix
import Discharge.Tail

/-! Discharges the two remaining `CenterCells.incident` dual-velocity leaves:
  * `CenterCells.incident.first`  (`3/8 ≤ d ≤ 9/16 → DualTest d (0.08 * (22 * d / 3))`)
  * `CenterCells.incident.second` (`9/16 ≤ d ≤ 3/2  → DualTest d (0.08 * (37 / 8 - d))`)

For each dyadic `d`-box `[d0/256, d1/256]` we pick explicit dyadic dual multipliers
`a = a16 / 16` and `b = b16 / 16` (`0 ≤ b < 1`, `a > b * d1`), prove global positivity
`∀ z, 0 < dualA d a b z` analytically via `exp(dx) ≥ 1 + dx + (dx)²/2`, bound the two
tails `|z| ≥ 5` analytically (`∫_{z>5} z φ(z) = φ(5)` and `tilt (-d) (-x) φ(-x) = φ(x - d)`),
and certify the core integral on `[-5, 5]` by pure-`ℕ` 40-bit fixed-point arithmetic
with `decide +kernel`. -/

open MeasureTheory ProbabilityTheory Real Set Filter Topology
open scoped ENNReal

namespace Witsenhausen.Anchor.Discharge.DualIncident

open Witsenhausen.Anchor.Discharge.Fix

/-! ### Section 1: Pure-`ℕ` 40-bit fixed-point arithmetic and `exp` bounds -/

private def N1 : ℕ := 1099511627776

private def PU0 : ℕ := 438641676113

private def cdiv (a d : ℕ) : ℕ := Nat.div (Nat.add a (Nat.sub d 1)) d

private def nmulDn (a b : ℕ) : ℕ := Nat.shiftRight (Nat.mul a b) 40

private def nmulUp (a b : ℕ) : ℕ := cdiv (Nat.mul a b) N1

private def ndivDn (a b : ℕ) : ℕ := Nat.div (Nat.shiftLeft a 40) b

private def ndivUp (a b : ℕ) : ℕ := cdiv (Nat.shiftLeft a 40) b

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

private def nexpNegDn (x : ℕ) : ℕ := nsqDn6 (nexpSmallDn (cdiv x 64))

private def nexpNegUp (x : ℕ) : ℕ := nsqUp6 (nexpSmallUp (Nat.div x 64))

private def nexpDiffDn (p q : ℕ) : ℕ :=
    if Nat.ble p q then nexpNegDn (Nat.sub q p)
    else ndivDn N1 (nexpNegUp (Nat.sub p q))

private def nexpDiffUp (p q : ℕ) : ℕ :=
    if Nat.ble p q then nexpNegUp (Nat.sub q p)
    else ndivUp N1 (max 1 (nexpNegDn (Nat.sub p q)))

/-- Generic one-pass accumulator returning `(allOk, sum)`. Keeps cell functions opaque in proofs. -/
private def sumOkAux (f : ℕ → Bool × ℕ) : ℕ → Bool → ℕ → Bool × ℕ
    | 0, ok, acc => (ok, acc)
    | k + 1, ok, acc =>
        let r := f k
        sumOkAux f k (ok && r.1) (Nat.add acc r.2)

private def massUp (m_pow k : ℕ) : ℕ :=
    let u_one := Nat.shiftLeft 1 m_pow
    if Nat.ble (Nat.add k 1) u_one then
        let s2 := Nat.sub 37 (Nat.mul 2 m_pow)
        let t := Nat.add (Nat.mul 2 k) 1
        cdiv (nexpNegUp (Nat.shiftLeft (Nat.mul t t) s2)) u_one
    else
        let s1 := Nat.sub 39 (Nat.mul 2 m_pow)
        let ea := nexpNegUp (Nat.shiftLeft (Nat.mul k k) s1)
        let eb := nexpNegUp (Nat.shiftLeft (Nat.mul (Nat.add k 1) (Nat.add k 1)) s1)
        cdiv (Nat.add ea eb) (Nat.shiftLeft 1 (Nat.add m_pow 1))

private def posCellFinish (A_dn L2_up mass : ℕ) : Bool × ℕ :=
    if Nat.blt 0 A_dn then (true, nmulUp mass (ndivUp L2_up A_dn))
    else (false, 0)

private def posCellBody (u0f af bu1d1 e_dn e_up L2_up mass : ℕ) : Bool × ℕ :=
    let A_dn :=
        if Nat.ble bu1d1 af then Nat.add u0f (nmulDn (Nat.sub af bu1d1) e_dn)
        else Nat.sub u0f (nmulUp (Nat.sub bu1d1 af) e_up)
    posCellFinish A_dn L2_up mass

private def posCell (d0 d1 a16 b16 m_pow k : ℕ) : Bool × ℕ :=
    let d1f := Nat.shiftLeft d1 32
    let af := Nat.shiftLeft a16 36
    let bf := Nat.shiftLeft b16 36
    let u0f := Nat.shiftLeft k (Nat.sub 40 m_pow)
    let u1f := Nat.shiftLeft (Nat.add k 1) (Nat.sub 40 m_pow)
    let sdu := Nat.sub 32 m_pow
    let d0u0 := Nat.shiftLeft (Nat.mul d0 k) sdu
    let d1u1 := Nat.shiftLeft (Nat.mul d1 (Nat.add k 1)) sdu
    let arg_hi := Nat.add d1u1 (Nat.shiftLeft (Nat.mul d1 d1) 23)
    let arg_lo := Nat.add d0u0 (Nat.shiftLeft (Nat.mul d0 d0) 23)
    let e_dn := nexpNegDn arg_hi
    let e_up := nexpNegUp arg_lo
    let Lmax := max (natDist (Nat.add N1 d0u0) (nmulUp bf e_up))
                    (natDist (Nat.add N1 d1u1) (nmulDn bf e_dn))
    let L2_up := nmulUp Lmax Lmax
    let bu1d1 := nmulUp bf (Nat.add u1f d1f)
    posCellBody u0f af bu1d1 e_dn e_up L2_up (massUp m_pow k)

private def negCellBody (x1f prod L2_up mass : ℕ) : Bool × ℕ :=
    if Nat.blt x1f prod then
        let A_dn := Nat.sub prod x1f
        (true, nmulUp mass (ndivUp L2_up A_dn))
    else (false, 0)

private def negCell (d0 d1 a16 b16 m_pow k : ℕ) : Bool × ℕ :=
    let d0f := Nat.shiftLeft d0 32
    let d1f := Nat.shiftLeft d1 32
    let af := Nat.shiftLeft a16 36
    let bf := Nat.shiftLeft b16 36
    let x0f := Nat.shiftLeft k (Nat.sub 40 m_pow)
    let x1f := Nat.shiftLeft (Nat.add k 1) (Nat.sub 40 m_pow)
    let sdx := Nat.sub 32 m_pow
    let d0x0 := Nat.shiftLeft (Nat.mul d0 k) sdx
    let d1x0 := Nat.shiftLeft (Nat.mul d1 k) sdx
    let d1x1 := Nat.shiftLeft (Nat.mul d1 (Nat.add k 1)) sdx
    let h0 := Nat.shiftLeft (Nat.mul d0 d0) 23
    let h1 := Nat.shiftLeft (Nat.mul d1 d1) 23
    let e_dn := min (nexpDiffDn d0x0 h0) (nexpDiffDn d1x0 h1)
    let ds := min d1f (max d0f x1f)
    let e_up := nexpDiffUp (nmulUp ds x1f) (Nat.div (nmulDn ds ds) 2)
    let Lmax := max (natDist N1 (Nat.add d1x1 (nmulUp bf e_up)))
                    (natDist N1 (Nat.add d0x0 (nmulDn bf e_dn)))
    let L2_up := nmulUp Lmax Lmax
    let coef_dn := Nat.add (Nat.sub af (nmulUp bf d1f)) (nmulDn bf x0f)
    let prod := nmulDn coef_dn e_dn
    negCellBody x1f prod L2_up (massUp m_pow k)

private def checkDualBox (isFirst : Bool) (d0 d1 a16 b16 m_pow : ℕ) : Bool :=
    let d0f := Nat.shiftLeft d0 32
    let d1f := Nat.shiftLeft d1 32
    let af := Nat.shiftLeft a16 36
    let bf := Nat.shiftLeft b16 36
    let bd1 := nmulUp bf d1f
    if !Nat.blt b16 16 then false
    else if !Nat.blt bd1 af then false
    else
        let abd := Nat.sub af bd1
        let E0_dn := nexpNegDn (Nat.shiftLeft (Nat.mul d1 d1) 23)
        if !Nat.ble N1 (nmulDn (Nat.add (nmulDn abd d0f) bf) E0_dn) then false
        else
            let d1_p := Nat.add d1f (cdiv N1 5)
            let rtail := nmulUp (ndivUp (nmulUp d1_p d1_p) (Nat.sub N1 bf))
                (nmulUp PU0 (nexpNegUp (Nat.shiftLeft 25 39)))
            let Emin := nexpDiffDn (Nat.mul 5 d0f) (Nat.shiftLeft (Nat.mul d1 d1) 23)
            if !Nat.blt 0 Emin then false
            else
                let ratio_up := ndivUp (Nat.mul 5 N1) Emin
                let lhs_A := Nat.add abd (Nat.mul 5 bf)
                if !Nat.blt ratio_up lhs_A then false
                else
                    let Amin := Nat.sub lhs_A ratio_up
                    let Lmax_t := Nat.add (nmulUp d1f ratio_up) bf
                    let r_m_d1 := Nat.sub (Nat.mul 5 N1) d1f
                    let phi_lt := nmulUp PU0 (nexpNegUp (Nat.div (nmulDn r_m_d1 r_m_d1) 2))
                    let ltail := nmulUp (ndivUp (nmulUp Lmax_t Lmax_t) Amin) (ndivUp phi_lt r_m_d1)
                    let K := Nat.shiftLeft 5 m_pow
                    let rPos := sumOkAux (posCell d0 d1 a16 b16 m_pow) K true 0
                    let rNeg := sumOkAux (negCell d0 d1 a16 b16 m_pow) K true 0
                    if !(rPos.1 && rNeg.1) then false
                    else
                        let M_up := Nat.add (Nat.add (nmulUp PU0 (Nat.add rPos.2 rNeg.2)) rtail) ltail
                        let a_cost := cdiv (Nat.mul af 145) 1000
                        if isFirst then
                            Nat.blt (Nat.add a_cost M_up) (Nat.div (Nat.mul 106 d0f) 75)
                        else
                            Nat.blt (Nat.add (Nat.add (cdiv (Nat.mul 37 N1) 100) a_cost) M_up)
                                (Nat.div (Nat.mul 208 d0f) 100)

private abbrev Box := ℕ × ℕ × ℕ × ℕ × ℕ

private def firstBoxes : List Box :=
    [(96, 98, 26, 14, 6), (98, 100, 26, 13, 6), (100, 102, 26, 13, 6), (102, 104, 27, 13, 6),
     (104, 106, 27, 13, 6), (106, 108, 28, 13, 6), (108, 110, 28, 13, 6), (110, 112, 29, 13, 6),
     (112, 114, 29, 13, 6), (114, 116, 30, 13, 6), (116, 118, 30, 13, 6), (118, 120, 30, 12, 6),
     (120, 122, 31, 12, 6), (122, 124, 31, 12, 6), (124, 126, 32, 12, 6), (126, 128, 32, 12, 6),
     (128, 130, 33, 12, 6), (130, 132, 33, 12, 6), (132, 134, 34, 12, 6), (134, 136, 34, 12, 6),
     (136, 138, 34, 11, 6), (138, 140, 35, 11, 6), (140, 142, 35, 11, 6), (142, 144, 36, 11, 6)]

private def secondBoxes : List Box :=
    [(144, 146, 36, 10, 6), (146, 148, 36, 10, 6), (148, 150, 38, 10, 5), (150, 152, 38, 10, 5),
     (152, 156, 38, 10, 5), (156, 160, 40, 10, 5), (160, 164, 40, 10, 5), (164, 168, 42, 10, 4),
     (168, 174, 44, 8, 4), (174, 180, 44, 8, 4), (180, 188, 46, 8, 4), (188, 196, 48, 8, 4),
     (196, 208, 50, 6, 4), (208, 224, 52, 4, 4), (224, 240, 54, 4, 4), (240, 256, 56, 2, 4),
     (256, 272, 60, 2, 4), (272, 288, 60, 0, 4), (288, 304, 62, 0, 4), (304, 320, 66, 0, 4),
     (320, 336, 68, 0, 4), (336, 348, 70, 0, 4), (348, 356, 70, 0, 4), (356, 364, 72, 0, 4),
     (364, 370, 74, 0, 4), (370, 376, 74, 0, 4), (376, 380, 74, 0, 4), (380, 384, 72, 0, 5)]

private def checkFirstAll : Bool :=
    firstBoxes.all fun (d0, d1, a16, b16, m_pow) => checkDualBox true d0 d1 a16 b16 m_pow

private def checkSecondAll : Bool :=
    secondBoxes.all fun (d0, d1, a16, b16, m_pow) => checkDualBox false d0 d1 a16 b16 m_pow

private theorem first_cert : checkFirstAll = true := by decide +kernel

private theorem second_cert : checkSecondAll = true := by decide +kernel

/-! ### Section 2: Soundness of pure-`ℕ` fixed-point primitives -/

noncomputable section

private theorem val_nat_nonneg (n : ℕ) : 0 ≤ val (n : ℤ) := by
    unfold val; positivity

private theorem val_N1 : val (N1 : ℤ) = 1 := by
    unfold val N1; norm_num

private theorem val_shiftLeft (n s : ℕ) :
        val ((Nat.shiftLeft n s : ℕ) : ℤ) = (n : ℝ) * (2 : ℝ) ^ s / 2 ^ 40 := by
    change val ((n <<< s : ℕ) : ℤ) = _
    rw [Nat.shiftLeft_eq]; unfold val; push_cast; ring

private theorem pow_two_cancel_div (x : ℝ) {s t : ℕ} (ht : t ≤ s) :
        x * (2 : ℝ) ^ (s - t) / 2 ^ 40 = x / (2 : ℝ) ^ t * (2 : ℝ) ^ s / 2 ^ 40 := by
    have h : (2 : ℝ) ^ (s - t) * (2 : ℝ) ^ t = (2 : ℝ) ^ s := by
        rw [← pow_add, Nat.sub_add_cancel ht]
    have hp : (2 : ℝ) ^ t ≠ 0 := by positivity
    field_simp
    linear_combination x * h

private theorem cdiv_cast (a : ℕ) {d : ℕ} (hd : 0 < d) :
        (cdiv a d : ℤ) = -(-(a : ℤ) / (d : ℤ)) := by
    unfold cdiv
    change (((a + (d - 1)) / d : ℕ) : ℤ) = -(-(a : ℤ) / (d : ℤ))
    have h1 : (-(a : ℤ)) / (d : ℤ) = -(((a + d - 1) / d : ℕ) : ℤ) := by
        have hpos : (0 : ℤ) < d := by exact_mod_cast hd
        have hmod := Int.mul_ediv_add_emod (-(a : ℤ)) (d : ℤ)
        have hr0 := Int.emod_nonneg (-(a : ℤ)) hpos.ne'
        have hr1 := Int.emod_lt_of_pos (-(a : ℤ)) hpos
        have hnat := Nat.div_add_mod (a + d - 1) d
        have hm1 : (((a + d - 1) % d : ℕ) : ℤ) < (d : ℤ) := by exact_mod_cast Nat.mod_lt (a + d - 1) hd
        have hcast : ((a + d - 1 : ℕ) : ℤ) = (a : ℤ) + (d : ℤ) - 1 := by omega
        have hq0 : (d : ℤ) * (((a + d - 1) / d : ℕ) : ℤ) + (((a + d - 1) % d : ℕ) : ℤ) =
            ((a + d - 1 : ℕ) : ℤ) := by exact_mod_cast hnat
        have hq : (d : ℤ) * (((a + d - 1) / d : ℕ) : ℤ) + (((a + d - 1) % d : ℕ) : ℤ) =
            (a : ℤ) + (d : ℤ) - 1 := hq0.trans hcast
        nlinarith [Int.natCast_nonneg ((a + d - 1) % d)]
    have ha : a + (d - 1) = a + d - 1 := by omega
    rw [ha, h1, neg_neg]

private theorem val_natDiv_le (a d : ℕ) (hd : 0 < d) :
        val ((Nat.div a d : ℕ) : ℤ) ≤ val (a : ℤ) / (d : ℝ) := by
    change val ((a / d : ℕ) : ℤ) ≤ _
    rw [Int.natCast_div]
    exact val_ediv_le (a : ℤ) (by exact_mod_cast hd)

private theorem le_val_cdiv (a d : ℕ) (hd : 0 < d) :
        val (a : ℤ) / (d : ℝ) ≤ val (cdiv a d : ℤ) := by
    rw [cdiv_cast a hd]
    exact le_val_ediv_up (a : ℤ) (by exact_mod_cast hd)

private theorem nmulDn_le (a b : ℕ) :
        val (nmulDn a b : ℤ) ≤ val (a : ℤ) * val (b : ℤ) := by
    unfold nmulDn
    change val (((Nat.mul a b) >>> 40 : ℕ) : ℤ) ≤ _
    rw [Nat.shiftRight_eq_div_pow]
    have h := val_natDiv_le (a * b) (2 ^ 40) (by positivity)
    refine h.trans_eq ?_
    unfold val; push_cast; ring

private theorem le_nmulUp (a b : ℕ) :
        val (a : ℤ) * val (b : ℤ) ≤ val (nmulUp a b : ℤ) := by
    unfold nmulUp
    have hN : 0 < N1 := by unfold N1; omega
    have h := le_val_cdiv (Nat.mul a b) N1 hN
    refine (le_of_eq ?_).trans h
    change _ = val ((a * b : ℕ) : ℤ) / (N1 : ℝ)
    unfold val N1; push_cast; ring

private theorem ndivDn_le (a : ℕ) {b : ℕ} (hb : 0 < b) :
        val (ndivDn a b : ℤ) ≤ val (a : ℤ) / val (b : ℤ) := by
    unfold ndivDn
    have h := val_natDiv_le (Nat.shiftLeft a 40) b hb
    refine h.trans_eq ?_
    rw [val_shiftLeft]; unfold val; field_simp; push_cast; ring

private theorem le_ndivUp (a : ℕ) {b : ℕ} (hb : 0 < b) :
        val (a : ℤ) / val (b : ℤ) ≤ val (ndivUp a b : ℤ) := by
    unfold ndivUp
    have h := le_val_cdiv (Nat.shiftLeft a 40) b hb
    refine (le_of_eq ?_).trans h
    rw [val_shiftLeft]; unfold val; field_simp; push_cast; ring

private theorem le_PU0 : phi 0 ≤ val (PU0 : ℤ) := by
    have h1 : (2.5066282746310002 : ℝ) < Real.sqrt (2 * Real.pi) := by
        rw [Real.lt_sqrt (by norm_num)]
        nlinarith [Real.pi_gt_d20]
    have h2 : phi 0 = (Real.sqrt (2 * Real.pi))⁻¹ := by
        simp [phi, ProbabilityTheory.gaussianPDFReal]
    have h3 : val (PU0 : ℤ) = 438641676113 / 1099511627776 := by unfold val PU0; norm_num
    have h4 : (438641676113 / 1099511627776 : ℝ)⁻¹ < 2.5066282746310002 := by norm_num
    rw [h2, h3, inv_le_comm₀ (by positivity) (by norm_num)]
    linarith only [h1, h4]

private theorem val_natAdd (x y : ℕ) : val (Nat.add x y : ℤ) = val (x : ℤ) + val (y : ℤ) := by
    change val ((x + y : ℕ) : ℤ) = _; rw [Nat.cast_add, val_add]

private theorem val_natSub {x y : ℕ} (h : y ≤ x) : val (Nat.sub x y : ℤ) = val (x : ℤ) - val (y : ℤ) := by
    change val ((x - y : ℕ) : ℤ) = _; rw [Nat.cast_sub h, val_sub]

private theorem val_natMul (a b : ℕ) : val (Nat.mul a b : ℤ) = (a : ℝ) * val (b : ℤ) := by
    change val ((a * b : ℕ) : ℤ) = _; unfold val; push_cast; ring

private theorem val_natMul_right (a b : ℕ) : val (Nat.mul a b : ℤ) = val (a : ℤ) * (b : ℝ) := by
    change val ((a * b : ℕ) : ℤ) = _; unfold val; push_cast; ring

private theorem val_nmulUp_le_add_one (a b : ℕ) :
        val (nmulUp a b : ℤ) ≤ val (a : ℤ) * val (b : ℤ) + 1 := by
    have hq : ((a * b + (1099511627776 - 1)) / 1099511627776 : ℕ) * 1099511627776 ≤
            a * b + 1099511627776 := by
        have := Nat.div_mul_le_self (a * b + (1099511627776 - 1)) 1099511627776
        omega
    have hqr : (((a * b + (1099511627776 - 1)) / 1099511627776 : ℕ) : ℝ) * 2 ^ 40 ≤
            ((a : ℝ) * (b : ℝ)) + 2 ^ 40 := by
        have hq' : (((a * b + (1099511627776 - 1)) / 1099511627776 : ℕ) : ℝ) *
                (1099511627776 : ℝ) ≤ (a : ℝ) * (b : ℝ) + (1099511627776 : ℝ) := by
            exact_mod_cast hq
        norm_num at hq' ⊢; linarith only [hq']
    have hdiv : val (nmulUp a b : ℤ) ≤ val (a : ℤ) * val (b : ℤ) + val (1 : ℤ) := by
        unfold nmulUp cdiv val N1
        have hpos80 : (0 : ℝ) < (2 ^ 40 : ℝ) * 2 ^ 40 := by positivity
        rw [Int.cast_natCast, Int.cast_natCast, Int.cast_natCast, Int.cast_one]
        change (((a * b + (1099511627776 - 1)) / 1099511627776 : ℕ) : ℝ) / 2 ^ 40 ≤
            ((a : ℝ) / 2 ^ 40) * ((b : ℝ) / 2 ^ 40) + 1 / 2 ^ 40
        have hR : ((a : ℝ) / 2 ^ 40) * ((b : ℝ) / 2 ^ 40) + 1 / 2 ^ 40 =
                ((a : ℝ) * (b : ℝ) + 2 ^ 40) / ((2 ^ 40 : ℝ) * 2 ^ 40) := by field_simp
        have hL : (((a * b + (1099511627776 - 1)) / 1099511627776 : ℕ) : ℝ) / 2 ^ 40 =
                (((a * b + (1099511627776 - 1)) / 1099511627776 : ℕ) : ℝ) * 2 ^ 40 /
                ((2 ^ 40 : ℝ) * 2 ^ 40) := by field_simp
        rw [hL, hR]
        exact div_le_div_of_nonneg_right hqr hpos80.le
    have hv1 : val (1 : ℤ) ≤ 1 := by unfold val; norm_num
    linarith only [hdiv, hv1]

private theorem val_natDist (a b : ℕ) :
        val (natDist a b : ℤ) = |val (a : ℤ) - val (b : ℤ)| := by
    unfold natDist
    by_cases h : a ≤ b
    · have hb : Nat.ble a b = true := Nat.ble_eq.mpr h
      rw [if_pos hb]
      change val ((b - a : ℕ) : ℤ) = _
      rw [Nat.cast_sub h, val_sub]
      have hle : val (a : ℤ) ≤ val (b : ℤ) := val_le (by exact_mod_cast h)
      rw [abs_of_nonpos (by linarith only [hle])]; ring
    · have hb : Nat.ble a b = false := Bool.eq_false_iff.mpr fun hc => h (Nat.ble_eq.mp hc)
      rw [if_neg (by simp [hb])]
      change val ((a - b : ℕ) : ℤ) = _
      have hlt : b ≤ a := by omega
      rw [Nat.cast_sub hlt, val_sub]
      have hle : val (b : ℤ) ≤ val (a : ℤ) := val_le (by exact_mod_cast hlt)
      rw [abs_of_nonneg (by linarith only [hle])]

private theorem abs_le_max_natDist {x : ℝ} {a_lo b_hi a_hi b_lo : ℕ}
        (hlo : val (a_lo : ℤ) - val (b_hi : ℤ) ≤ x)
        (hhi : x ≤ val (a_hi : ℤ) - val (b_lo : ℤ)) :
        |x| ≤ val ((max (natDist a_lo b_hi) (natDist a_hi b_lo) : ℕ) : ℤ) := by
    have h1 : |val (a_lo : ℤ) - val (b_hi : ℤ)| ≤ val ((max (natDist a_lo b_hi) (natDist a_hi b_lo) : ℕ) : ℤ) := by
        rw [← val_natDist]; exact val_le (Int.ofNat_le.mpr (le_max_left _ _))
    have h2 : |val (a_hi : ℤ) - val (b_lo : ℤ)| ≤ val ((max (natDist a_lo b_hi) (natDist a_hi b_lo) : ℕ) : ℤ) := by
        rw [← val_natDist]; exact val_le (Int.ofNat_le.mpr (le_max_right _ _))
    rw [abs_le] at h1 h2 ⊢
    exact ⟨by linarith only [hlo, h1.1], by linarith only [hhi, h2.2]⟩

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

private theorem nexpSmallDn_le (x : ℕ) :
        val (nexpSmallDn x : ℤ) ≤ exp (-val (x : ℤ)) := by
    set t := val (x : ℤ)
    have ht : 0 ≤ t := val_nat_nonneg x
    unfold nexpSmallDn
    set x2 := nmulDn x x
    set x3 := nmulUp (nmulUp x x) x
    set x4 := nmulDn x2 x2
    set x5 := nmulUp x3 (nmulUp x x)
    set pos := Nat.add (Nat.add N1 (Nat.div x2 2)) (Nat.div x4 24)
    set neg := Nat.add (Nat.add x (cdiv x3 6)) (cdiv x5 120)
    rcases le_total pos neg with hle | hle
    · have h0 : Nat.sub pos neg = 0 := Nat.sub_eq_zero_of_le hle
      rw [h0]; unfold val; norm_num; exact (exp_pos _).le
    · change val ((pos - neg : ℕ) : ℤ) ≤ _
      rw [Nat.cast_sub hle, val_sub]
      have hx2 : val (x2 : ℤ) ≤ t ^ 2 := by
          rw [sq]; exact nmulDn_le x x
      have hx3 : t ^ 3 ≤ val (x3 : ℤ) := by
          have h1 : t ^ 2 ≤ val (nmulUp x x : ℤ) := by rw [sq]; exact le_nmulUp x x
          have h2 : t ^ 3 ≤ val (nmulUp x x : ℤ) * t := by
              rw [show t ^ 3 = t ^ 2 * t by ring]; exact mul_le_mul_of_nonneg_right h1 ht
          exact h2.trans (le_nmulUp _ _)
      have hx4 : val (x4 : ℤ) ≤ t ^ 4 := by
          have h1 : val (x2 : ℤ) * val (x2 : ℤ) ≤ t ^ 4 := by
              rw [show t ^ 4 = t ^ 2 * t ^ 2 by ring]
              exact mul_le_mul hx2 hx2 (val_nat_nonneg _) (sq_nonneg _)
          exact (nmulDn_le x2 x2).trans h1
      have hx5 : t ^ 5 ≤ val (x5 : ℤ) := by
          have h1 : t ^ 2 ≤ val (nmulUp x x : ℤ) := by rw [sq]; exact le_nmulUp x x
          have h2 : t ^ 5 ≤ val (x3 : ℤ) * val (nmulUp x x : ℤ) := by
              rw [show t ^ 5 = t ^ 3 * t ^ 2 by ring]
              exact mul_le_mul hx3 h1 (sq_nonneg _) (val_nat_nonneg _)
          exact h2.trans (le_nmulUp _ _)
      have hpos : val (pos : ℤ) ≤ 1 + t ^ 2 / 2 + t ^ 4 / 24 := by
          change val ((N1 + Nat.div x2 2 + Nat.div x4 24 : ℕ) : ℤ) ≤ _
          rw [Nat.cast_add, Nat.cast_add, val_add, val_add, val_N1]
          have hd2 := val_natDiv_le x2 2 (by norm_num); rw [Nat.cast_ofNat] at hd2
          have hd4 := val_natDiv_le x4 24 (by norm_num); rw [Nat.cast_ofNat] at hd4
          linarith only [hd2, hd4, hx2, hx4]
      have hneg : t + t ^ 3 / 6 + t ^ 5 / 120 ≤ val (neg : ℤ) := by
          change _ ≤ val ((x + cdiv x3 6 + cdiv x5 120 : ℕ) : ℤ)
          rw [Nat.cast_add, Nat.cast_add, val_add, val_add]
          have hd3 := le_val_cdiv x3 6 (by norm_num); rw [Nat.cast_ofNat] at hd3
          have hd5 := le_val_cdiv x5 120 (by norm_num); rw [Nat.cast_ofNat] at hd5
          linarith only [hd3, hd5, hx3, hx5]
      linarith only [hpos, hneg, (exp_neg_taylor_bounds ht).1]

private theorem le_nexpSmallUp (x : ℕ) :
        exp (-val (x : ℤ)) ≤ val (nexpSmallUp x : ℤ) := by
    set t := val (x : ℤ)
    have ht : 0 ≤ t := val_nat_nonneg x
    unfold nexpSmallUp
    set x2 := nmulUp x x
    set x3 := nmulDn (nmulDn x x) x
    set x4 := nmulUp x2 x2
    set x5 := nmulDn x3 (nmulDn x x)
    set x6 := nmulUp x2 x4
    set pos := Nat.add (Nat.add (Nat.add N1 (cdiv x2 2)) (cdiv x4 24)) (cdiv x6 720)
    set neg := Nat.add (Nat.add x (Nat.div x3 6)) (Nat.div x5 120)
    have hx2 : t ^ 2 ≤ val (x2 : ℤ) := by rw [sq]; exact le_nmulUp x x
    have hx3 : val (x3 : ℤ) ≤ t ^ 3 := by
        have h1 : val (nmulDn x x : ℤ) ≤ t ^ 2 := by rw [sq]; exact nmulDn_le x x
        exact (nmulDn_le _ _).trans (by rw [show t ^ 3 = t ^ 2 * t by ring]; exact mul_le_mul_of_nonneg_right h1 ht)
    have hx4 : t ^ 4 ≤ val (x4 : ℤ) := by
        have h1 : t ^ 4 ≤ val (x2 : ℤ) * val (x2 : ℤ) := by
            rw [show t ^ 4 = t ^ 2 * t ^ 2 by ring]; exact mul_le_mul hx2 hx2 (sq_nonneg _) (val_nat_nonneg _)
        exact h1.trans (le_nmulUp _ _)
    have hx5 : val (x5 : ℤ) ≤ t ^ 5 := by
        have h1 : val (nmulDn x x : ℤ) ≤ t ^ 2 := by rw [sq]; exact nmulDn_le x x
        exact (nmulDn_le _ _).trans (by
            rw [show t ^ 5 = t ^ 3 * t ^ 2 by ring]; exact mul_le_mul hx3 h1 (val_nat_nonneg _) (pow_nonneg ht 3))
    have hx6 : t ^ 6 ≤ val (x6 : ℤ) := by
        have h1 : t ^ 6 ≤ val (x2 : ℤ) * val (x4 : ℤ) := by
            rw [show t ^ 6 = t ^ 2 * t ^ 4 by ring]
            exact mul_le_mul hx2 hx4 (pow_nonneg ht 4) (val_nat_nonneg _)
        exact h1.trans (le_nmulUp _ _)
    have hpos : 1 + t ^ 2 / 2 + t ^ 4 / 24 + t ^ 6 / 720 ≤ val (pos : ℤ) := by
        change _ ≤ val ((N1 + cdiv x2 2 + cdiv x4 24 + cdiv x6 720 : ℕ) : ℤ)
        rw [Nat.cast_add, Nat.cast_add, Nat.cast_add, val_add, val_add, val_add, val_N1]
        have hd2 := le_val_cdiv x2 2 (by norm_num); rw [Nat.cast_ofNat] at hd2
        have hd4 := le_val_cdiv x4 24 (by norm_num); rw [Nat.cast_ofNat] at hd4
        have hd6 := le_val_cdiv x6 720 (by norm_num); rw [Nat.cast_ofNat] at hd6
        linarith only [hd2, hd4, hd6, hx2, hx4, hx6]
    have hneg : val (neg : ℤ) ≤ t + t ^ 3 / 6 + t ^ 5 / 120 := by
        change val ((x + Nat.div x3 6 + Nat.div x5 120 : ℕ) : ℤ) ≤ _
        rw [Nat.cast_add, Nat.cast_add, val_add, val_add]
        have hd3 := val_natDiv_le x3 6 (by norm_num); rw [Nat.cast_ofNat] at hd3
        have hd5 := val_natDiv_le x5 120 (by norm_num); rw [Nat.cast_ofNat] at hd5
        linarith only [hd3, hd5, hx3, hx5]
    have hdiff_pos : 0 < val (pos : ℤ) - val (neg : ℤ) := by
        linarith only [hpos, hneg, (exp_neg_taylor_bounds ht).2, exp_pos (-t)]
    have hle : neg ≤ pos := by
        have hlt : 0 < (pos : ℤ) - (neg : ℤ) := pos_of_val (by rw [val_sub]; exact hdiff_pos)
        omega
    change _ ≤ val ((pos - neg : ℕ) : ℤ)
    rw [Nat.cast_sub hle, val_sub]
    linarith only [hpos, hneg, (exp_neg_taylor_bounds ht).2]

private theorem nsqDn6_le {r : ℕ} {y : ℝ} (hy : 0 ≤ y) (h : val (r : ℤ) ≤ y) :
        val (nsqDn6 r : ℤ) ≤ y ^ 64 := by
    have sq_step : ∀ {a : ℕ} {b : ℝ}, 0 ≤ b → val (a : ℤ) ≤ b → val (nmulDn a a : ℤ) ≤ b ^ 2 :=
        fun hb ha => (nmulDn_le _ _).trans (by rw [sq]; exact mul_le_mul ha ha (val_nat_nonneg _) hb)
    have h1 := sq_step hy h
    have h2 := sq_step (by positivity) h1
    have h3 := sq_step (by positivity) h2
    have h4 := sq_step (by positivity) h3
    have h5 := sq_step (by positivity) h4
    have h6 := sq_step (by positivity) h5
    unfold nsqDn6; convert h6 using 1; ring

private theorem le_nsqUp6 {r : ℕ} {y : ℝ} (hy : 0 ≤ y) (h : y ≤ val (r : ℤ)) :
        y ^ 64 ≤ val (nsqUp6 r : ℤ) := by
    have sq_step : ∀ {a : ℕ} {b : ℝ}, 0 ≤ b → b ≤ val (a : ℤ) → b ^ 2 ≤ val (nmulUp a a : ℤ) :=
        fun hb ha => (by rw [sq]; exact mul_le_mul ha ha hb (val_nat_nonneg _) : _ ≤ _ * _).trans (le_nmulUp _ _)
    have h1 := sq_step hy h
    have h2 := sq_step (by positivity) h1
    have h3 := sq_step (by positivity) h2
    have h4 := sq_step (by positivity) h3
    have h5 := sq_step (by positivity) h4
    have h6 := sq_step (by positivity) h5
    unfold nsqUp6; convert h6 using 1; ring

private theorem nexpNegDn_le (x : ℕ) :
        val (nexpNegDn x : ℤ) ≤ exp (-val (x : ℤ)) := by
    unfold nexpNegDn
    have hdiv := le_val_cdiv x 64 (by norm_num); rw [Nat.cast_ofNat] at hdiv
    have h1 : val (nexpSmallDn (cdiv x 64) : ℤ) ≤ exp (-(val (x : ℤ) / 64)) :=
        (nexpSmallDn_le _).trans (exp_le_exp.mpr (by linarith only [hdiv]))
    refine (nsqDn6_le (exp_pos _).le h1).trans_eq ?_
    rw [← exp_nat_mul]; congr 1; push_cast; ring

private theorem le_nexpNegUp (x : ℕ) :
        exp (-val (x : ℤ)) ≤ val (nexpNegUp x : ℤ) := by
    unfold nexpNegUp
    have hdiv := val_natDiv_le x 64 (by norm_num); rw [Nat.cast_ofNat] at hdiv
    have h1 : exp (-(val (x : ℤ) / 64)) ≤ val (nexpSmallUp (Nat.div x 64) : ℤ) :=
        (exp_le_exp.mpr (by linarith only [hdiv])).trans (le_nexpSmallUp _)
    refine (le_of_eq ?_).trans (le_nsqUp6 (exp_pos _).le h1)
    rw [← exp_nat_mul]; congr 1; push_cast; ring

private theorem nexpDiffDn_le (p q : ℕ) :
        val (nexpDiffDn p q : ℤ) ≤ exp (val (p : ℤ) - val (q : ℤ)) := by
    unfold nexpDiffDn
    by_cases h : p ≤ q
    · have hb : Nat.ble p q = true := Nat.ble_eq.mpr h
      rw [if_pos hb]
      refine (nexpNegDn_le _).trans_eq ?_
      change exp (-val ((q - p : ℕ) : ℤ)) = _
      rw [Nat.cast_sub h, val_sub]; congr 1; ring
    · have hb : Nat.ble p q = false := Bool.eq_false_iff.mpr fun hc => h (Nat.ble_eq.mp hc)
      rw [if_neg (by simp [hb])]
      have hqp : q ≤ p := by omega
      have hpos_val : 0 < val (nexpNegUp (Nat.sub p q) : ℤ) :=
          (exp_pos _).trans_le (le_nexpNegUp _)
      have hpos : 0 < nexpNegUp (Nat.sub p q) := by exact_mod_cast pos_of_val hpos_val
      refine (ndivDn_le N1 hpos).trans ?_
      rw [val_N1, one_div]
      have he := le_nexpNegUp (Nat.sub p q)
      have hsub : val (Nat.sub p q : ℤ) = val (p : ℤ) - val (q : ℤ) := by
          change val ((p - q : ℕ) : ℤ) = _; rw [Nat.cast_sub hqp, val_sub]
      rw [hsub] at he
      calc (val (nexpNegUp (Nat.sub p q) : ℤ))⁻¹ ≤ (exp (-(val (p : ℤ) - val (q : ℤ))))⁻¹ :=
              inv_anti₀ (exp_pos _) he
          _ = exp (val (p : ℤ) - val (q : ℤ)) := by rw [← exp_neg, neg_neg]

private theorem le_nexpDiffUp (p q : ℕ) (hbd : val (p : ℤ) - val (q : ℤ) ≤ 25) :
        exp (val (p : ℤ) - val (q : ℤ)) ≤ val (nexpDiffUp p q : ℤ) := by
    unfold nexpDiffUp
    by_cases h : p ≤ q
    · have hb : Nat.ble p q = true := Nat.ble_eq.mpr h
      rw [if_pos hb]
      refine (le_of_eq ?_).trans (le_nexpNegUp _)
      change _ = exp (-val ((q - p : ℕ) : ℤ))
      rw [Nat.cast_sub h, val_sub]; congr 1; ring
    · have hb : Nat.ble p q = false := Bool.eq_false_iff.mpr fun hc => h (Nat.ble_eq.mp hc)
      rw [if_neg (by simp [hb])]
      have hqp : q ≤ p := by omega
      have hpos : 0 < max 1 (nexpNegDn (Nat.sub p q)) := lt_max_of_lt_left Nat.one_pos
      have hsub : val (Nat.sub p q : ℤ) = val (p : ℤ) - val (q : ℤ) := by
          change val ((p - q : ℕ) : ℤ) = _; rw [Nat.cast_sub hqp, val_sub]
      have hden_le : val ((max 1 (nexpNegDn (Nat.sub p q)) : ℕ) : ℤ) ≤
              exp (-(val (p : ℤ) - val (q : ℤ))) := by
          rcases le_total 1 (nexpNegDn (Nat.sub p q)) with hm | hm
          · rw [max_eq_right hm, ← hsub]; exact nexpNegDn_le _
          · rw [max_eq_left hm]
            have he25 : exp (25 : ℝ) ≤ 2 ^ 40 := by
                have h1 : exp 1 ≤ (2.72 : ℝ) := by linarith [Real.exp_one_lt_d9]
                calc exp (25 : ℝ) = exp ((25 : ℕ) * (1 : ℝ)) := by norm_num
                    _ = (exp 1) ^ 25 := by rw [exp_nat_mul]
                    _ ≤ (2.72 : ℝ) ^ 25 := pow_le_pow_left₀ (exp_pos 1).le h1 25
                    _ ≤ 2 ^ 40 := by norm_num
            have hexp : exp (val (p : ℤ) - val (q : ℤ)) ≤ 2 ^ 40 :=
                (exp_le_exp.mpr hbd).trans he25
            have hv1 : val ((1 : ℕ) : ℤ) = (2 ^ 40 : ℝ)⁻¹ := by unfold val; norm_num
            rw [hv1, exp_neg]
            exact inv_anti₀ (exp_pos _) hexp
      refine le_trans ?_ (le_ndivUp N1 hpos)
      rw [val_N1, one_div]
      calc exp (val (p : ℤ) - val (q : ℤ)) = (exp (-(val (p : ℤ) - val (q : ℤ))))⁻¹ := by
              rw [← exp_neg, neg_neg]
          _ ≤ (val ((max 1 (nexpNegDn (Nat.sub p q)) : ℕ) : ℤ))⁻¹ :=
              inv_anti₀ (val_pos (Int.natCast_pos.mpr hpos)) hden_le

/-! ### Section 3: Accumulator, Gaussian mass upper bounds, and cell soundness -/

private theorem sumOkAux_init {f : ℕ → Bool × ℕ} (K : ℕ) (ok : Bool) (acc : ℕ)
        (h : (sumOkAux f K ok acc).1 = true) : ok = true := by
    induction K generalizing ok acc with
    | zero => exact h
    | succ n ih =>
        rw [sumOkAux] at h
        exact (Bool.and_eq_true _ _ |>.mp (ih _ _ h)).1

private theorem sumOkAux_spec {f : ℕ → Bool × ℕ} {g : ℕ → ℝ} (K : ℕ) (ok : Bool) (acc : ℕ)
        (hres : (sumOkAux f K ok acc).1 = true)
        (hf : ∀ k, k < K → (f k).1 = true → g k ≤ val ((f k).2 : ℤ)) :
        ∑ k ∈ Finset.range K, g k ≤ val ((sumOkAux f K ok acc).2 : ℤ) - val (acc : ℤ) := by
    induction K generalizing ok acc with
    | zero => simp [sumOkAux]
    | succ n ih =>
        rw [sumOkAux] at hres ⊢
        have hand := sumOkAux_init n (ok && (f n).1) (Nat.add acc (f n).2) hres
        have hfn : (f n).1 = true := (Bool.and_eq_true _ _ |>.mp hand).2
        have hg := hf n (Nat.lt_succ_self n) hfn
        have hih := ih (ok && (f n).1) (Nat.add acc (f n).2) hres
            (fun k hk => hf k (Nat.lt_succ_of_lt hk))
        rw [show ((Nat.add acc (f n).2 : ℕ) : ℤ) = (acc : ℤ) + ((f n).2 : ℤ) from Nat.cast_add _ _,
            val_add] at hih
        rw [Finset.sum_range_succ]
        linarith only [hg, hih]

private theorem sum_integral_step {F : ℝ → ℝ} (hF : Continuous F) (h : ℝ) (K : ℕ) :
        ∑ k ∈ Finset.range K, ∫ u in ((k : ℝ) * h)..(((k + 1 : ℕ) : ℝ) * h), F u =
            ∫ u in (0 : ℝ)..((K : ℝ) * h), F u := by
    induction K with
    | zero => simp
    | succ n ih =>
        rw [Finset.sum_range_succ, ih]
        exact intervalIntegral.integral_add_adjacent_intervals (μ := volume)
            (hF.intervalIntegrable _ _) (hF.intervalIntegrable _ _)

private theorem exp_half_sq_deriv1 (u : ℝ) :
        HasDerivAt (fun x => exp (-(x ^ 2 / 2))) (-u * exp (-(u ^ 2 / 2))) u :=
    (((hasDerivAt_pow 2 u).div_const 2).neg.exp).congr_deriv (by norm_num; ring)

private theorem exp_half_sq_deriv2 (u : ℝ) :
        HasDerivAt (fun x => -x * exp (-(x ^ 2 / 2))) ((u ^ 2 - 1) * exp (-(u ^ 2 / 2))) u :=
    (((hasDerivAt_id u).neg).mul (exp_half_sq_deriv1 u)).congr_deriv
        (by simp only [Pi.neg_apply, id_eq]; ring)

private theorem exp_half_sq_le_tangent {m u : ℝ} (hm0 : 0 ≤ m) (hm1 : m ≤ 1)
        (hu0 : 0 ≤ u) (hu1 : u ≤ 1) :
        exp (-(u ^ 2 / 2)) ≤ exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (u - m) := by
    have hanti : AntitoneOn (fun x => -x * exp (-(x ^ 2 / 2))) (Icc (0 : ℝ) 1) := by
        apply antitoneOn_of_deriv_nonpos (convex_Icc 0 1)
        · exact (by fun_prop : Continuous fun x => -x * exp (-(x ^ 2 / 2))).continuousOn
        · intro x _; exact (exp_half_sq_deriv2 x).differentiableAt.differentiableWithinAt
        · intro x hx
          rw [(exp_half_sq_deriv2 x).deriv]
          have h1 := (interior_subset hx).1
          have h2 := (interior_subset hx).2
          exact mul_nonpos_of_nonpos_of_nonneg (by nlinarith) (exp_pos _).le
    have hdiff : ∀ x : ℝ,
            HasDerivAt (fun x => exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (x - m) -
                exp (-(x ^ 2 / 2)))
                ((-m * exp (-(m ^ 2 / 2))) - (-x * exp (-(x ^ 2 / 2)))) x := fun x => by
        have h1 := (((hasDerivAt_id x).sub_const m).const_mul (-m * exp (-(m ^ 2 / 2)))).const_add
            (exp (-(m ^ 2 / 2)))
        exact (h1.sub (exp_half_sq_deriv1 x)).congr_deriv (by ring)
    rcases le_total m u with h | h
    · have h0 := le_of_deriv_Icc h (fun x _ _ => hdiff x) (fun x hx1 hx2 => by
          have := hanti ⟨hm0, hm1⟩ ⟨hm0.trans hx1, hx2.trans hu1⟩ hx1
          dsimp only at this; linarith)
      simp only [sub_self, mul_zero, add_zero] at h0; linarith
    · have h0 := le_of_deriv_Icc h (fun x _ _ => (hdiff x).neg) (fun x hx1 hx2 => by
          have := hanti ⟨hu0.trans hx1, hx2.trans hm1⟩ ⟨hm0, hm1⟩ hx2
          dsimp only at this; linarith)
      change -(exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (u - m) - exp (-(u ^ 2 / 2))) ≤
          -(exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (m - m) - exp (-(m ^ 2 / 2))) at h0
      simp only [sub_self, mul_zero, add_zero] at h0; linarith

private theorem integral_exp_half_sq_le_mid {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) :
        ∫ u in a..b, exp (-(u ^ 2 / 2)) ≤ (b - a) * exp (-(((a + b) / 2) ^ 2 / 2)) := by
    set m := (a + b) / 2
    have hm0 : 0 ≤ m := by unfold m; linarith
    have hm1 : m ≤ 1 := by unfold m; linarith
    let T : ℝ → ℝ := fun u => exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (u - m)
    have hT : ∫ u in a..b, T u = (b - a) * exp (-(m ^ 2 / 2)) := by
        have hd : ∀ u ∈ uIcc a b, HasDerivAt
                (fun x => exp (-(m ^ 2 / 2)) * x + (-m * exp (-(m ^ 2 / 2))) * (x - m) ^ 2 / 2)
                (T u) u := fun u _ => by
            have h1 := (hasDerivAt_id u).const_mul (exp (-(m ^ 2 / 2)))
            have h2 := ((((hasDerivAt_id u).sub_const m).pow 2).const_mul
                (-m * exp (-(m ^ 2 / 2)))).div_const 2
            refine (h1.add h2).congr_deriv ?_
            unfold T; simp only [id_eq]; norm_num; ring
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd
            ((by fun_prop : Continuous T).intervalIntegrable a b)]
        unfold m; ring
    rw [← hT]
    exact intervalIntegral.integral_mono_on hab
        ((by fun_prop : Continuous fun x => exp (-(x ^ 2 / 2))).intervalIntegrable a b)
        ((by fun_prop : Continuous T).intervalIntegrable a b)
        fun u hu => exp_half_sq_le_tangent hm0 hm1 (ha.trans hu.1) (hu.2.trans hb)

private theorem exp_half_sq_le_chord {a b u : ℝ} (ha : 1 ≤ a) (hu1 : a ≤ u) (hu2 : u ≤ b) :
        exp (-(u ^ 2 / 2)) ≤
            exp (-(a ^ 2 / 2)) + (exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2))) * (u - a) / (b - a) := by
    rcases eq_or_lt_of_le hu1 with h1 | hau
    · subst h1; simp
    rcases eq_or_lt_of_le hu2 with h2 | hub
    · rw [h2]; have hba : b - a ≠ 0 := by linarith
      rw [mul_div_cancel_right₀ _ hba]; linarith
    have hmono : MonotoneOn (fun x => -x * exp (-(x ^ 2 / 2))) (Icc a b) := by
        apply monotoneOn_of_deriv_nonneg (convex_Icc a b)
        · exact (by fun_prop : Continuous fun x => -x * exp (-(x ^ 2 / 2))).continuousOn
        · intro x _; exact (exp_half_sq_deriv2 x).differentiableAt.differentiableWithinAt
        · intro x hx
          rw [(exp_half_sq_deriv2 x).deriv]
          have hx1 : 1 ≤ x := ha.trans (interior_subset hx).1
          exact mul_nonneg (by nlinarith) (exp_pos _).le
    obtain ⟨c1, hc1, hslope1⟩ := exists_hasDerivAt_eq_slope (fun x => exp (-(x ^ 2 / 2)))
        (fun x => -x * exp (-(x ^ 2 / 2))) hau
        (by fun_prop : Continuous fun x => exp (-(x ^ 2 / 2))).continuousOn
        (fun x _ => exp_half_sq_deriv1 x)
    obtain ⟨c2, hc2, hslope2⟩ := exists_hasDerivAt_eq_slope (fun x => exp (-(x ^ 2 / 2)))
        (fun x => -x * exp (-(x ^ 2 / 2))) hub
        (by fun_prop : Continuous fun x => exp (-(x ^ 2 / 2))).continuousOn
        (fun x _ => exp_half_sq_deriv1 x)
    have hle := hmono ⟨hc1.1.le, hc1.2.le.trans hub.le⟩ ⟨hau.le.trans hc2.1.le, hc2.2.le⟩
        (hc1.2.trans hc2.1).le
    dsimp only at hle
    rw [hslope1, hslope2] at hle
    have h1 : 0 < u - a := sub_pos.mpr hau
    have h2 : 0 < b - u := sub_pos.mpr hub
    have h3 : 0 < b - a := by linarith
    have hcross : (exp (-(u ^ 2 / 2)) - exp (-(a ^ 2 / 2))) * (b - u) ≤
            (exp (-(b ^ 2 / 2)) - exp (-(u ^ 2 / 2))) * (u - a) := by
        rw [div_le_div_iff₀ h1 h2] at hle; exact hle
    rw [add_comm, ← sub_le_iff_le_add, le_div_iff₀ h3]
    nlinarith

private theorem integral_exp_half_sq_le_trap {a b : ℝ} (ha : 1 ≤ a) (hab : a ≤ b) :
        ∫ u in a..b, exp (-(u ^ 2 / 2)) ≤ (b - a) / 2 * (exp (-(a ^ 2 / 2)) + exp (-(b ^ 2 / 2))) := by
    rcases eq_or_lt_of_le hab with rfl | hlt
    · simp
    let L : ℝ → ℝ := fun u =>
        exp (-(a ^ 2 / 2)) + (exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2))) * (u - a) / (b - a)
    have hL : ∫ u in a..b, L u = (b - a) / 2 * (exp (-(a ^ 2 / 2)) + exp (-(b ^ 2 / 2))) := by
        have hd : ∀ u ∈ uIcc a b, HasDerivAt
                (fun x => exp (-(a ^ 2 / 2)) * (x - a) +
                    (exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2))) * (x - a) ^ 2 / (2 * (b - a)))
                (L u) u := fun u _ => by
            have h1 := ((hasDerivAt_id u).sub_const a).const_mul (exp (-(a ^ 2 / 2)))
            have h2 := ((((hasDerivAt_id u).sub_const a).pow 2).const_mul
                (exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2)))).div_const (2 * (b - a))
            refine (h1.add h2).congr_deriv ?_
            unfold L; simp only [id_eq]; norm_num
            have hba : b - a ≠ 0 := by linarith
            field_simp
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd
            ((by fun_prop : Continuous L).intervalIntegrable a b)]
        field_simp [show b - a ≠ 0 by linarith]; ring
    rw [← hL]
    exact intervalIntegral.integral_mono_on hab
        ((by fun_prop : Continuous fun x => exp (-(x ^ 2 / 2))).intervalIntegrable a b)
        ((by fun_prop : Continuous L).intervalIntegrable a b)
        fun u hu => exp_half_sq_le_chord ha hu.1 hu.2

private theorem massUp_ge {m_pow k : ℕ} (hm : m_pow ≤ 18) :
        ∫ u in ((k : ℝ) / (2 : ℝ) ^ m_pow)..(((k + 1 : ℕ) : ℝ) / (2 : ℝ) ^ m_pow),
            exp (-(u ^ 2 / 2)) ≤ val (massUp m_pow k : ℤ) := by
    set a : ℝ := (k : ℝ) / (2 : ℝ) ^ m_pow
    set b : ℝ := ((k + 1 : ℕ) : ℝ) / (2 : ℝ) ^ m_pow
    have hpow : (0 : ℝ) < (2 : ℝ) ^ m_pow := by positivity
    have hab : a ≤ b := by unfold a b; gcongr; omega
    have ha0 : 0 ≤ a := by unfold a; positivity
    have hba : b - a = 1 / (2 : ℝ) ^ m_pow := by unfold a b; push_cast; ring
    have hu1_eq : Nat.shiftLeft 1 m_pow = 2 ^ m_pow := by
        change 1 <<< m_pow = 2 ^ m_pow; rw [Nat.shiftLeft_eq]; ring
    unfold massUp
    by_cases hle : k + 1 ≤ Nat.shiftLeft 1 m_pow
    · have hb_true : Nat.ble (Nat.add k 1) (Nat.shiftLeft 1 m_pow) = true := Nat.ble_eq.mpr hle
      rw [if_pos hb_true]
      have hb1 : b ≤ 1 := by
          unfold b; rw [div_le_one hpow]; rw [hu1_eq] at hle; exact_mod_cast hle
      have hmid := integral_exp_half_sq_le_mid ha0 hab hb1
      rw [hba] at hmid
      have hkm : val ((Nat.shiftLeft (Nat.mul (Nat.add (Nat.mul 2 k) 1) (Nat.add (Nat.mul 2 k) 1))
              (Nat.sub 37 (Nat.mul 2 m_pow)) : ℕ) : ℤ) = ((a + b) / 2) ^ 2 / 2 := by
          rw [val_shiftLeft]
          change (((2 * k + 1) * (2 * k + 1) : ℕ) : ℝ) * (2 : ℝ) ^ (37 - 2 * m_pow) / 2 ^ 40 = _
          rw [pow_two_cancel_div _ (by omega : 2 * m_pow ≤ 37)]
          unfold a b; push_cast
          have hmp2 : ((2 : ℝ) ^ m_pow) ^ 2 = (2 : ℝ) ^ (2 * m_pow) := by rw [← pow_mul, mul_comm]
          rw [← hmp2]; ring
      have hem := le_nexpNegUp (Nat.shiftLeft (Nat.mul (Nat.add (Nat.mul 2 k) 1) (Nat.add (Nat.mul 2 k) 1))
          (Nat.sub 37 (Nat.mul 2 m_pow)))
      rw [hkm] at hem
      have hdiv := le_val_cdiv (nexpNegUp (Nat.shiftLeft (Nat.mul (Nat.add (Nat.mul 2 k) 1) (Nat.add (Nat.mul 2 k) 1))
          (Nat.sub 37 (Nat.mul 2 m_pow)))) (Nat.shiftLeft 1 m_pow) (by rw [hu1_eq]; positivity)
      have hcast_u1 : ((Nat.shiftLeft 1 m_pow : ℕ) : ℝ) = (2 : ℝ) ^ m_pow := by
          rw [hu1_eq]; push_cast; rfl
      rw [hcast_u1] at hdiv
      have hmul : 1 / (2 : ℝ) ^ m_pow * exp (-(((a + b) / 2) ^ 2 / 2)) ≤
              val (nexpNegUp (Nat.shiftLeft (Nat.mul (Nat.add (Nat.mul 2 k) 1) (Nat.add (Nat.mul 2 k) 1))
                  (Nat.sub 37 (Nat.mul 2 m_pow))) : ℤ) / (2 : ℝ) ^ m_pow := by
          rw [one_div, inv_mul_eq_div]; exact div_le_div_of_nonneg_right hem hpow.le
      exact hmid.trans (hmul.trans hdiv)
    · have hb_false : ¬ Nat.ble (Nat.add k 1) (Nat.shiftLeft 1 m_pow) = true :=
          fun hc => hle (Nat.ble_eq.mp hc)
      rw [if_neg hb_false]
      have ha1 : 1 ≤ a := by
          unfold a; rw [one_le_div hpow]; rw [hu1_eq] at hle
          have hkge : 2 ^ m_pow ≤ k := by omega
          exact_mod_cast hkge
      have htrap := integral_exp_half_sq_le_trap ha1 hab
      rw [hba] at htrap
      have hka : val ((Nat.shiftLeft (Nat.mul k k) (Nat.sub 39 (Nat.mul 2 m_pow)) : ℕ) : ℤ) = a ^ 2 / 2 := by
          rw [val_shiftLeft]
          change ((k * k : ℕ) : ℝ) * (2 : ℝ) ^ (39 - 2 * m_pow) / 2 ^ 40 = _
          rw [pow_two_cancel_div _ (by omega : 2 * m_pow ≤ 39)]
          unfold a; push_cast
          have hmp2 : ((2 : ℝ) ^ m_pow) ^ 2 = (2 : ℝ) ^ (2 * m_pow) := by rw [← pow_mul, mul_comm]
          rw [div_pow, hmp2]; ring
      have hkb : val ((Nat.shiftLeft (Nat.mul (Nat.add k 1) (Nat.add k 1))
              (Nat.sub 39 (Nat.mul 2 m_pow)) : ℕ) : ℤ) = b ^ 2 / 2 := by
          rw [val_shiftLeft]
          change (((k + 1) * (k + 1) : ℕ) : ℝ) * (2 : ℝ) ^ (39 - 2 * m_pow) / 2 ^ 40 = _
          rw [pow_two_cancel_div _ (by omega : 2 * m_pow ≤ 39)]
          unfold b; push_cast
          have hmp2 : ((2 : ℝ) ^ m_pow) ^ 2 = (2 : ℝ) ^ (2 * m_pow) := by rw [← pow_mul, mul_comm]
          rw [div_pow, hmp2]; ring
      have hea := le_nexpNegUp (Nat.shiftLeft (Nat.mul k k) (Nat.sub 39 (Nat.mul 2 m_pow)))
      have heb := le_nexpNegUp (Nat.shiftLeft (Nat.mul (Nat.add k 1) (Nat.add k 1)) (Nat.sub 39 (Nat.mul 2 m_pow)))
      rw [hka] at hea; rw [hkb] at heb
      have hu2_eq : Nat.shiftLeft 1 (Nat.add m_pow 1) = 2 ^ (m_pow + 1) := by
          change 1 <<< (m_pow + 1) = 2 ^ (m_pow + 1); rw [Nat.shiftLeft_eq]; ring
      have hdiv := le_val_cdiv (Nat.add (nexpNegUp (Nat.shiftLeft (Nat.mul k k) (Nat.sub 39 (Nat.mul 2 m_pow))))
          (nexpNegUp (Nat.shiftLeft (Nat.mul (Nat.add k 1) (Nat.add k 1)) (Nat.sub 39 (Nat.mul 2 m_pow)))))
          (Nat.shiftLeft 1 (Nat.add m_pow 1)) (by rw [hu2_eq]; positivity)
      have hcast_u2 : ((Nat.shiftLeft 1 (Nat.add m_pow 1) : ℕ) : ℝ) = (2 : ℝ) ^ (m_pow + 1) := by
          rw [hu2_eq]; push_cast; rfl
      rw [hcast_u2] at hdiv
      rw [show ((Nat.add (nexpNegUp (Nat.shiftLeft (Nat.mul k k) (Nat.sub 39 (Nat.mul 2 m_pow))))
          (nexpNegUp (Nat.shiftLeft (Nat.mul (Nat.add k 1) (Nat.add k 1)) (Nat.sub 39 (Nat.mul 2 m_pow)))) : ℕ) : ℤ) =
          (nexpNegUp (Nat.shiftLeft (Nat.mul k k) (Nat.sub 39 (Nat.mul 2 m_pow))) : ℤ) +
          (nexpNegUp (Nat.shiftLeft (Nat.mul (Nat.add k 1) (Nat.add k 1)) (Nat.sub 39 (Nat.mul 2 m_pow))) : ℤ)
          from Nat.cast_add _ _, val_add] at hdiv
      have hmul : 1 / (2 : ℝ) ^ m_pow / 2 * (exp (-(a ^ 2 / 2)) + exp (-(b ^ 2 / 2))) ≤
              (val (nexpNegUp (Nat.shiftLeft (Nat.mul k k) (Nat.sub 39 (Nat.mul 2 m_pow))) : ℤ) +
               val (nexpNegUp (Nat.shiftLeft (Nat.mul (Nat.add k 1) (Nat.add k 1)) (Nat.sub 39 (Nat.mul 2 m_pow))) : ℤ)) /
              (2 : ℝ) ^ (m_pow + 1) := by
          rw [show (2 : ℝ) ^ (m_pow + 1) = (2 : ℝ) ^ m_pow * 2 by ring,
              show (1 : ℝ) / (2 : ℝ) ^ m_pow / 2 * (exp (-(a ^ 2 / 2)) + exp (-(b ^ 2 / 2))) =
              (exp (-(a ^ 2 / 2)) + exp (-(b ^ 2 / 2))) / ((2 : ℝ) ^ m_pow * 2) by ring]
          exact div_le_div_of_nonneg_right (add_le_add hea heb) (by positivity)
      exact htrap.trans (hmul.trans hdiv)

private theorem tilt_neg_eq (d z : ℝ) : tilt (-d) z = exp (-(d * z + d ^ 2 / 2)) := by
    unfold tilt; congr 1; ring

private theorem tilt_neg_neg_eq (d x : ℝ) : tilt (-d) (-x) = exp (d * x - d ^ 2 / 2) := by
    unfold tilt; congr 1; ring

private theorem dualA_pos_of_cond {d0 d1 a b d : ℝ} (hd0_pos : 0 < d0) (hd1_le : d0 ≤ d)
        (hd2_le : d ≤ d1) (hb0 : 0 ≤ b) (hb1 : b < 1) (habd : b * d1 < a)
        (hc1 : 1 ≤ ((a - b * d1) * d0 + b) * exp (-(d1 ^ 2 / 2))) :
        ∀ z : ℝ, 0 < dualA d a b z := by
    have hd_pos : 0 < d := hd0_pos.trans_le hd1_le
    have habd' : 0 < a - b * d := by nlinarith
    intro z
    unfold dualA
    rcases le_total 0 z with hz | hz
    · rw [tilt_neg_eq]
      have hexp_lt : exp (-(d * z + d ^ 2 / 2)) < 1 := by
          rw [exp_lt_one_iff]; nlinarith [mul_nonneg hd_pos.le hz, sq_pos_of_pos hd_pos]
      have h1mb : 0 ≤ 1 - b * exp (-(d * z + d ^ 2 / 2)) := by
          nlinarith [exp_pos (-(d * z + d ^ 2 / 2))]
      have heq : z + (a - b * (z + d)) * exp (-(d * z + d ^ 2 / 2)) =
              z * (1 - b * exp (-(d * z + d ^ 2 / 2))) + (a - b * d) * exp (-(d * z + d ^ 2 / 2)) := by
          ring
      rw [heq]
      exact add_pos_of_nonneg_of_pos (mul_nonneg hz h1mb) (mul_pos habd' (exp_pos _))
    · set x := -z
      have hx : 0 ≤ x := by unfold x; linarith
      have hzx : z = -x := by unfold x; ring
      rw [hzx, tilt_neg_neg_eq]
      have hsplit : exp (d * x - d ^ 2 / 2) = exp (d * x) * exp (-(d ^ 2 / 2)) := by
          rw [← exp_add, sub_eq_add_neg]
      have hE0 : exp (-(d1 ^ 2 / 2)) ≤ exp (-(d ^ 2 / 2)) :=
          exp_le_exp.mpr (by nlinarith)
      have hlin : 1 + d * x ≤ exp (d * x) := by linarith [Real.add_one_le_exp (d * x)]
      have hcoef : 0 < a - b * d1 + b * x := by nlinarith
      have hcoef_le : a - b * d1 + b * x ≤ a - b * (-x + d) := by nlinarith
      have hprod : (a - b * d1 + b * x) * ((1 + d0 * x) * exp (-(d1 ^ 2 / 2))) ≤
              (a - b * (-x + d)) * (exp (d * x) * exp (-(d ^ 2 / 2))) := by
          have h1 : (1 + d0 * x) * exp (-(d1 ^ 2 / 2)) ≤ exp (d * x) * exp (-(d ^ 2 / 2)) :=
              mul_le_mul (by nlinarith) hE0 (exp_pos _).le (exp_pos _).le
          exact mul_le_mul hcoef_le h1 (mul_nonneg (by positivity) (exp_pos _).le) (by linarith)
      rw [hsplit]
      have h0 : 0 < (a - b * d1) * exp (-(d1 ^ 2 / 2)) := mul_pos (by linarith) (exp_pos _)
      have h2 : 0 ≤ b * d0 * exp (-(d1 ^ 2 / 2)) * x ^ 2 := by positivity
      have hexp_alg : -x + (a - b * d1 + b * x) * ((1 + d0 * x) * exp (-(d1 ^ 2 / 2))) =
              (a - b * d1) * exp (-(d1 ^ 2 / 2)) +
              (((a - b * d1) * d0 + b) * exp (-(d1 ^ 2 / 2)) - 1) * x +
              b * d0 * exp (-(d1 ^ 2 / 2)) * x ^ 2 := by ring
      have hterm1 : 0 ≤ (((a - b * d1) * d0 + b) * exp (-(d1 ^ 2 / 2)) - 1) * x :=
          mul_nonneg (by linarith) hx
      linarith

private theorem posCellFinish_spec {A_dn L2_up mass : ℕ} {u0 u1 d a b : ℝ}
        (hab : u0 ≤ u1)
        (hAle : ∀ z ∈ Icc u0 u1, val (A_dn : ℤ) ≤ dualA d a b z)
        (hL2 : ∀ z ∈ Icc u0 u1, dualL d b z ^ 2 ≤ val (L2_up : ℤ))
        (hmass : ∫ u in u0..u1, exp (-(u ^ 2 / 2)) ≤ val (mass : ℤ))
        (hcont : Continuous fun z => exp (-(z ^ 2 / 2)) * dualRatio d a b z)
        (hok : (posCellFinish A_dn L2_up mass).1 = true) :
        ∫ z in u0..u1, exp (-(z ^ 2 / 2)) * dualRatio d a b z ≤
            val ((posCellFinish A_dn L2_up mass).2 : ℤ) := by
    unfold posCellFinish at hok ⊢
    split_ifs at hok ⊢ with hlt
    · have hApos : 0 < A_dn := Nat.blt_eq.mp hlt
      have hpt : ∀ z ∈ Icc u0 u1, dualRatio d a b z ≤ val (ndivUp L2_up A_dn : ℤ) := fun z hz => by
          unfold dualRatio
          have h1 : dualL d b z ^ 2 / dualA d a b z ≤ val (L2_up : ℤ) / val (A_dn : ℤ) :=
              div_le_div₀ (val_nat_nonneg _) (hL2 z hz) (val_pos (Int.natCast_pos.mpr hApos)) (hAle z hz)
          exact h1.trans (le_ndivUp L2_up hApos)
      have hint := intervalIntegral.integral_mono_on (μ := volume) hab (hcont.intervalIntegrable (μ := volume) u0 u1)
          ((by fun_prop : Continuous fun z => exp (-(z ^ 2 / 2)) * val (ndivUp L2_up A_dn : ℤ)).intervalIntegrable (μ := volume) u0 u1)
          fun z hz => mul_le_mul_of_nonneg_left (hpt z hz) (exp_pos _).le
      rw [intervalIntegral.integral_mul_const] at hint
      exact hint.trans ((mul_le_mul_of_nonneg_right hmass (val_nat_nonneg _)).trans (le_nmulUp _ _))

private theorem posCellBody_spec {u0f af bu1d1 e_dn e_up L2_up mass : ℕ}
        {u0 u1 d a b D1 : ℝ} (hab : u0 ≤ u1) (hb_nn : 0 ≤ b) (hd2 : d ≤ D1)
        (hu0f : val (u0f : ℤ) = u0) (haf : val (af : ℤ) = a)
        (hbu1d1 : b * (u1 + D1) ≤ val (bu1d1 : ℤ))
        (he_dn : ∀ z ∈ Icc u0 u1, val (e_dn : ℤ) ≤ tilt (-d) z)
        (he_up : ∀ z ∈ Icc u0 u1, tilt (-d) z ≤ val (e_up : ℤ))
        (hL2 : ∀ z ∈ Icc u0 u1, dualL d b z ^ 2 ≤ val (L2_up : ℤ))
        (hmass : ∫ u in u0..u1, exp (-(u ^ 2 / 2)) ≤ val (mass : ℤ))
        (hcont : Continuous fun z => exp (-(z ^ 2 / 2)) * dualRatio d a b z)
        (hok : (posCellBody u0f af bu1d1 e_dn e_up L2_up mass).1 = true) :
        ∫ z in u0..u1, exp (-(z ^ 2 / 2)) * dualRatio d a b z ≤
            val ((posCellBody u0f af bu1d1 e_dn e_up L2_up mass).2 : ℤ) := by
    unfold posCellBody at hok ⊢
    refine posCellFinish_spec hab (fun z hz => ?_) hL2 hmass hcont hok
    unfold dualA
    split_ifs with hle_b
    · have hle : bu1d1 ≤ af := Nat.ble_eq.mp hle_b
      have hcoef : val (Nat.sub af bu1d1 : ℤ) ≤ a - b * (z + d) := by
          rw [val_natSub hle, haf]
          have hzd : b * (z + d) ≤ b * (u1 + D1) :=
              mul_le_mul_of_nonneg_left (by linarith only [hz.2, hd2]) hb_nn
          linarith only [hbu1d1, hzd]
      have hmul : val (nmulDn (Nat.sub af bu1d1) e_dn : ℤ) ≤ (a - b * (z + d)) * tilt (-d) z :=
          (nmulDn_le _ _).trans (mul_le_mul hcoef (he_dn z hz) (val_nat_nonneg _)
              ((val_nat_nonneg _).trans hcoef))
      rw [val_natAdd, hu0f]
      linarith only [hz.1, hmul]
    · have haf_le : af ≤ bu1d1 := by
          have : ¬ bu1d1 ≤ af := fun hc => hle_b (Nat.ble_eq.mpr hc)
          omega
      have hcoef : -(val (Nat.sub bu1d1 af : ℤ)) ≤ a - b * (z + d) := by
          rw [val_natSub haf_le, haf]
          have hzd : b * (z + d) ≤ b * (u1 + D1) :=
              mul_le_mul_of_nonneg_left (by linarith only [hz.2, hd2]) hb_nn
          linarith only [hbu1d1, hzd]
      have hterm : -(val (nmulUp (Nat.sub bu1d1 af) e_up : ℤ)) ≤ (a - b * (z + d)) * tilt (-d) z := by
          have h1 : val (Nat.sub bu1d1 af : ℤ) * tilt (-d) z ≤ val (nmulUp (Nat.sub bu1d1 af) e_up : ℤ) :=
              (mul_le_mul_of_nonneg_left (he_up z hz) (val_nat_nonneg _)).trans (le_nmulUp _ _)
          have h2 : -(val (Nat.sub bu1d1 af : ℤ)) * tilt (-d) z ≤ (a - b * (z + d)) * tilt (-d) z :=
              mul_le_mul_of_nonneg_right hcoef (by rw [tilt_neg_eq]; exact (exp_pos _).le)
          linarith only [h1, h2]
      by_cases hlt : nmulUp (Nat.sub bu1d1 af) e_up ≤ u0f
      · rw [val_natSub hlt, hu0f]
        linarith only [hz.1, hterm]
      · have hsub0 : Nat.sub u0f (nmulUp (Nat.sub bu1d1 af) e_up) = 0 :=
            Nat.sub_eq_zero_of_le (Nat.le_of_not_ge hlt)
        exfalso
        rw [if_neg hle_b, hsub0] at hok
        unfold posCellFinish at hok; simp at hok

private theorem negCellBody_spec {x1f prod L2_up mass : ℕ}
        {x0 x1 d a b : ℝ} (hab : x0 ≤ x1) (hx1f : val (x1f : ℤ) = x1)
        (hprod : ∀ x ∈ Icc x0 x1, val (prod : ℤ) ≤ (a - b * (-x + d)) * tilt (-d) (-x))
        (hL2 : ∀ x ∈ Icc x0 x1, dualL d b (-x) ^ 2 ≤ val (L2_up : ℤ))
        (hmass : ∫ u in x0..x1, exp (-(u ^ 2 / 2)) ≤ val (mass : ℤ))
        (hcont : Continuous fun x => exp (-(x ^ 2 / 2)) * dualRatio d a b (-x))
        (hok : (negCellBody x1f prod L2_up mass).1 = true) :
        ∫ x in x0..x1, exp (-(x ^ 2 / 2)) * dualRatio d a b (-x) ≤
            val ((negCellBody x1f prod L2_up mass).2 : ℤ) := by
    unfold negCellBody at hok ⊢
    split_ifs at hok ⊢ with hlt
    · have hlt' : x1f < prod := Nat.blt_eq.mp hlt
      have hApos : 0 < Nat.sub prod x1f := show 0 < prod - x1f by omega
      have hAle : ∀ x ∈ Icc x0 x1, val (Nat.sub prod x1f : ℤ) ≤ dualA d a b (-x) := fun x hx => by
          unfold dualA
          change val ((prod - x1f : ℕ) : ℤ) ≤ _
          rw [Nat.cast_sub hlt'.le, val_sub, hx1f]
          linarith only [hx.2, hprod x hx]
      have hpt : ∀ x ∈ Icc x0 x1, dualRatio d a b (-x) ≤ val (ndivUp L2_up (Nat.sub prod x1f) : ℤ) :=
          fun x hx => by
              unfold dualRatio
              have h1 : dualL d b (-x) ^ 2 / dualA d a b (-x) ≤ val (L2_up : ℤ) / val (Nat.sub prod x1f : ℤ) :=
                  div_le_div₀ (val_nat_nonneg _) (hL2 x hx) (val_pos (Int.natCast_pos.mpr hApos)) (hAle x hx)
              exact h1.trans (le_ndivUp L2_up hApos)
      have hint := intervalIntegral.integral_mono_on (μ := volume) hab (hcont.intervalIntegrable (μ := volume) x0 x1)
          ((by fun_prop : Continuous fun x => exp (-(x ^ 2 / 2)) *
              val (ndivUp L2_up (Nat.sub prod x1f) : ℤ)).intervalIntegrable (μ := volume) x0 x1)
          fun x hx => mul_le_mul_of_nonneg_left (hpt x hx) (exp_pos _).le
      rw [intervalIntegral.integral_mul_const] at hint
      exact hint.trans ((mul_le_mul_of_nonneg_right hmass (val_nat_nonneg _)).trans (le_nmulUp _ _))

private theorem posCell_spec {d0 d1 a16 b16 m_pow k : ℕ} {d : ℝ}
        (hm : m_pow ≤ 18) (hd1 : (d0 : ℝ) / 256 ≤ d) (hd2 : d ≤ (d1 : ℝ) / 256)
        (hposA : ∀ z, 0 < dualA d ((a16 : ℝ) / 16) ((b16 : ℝ) / 16) z)
        (hok : (posCell d0 d1 a16 b16 m_pow k).1 = true) :
        ∫ z in ((k : ℝ) / (2 : ℝ) ^ m_pow)..(((k + 1 : ℕ) : ℝ) / (2 : ℝ) ^ m_pow),
            exp (-(z ^ 2 / 2)) * dualRatio d ((a16 : ℝ) / 16) ((b16 : ℝ) / 16) z ≤
            val ((posCell d0 d1 a16 b16 m_pow k).2 : ℤ) := by
    let D0 : ℝ := (d0 : ℝ) / 256
    let D1 : ℝ := (d1 : ℝ) / 256
    let a : ℝ := (a16 : ℝ) / 16
    let b : ℝ := (b16 : ℝ) / 16
    let u0 : ℝ := (k : ℝ) / (2 : ℝ) ^ m_pow
    let u1 : ℝ := ((k + 1 : ℕ) : ℝ) / (2 : ℝ) ^ m_pow
    have hpow : (0 : ℝ) < (2 : ℝ) ^ m_pow := pow_pos (by norm_num) m_pow
    have hab : u0 ≤ u1 := div_le_div_of_nonneg_right (by exact_mod_cast Nat.le_succ k) hpow.le
    have hu0_nn : 0 ≤ u0 := div_nonneg (Nat.cast_nonneg _) hpow.le
    have hD0_nn : 0 ≤ D0 := div_nonneg (Nat.cast_nonneg _) (by norm_num)
    have hd_nn : 0 ≤ d := hD0_nn.trans hd1
    have hb_nn : 0 ≤ b := div_nonneg (Nat.cast_nonneg _) (by norm_num)
    let d1f := Nat.shiftLeft d1 32
    let af := Nat.shiftLeft a16 36
    let bf := Nat.shiftLeft b16 36
    let u0f := Nat.shiftLeft k (Nat.sub 40 m_pow)
    let u1f := Nat.shiftLeft (Nat.add k 1) (Nat.sub 40 m_pow)
    let sdu := Nat.sub 32 m_pow
    let d0u0 := Nat.shiftLeft (Nat.mul d0 k) sdu
    let d1u1 := Nat.shiftLeft (Nat.mul d1 (Nat.add k 1)) sdu
    let arg_hi := Nat.add d1u1 (Nat.shiftLeft (Nat.mul d1 d1) 23)
    let arg_lo := Nat.add d0u0 (Nat.shiftLeft (Nat.mul d0 d0) 23)
    let e_dn := nexpNegDn arg_hi
    let e_up := nexpNegUp arg_lo
    let Lmax := max (natDist (Nat.add N1 d0u0) (nmulUp bf e_up))
                    (natDist (Nat.add N1 d1u1) (nmulDn bf e_dn))
    let L2_up := nmulUp Lmax Lmax
    let bu1d1 := nmulUp bf (Nat.add u1f d1f)
    have hd1f : val (d1f : ℤ) = D1 := by rw [show d1f = Nat.shiftLeft d1 32 from rfl, val_shiftLeft]; ring
    have haf : val (af : ℤ) = a := by rw [show af = Nat.shiftLeft a16 36 from rfl, val_shiftLeft]; ring
    have hbf : val (bf : ℤ) = b := by rw [show bf = Nat.shiftLeft b16 36 from rfl, val_shiftLeft]; ring
    have hu0f : val (u0f : ℤ) = u0 := by
        rw [show u0f = Nat.shiftLeft k (Nat.sub 40 m_pow) from rfl, val_shiftLeft]
        change (k : ℝ) * (2 : ℝ) ^ (40 - m_pow) / 2 ^ 40 = _
        rw [pow_two_cancel_div _ (by omega : m_pow ≤ 40)]; ring
    have hu1f : val (u1f : ℤ) = u1 := by
        rw [show u1f = Nat.shiftLeft (Nat.add k 1) (Nat.sub 40 m_pow) from rfl, val_shiftLeft]
        change (((k + 1 : ℕ) : ℝ)) * (2 : ℝ) ^ (40 - m_pow) / 2 ^ 40 = _
        rw [pow_two_cancel_div _ (by omega : m_pow ≤ 40)]; ring
    have hd0u0 : val (d0u0 : ℤ) = D0 * u0 := by
        rw [show d0u0 = Nat.shiftLeft (Nat.mul d0 k) sdu from rfl, val_shiftLeft]
        change ((d0 * k : ℕ) : ℝ) * (2 : ℝ) ^ (32 - m_pow) / 2 ^ 40 = _
        rw [pow_two_cancel_div _ (by omega : m_pow ≤ 32)]; dsimp only [D0, u0]; push_cast; ring
    have hd1u1 : val (d1u1 : ℤ) = D1 * u1 := by
        rw [show d1u1 = Nat.shiftLeft (Nat.mul d1 (Nat.add k 1)) sdu from rfl, val_shiftLeft]
        change ((d1 * (k + 1) : ℕ) : ℝ) * (2 : ℝ) ^ (32 - m_pow) / 2 ^ 40 = _
        rw [pow_two_cancel_div _ (by omega : m_pow ≤ 32)]; dsimp only [D1, u1]; push_cast; ring
    have harg_hi : val (arg_hi : ℤ) = D1 * u1 + D1 ^ 2 / 2 := by
        change val ((d1u1 + Nat.shiftLeft (Nat.mul d1 d1) 23 : ℕ) : ℤ) = _
        rw [Nat.cast_add, val_add, hd1u1, val_shiftLeft]
        change D1 * u1 + ((d1 * d1 : ℕ) : ℝ) * 2 ^ 23 / 2 ^ 40 = _
        dsimp only [D1]; push_cast; ring
    have harg_lo : val (arg_lo : ℤ) = D0 * u0 + D0 ^ 2 / 2 := by
        change val ((d0u0 + Nat.shiftLeft (Nat.mul d0 d0) 23 : ℕ) : ℤ) = _
        rw [Nat.cast_add, val_add, hd0u0, val_shiftLeft]
        change D0 * u0 + ((d0 * d0 : ℕ) : ℝ) * 2 ^ 23 / 2 ^ 40 = _
        dsimp only [D0]; push_cast; ring
    have he_dn : ∀ z ∈ Icc u0 u1, val (e_dn : ℤ) ≤ tilt (-d) z := fun z hz => by
        rw [tilt_neg_eq]
        refine (nexpNegDn_le arg_hi).trans (exp_le_exp.mpr ?_)
        rw [harg_hi]
        have h1 : d * z ≤ D1 * u1 := mul_le_mul hd2 hz.2 (hu0_nn.trans hz.1) (hd_nn.trans hd2)
        have h2 : d ^ 2 ≤ D1 ^ 2 := by rw [sq, sq]; exact mul_le_mul hd2 hd2 hd_nn (hd_nn.trans hd2)
        linarith only [h1, h2]
    have he_up : ∀ z ∈ Icc u0 u1, tilt (-d) z ≤ val (e_up : ℤ) := fun z hz => by
        rw [tilt_neg_eq]
        refine (exp_le_exp.mpr ?_).trans (le_nexpNegUp arg_lo)
        rw [harg_lo]
        have h1 : D0 * u0 ≤ d * z := mul_le_mul hd1 hz.1 hu0_nn hd_nn
        have h2 : D0 ^ 2 ≤ d ^ 2 := by rw [sq, sq]; exact mul_le_mul hd1 hd1 hD0_nn hd_nn
        linarith only [h1, h2]
    have hL2 : ∀ z ∈ Icc u0 u1, dualL d b z ^ 2 ≤ val (L2_up : ℤ) := fun z hz => by
        have hL_lo : val (Nat.add N1 d0u0 : ℤ) - val (nmulUp bf e_up : ℤ) ≤ dualL d b z := by
            unfold dualL
            change val ((N1 + d0u0 : ℕ) : ℤ) - _ ≤ _
            rw [Nat.cast_add, val_add, val_N1, hd0u0]
            have h1 : D0 * u0 ≤ d * z := mul_le_mul hd1 hz.1 hu0_nn hd_nn
            have h2 : b * tilt (-d) z ≤ val (nmulUp bf e_up : ℤ) := by
                have hbe : b * tilt (-d) z ≤ val (bf : ℤ) * val (e_up : ℤ) := by
                    rw [hbf]; exact mul_le_mul_of_nonneg_left (he_up z hz) hb_nn
                exact hbe.trans (le_nmulUp bf e_up)
            linarith only [h1, h2]
        have hL_hi : dualL d b z ≤ val (Nat.add N1 d1u1 : ℤ) - val (nmulDn bf e_dn : ℤ) := by
            unfold dualL
            change _ ≤ val ((N1 + d1u1 : ℕ) : ℤ) - _
            rw [Nat.cast_add, val_add, val_N1, hd1u1]
            have h1 : d * z ≤ D1 * u1 := mul_le_mul hd2 hz.2 (hu0_nn.trans hz.1) (hd_nn.trans hd2)
            have h2 : val (nmulDn bf e_dn : ℤ) ≤ b * tilt (-d) z := by
                refine (nmulDn_le bf e_dn).trans ?_
                rw [hbf]; exact mul_le_mul_of_nonneg_left (he_dn z hz) hb_nn
            linarith only [h1, h2]
        have habs := abs_le_max_natDist hL_lo hL_hi
        have hsq : dualL d b z ^ 2 ≤ val (Lmax : ℤ) * val (Lmax : ℤ) := by
            rw [← sq_abs, sq]; exact mul_le_mul habs habs (abs_nonneg _) (val_nat_nonneg _)
        exact hsq.trans (le_nmulUp Lmax Lmax)
    have hbu1d1 : b * (u1 + D1) ≤ val (bu1d1 : ℤ) := by
        have hsum : val (Nat.add u1f d1f : ℤ) = u1 + D1 := by
            change val ((u1f + d1f : ℕ) : ℤ) = _; rw [Nat.cast_add, val_add, hu1f, hd1f]
        have h1 : b * (u1 + D1) = val (bf : ℤ) * val (Nat.add u1f d1f : ℤ) := by rw [hbf, hsum]
        rw [h1]; exact le_nmulUp bf (Nat.add u1f d1f)
    have hcont : Continuous (fun z => exp (-(z ^ 2 / 2)) * dualRatio d a b z) := by
        unfold dualRatio dualL dualA tilt
        exact Continuous.mul (by fun_prop) (Continuous.div (by fun_prop) (by fun_prop) fun z => (hposA z).ne')
    exact posCellBody_spec hab hb_nn hd2 hu0f haf hbu1d1 he_dn he_up hL2 (massUp_ge hm) hcont hok

private theorem dualL_neg_sq_le {d0x0 d1x1 bf e_dn e_up : ℕ} {D0 D1 d b x0 x1 x : ℝ}
        (hd1 : D0 ≤ d) (hd2 : d ≤ D1) (hd_nn : 0 ≤ d) (hb_nn : 0 ≤ b)
        (hx0_nn : 0 ≤ x0) (hx : x ∈ Icc x0 x1)
        (hd0x0 : val (d0x0 : ℤ) = D0 * x0) (hd1x1 : val (d1x1 : ℤ) = D1 * x1)
        (hbf : val (bf : ℤ) = b)
        (he_dn : val (e_dn : ℤ) ≤ tilt (-d) (-x)) (he_up : tilt (-d) (-x) ≤ val (e_up : ℤ)) :
        dualL d b (-x) ^ 2 ≤
            val (nmulUp (max (natDist N1 (Nat.add d1x1 (nmulUp bf e_up)))
                             (natDist N1 (Nat.add d0x0 (nmulDn bf e_dn))))
                        (max (natDist N1 (Nat.add d1x1 (nmulUp bf e_up)))
                             (natDist N1 (Nat.add d0x0 (nmulDn bf e_dn)))) : ℤ) := by
    have hL_lo : val (N1 : ℤ) - val (Nat.add d1x1 (nmulUp bf e_up) : ℤ) ≤ dualL d b (-x) := by
        unfold dualL
        rw [val_natAdd, val_N1, hd1x1]
        have h1 : d * x ≤ D1 * x1 := mul_le_mul hd2 hx.2 (hx0_nn.trans hx.1) (hd_nn.trans hd2)
        have h2 : b * tilt (-d) (-x) ≤ val (nmulUp bf e_up : ℤ) := by
            rw [← hbf]; exact (mul_le_mul_of_nonneg_left he_up (val_nat_nonneg _)).trans (le_nmulUp bf e_up)
        linarith only [h1, h2]
    have hL_hi : dualL d b (-x) ≤ val (N1 : ℤ) - val (Nat.add d0x0 (nmulDn bf e_dn) : ℤ) := by
        unfold dualL
        rw [val_natAdd, val_N1, hd0x0]
        have h1 : D0 * x0 ≤ d * x := mul_le_mul hd1 hx.1 hx0_nn hd_nn
        have h2 : val (nmulDn bf e_dn : ℤ) ≤ b * tilt (-d) (-x) :=
            (nmulDn_le bf e_dn).trans (by rw [hbf]; exact mul_le_mul_of_nonneg_left he_dn hb_nn)
        linarith only [h1, h2]
    have habs := abs_le_max_natDist hL_lo hL_hi
    have hsq : dualL d b (-x) ^ 2 ≤
            val ((max (natDist N1 (Nat.add d1x1 (nmulUp bf e_up)))
                      (natDist N1 (Nat.add d0x0 (nmulDn bf e_dn))) : ℕ) : ℤ) *
            val ((max (natDist N1 (Nat.add d1x1 (nmulUp bf e_up)))
                      (natDist N1 (Nat.add d0x0 (nmulDn bf e_dn))) : ℕ) : ℤ) := by
        rw [← sq_abs, sq]; exact mul_le_mul habs habs (abs_nonneg _) (val_nat_nonneg _)
    exact hsq.trans (le_nmulUp _ _)

private theorem neg_prod_le {af bf d1f x0f e_dn : ℕ} {D1 d a b x0 x : ℝ}
        (hd2 : d ≤ D1) (hb_nn : 0 ≤ b) (hx0 : x0 ≤ x)
        (haf : val (af : ℤ) = a) (hbf : val (bf : ℤ) = b)
        (hd1f : val (d1f : ℤ) = D1) (hx0f : val (x0f : ℤ) = x0)
        (habd : nmulUp bf d1f < af)
        (he_dn : val (e_dn : ℤ) ≤ tilt (-d) (-x)) :
        val (nmulDn (Nat.add (Nat.sub af (nmulUp bf d1f)) (nmulDn bf x0f)) e_dn : ℤ) ≤
            (a - b * (-x + d)) * tilt (-d) (-x) := by
    have hcoef : val (Nat.add (Nat.sub af (nmulUp bf d1f)) (nmulDn bf x0f) : ℤ) ≤ a - b * (-x + d) := by
        rw [val_natAdd, val_natSub habd.le, haf]
        have h1 : b * D1 ≤ val (nmulUp bf d1f : ℤ) := by
            rw [← hbf, ← hd1f]; exact le_nmulUp bf d1f
        have h2 : val (nmulDn bf x0f : ℤ) ≤ b * x0 := by
            refine (nmulDn_le bf x0f).trans ?_; rw [hbf, hx0f]
        have h3 : b * d ≤ b * D1 := mul_le_mul_of_nonneg_left hd2 hb_nn
        have h4 : b * x0 ≤ b * x := mul_le_mul_of_nonneg_left hx0 hb_nn
        linarith only [h1, h2, h3, h4]
    exact (nmulDn_le _ _).trans (mul_le_mul hcoef he_dn (val_nat_nonneg _)
        ((val_nat_nonneg _).trans hcoef))

private theorem negCell_spec {d0 d1 a16 b16 m_pow k : ℕ} {d : ℝ}
        (hm : m_pow ≤ 18) (hd1_bd : d1 ≤ 384) (hk_bd : k < Nat.shiftLeft 5 m_pow)
        (hd1 : (d0 : ℝ) / 256 ≤ d) (hd2 : d ≤ (d1 : ℝ) / 256)
        (habd_nat : nmulUp (Nat.shiftLeft b16 36) (Nat.shiftLeft d1 32) < Nat.shiftLeft a16 36)
        (hposA : ∀ z, 0 < dualA d ((a16 : ℝ) / 16) ((b16 : ℝ) / 16) z)
        (hok : (negCell d0 d1 a16 b16 m_pow k).1 = true) :
        ∫ x in ((k : ℝ) / (2 : ℝ) ^ m_pow)..(((k + 1 : ℕ) : ℝ) / (2 : ℝ) ^ m_pow),
            exp (-(x ^ 2 / 2)) * dualRatio d ((a16 : ℝ) / 16) ((b16 : ℝ) / 16) (-x) ≤
            val ((negCell d0 d1 a16 b16 m_pow k).2 : ℤ) := by
    let D0 : ℝ := (d0 : ℝ) / 256
    let D1 : ℝ := (d1 : ℝ) / 256
    let a : ℝ := (a16 : ℝ) / 16
    let b : ℝ := (b16 : ℝ) / 16
    let x0 : ℝ := (k : ℝ) / (2 : ℝ) ^ m_pow
    let x1 : ℝ := ((k + 1 : ℕ) : ℝ) / (2 : ℝ) ^ m_pow
    have hpow : (0 : ℝ) < (2 : ℝ) ^ m_pow := pow_pos (by norm_num) m_pow
    have hab : x0 ≤ x1 := div_le_div_of_nonneg_right (by exact_mod_cast Nat.le_succ k) hpow.le
    have hx0_nn : 0 ≤ x0 := div_nonneg (Nat.cast_nonneg _) hpow.le
    have hD0_nn : 0 ≤ D0 := div_nonneg (Nat.cast_nonneg _) (by norm_num)
    have hd_nn : 0 ≤ d := hD0_nn.trans hd1
    have hb_nn : 0 ≤ b := div_nonneg (Nat.cast_nonneg _) (by norm_num)
    let d0f := Nat.shiftLeft d0 32
    let d1f := Nat.shiftLeft d1 32
    let af := Nat.shiftLeft a16 36
    let bf := Nat.shiftLeft b16 36
    let x0f := Nat.shiftLeft k (Nat.sub 40 m_pow)
    let x1f := Nat.shiftLeft (Nat.add k 1) (Nat.sub 40 m_pow)
    let sdx := Nat.sub 32 m_pow
    let d0x0 := Nat.shiftLeft (Nat.mul d0 k) sdx
    let d1x0 := Nat.shiftLeft (Nat.mul d1 k) sdx
    let d1x1 := Nat.shiftLeft (Nat.mul d1 (Nat.add k 1)) sdx
    let h0 := Nat.shiftLeft (Nat.mul d0 d0) 23
    let h1 := Nat.shiftLeft (Nat.mul d1 d1) 23
    let e_dn := min (nexpDiffDn d0x0 h0) (nexpDiffDn d1x0 h1)
    let ds := min d1f (max d0f x1f)
    let e_up := nexpDiffUp (nmulUp ds x1f) (Nat.div (nmulDn ds ds) 2)
    let Lmax := max (natDist N1 (Nat.add d1x1 (nmulUp bf e_up)))
                    (natDist N1 (Nat.add d0x0 (nmulDn bf e_dn)))
    let L2_up := nmulUp Lmax Lmax
    let coef_dn := Nat.add (Nat.sub af (nmulUp bf d1f)) (nmulDn bf x0f)
    let prod := nmulDn coef_dn e_dn
    have hd0f : val (d0f : ℤ) = D0 := by rw [show d0f = Nat.shiftLeft d0 32 from rfl, val_shiftLeft]; ring
    have hd1f : val (d1f : ℤ) = D1 := by rw [show d1f = Nat.shiftLeft d1 32 from rfl, val_shiftLeft]; ring
    have haf : val (af : ℤ) = a := by rw [show af = Nat.shiftLeft a16 36 from rfl, val_shiftLeft]; ring
    have hbf : val (bf : ℤ) = b := by rw [show bf = Nat.shiftLeft b16 36 from rfl, val_shiftLeft]; ring
    have hx0f : val (x0f : ℤ) = x0 := by
        rw [show x0f = Nat.shiftLeft k (Nat.sub 40 m_pow) from rfl, val_shiftLeft]
        change (k : ℝ) * (2 : ℝ) ^ (40 - m_pow) / 2 ^ 40 = _
        rw [pow_two_cancel_div _ (by omega : m_pow ≤ 40)]; ring
    have hx1f : val (x1f : ℤ) = x1 := by
        rw [show x1f = Nat.shiftLeft (Nat.add k 1) (Nat.sub 40 m_pow) from rfl, val_shiftLeft]
        change (((k + 1 : ℕ) : ℝ)) * (2 : ℝ) ^ (40 - m_pow) / 2 ^ 40 = _
        rw [pow_two_cancel_div _ (by omega : m_pow ≤ 40)]; ring
    have hd0x0 : val (d0x0 : ℤ) = D0 * x0 := by
        rw [show d0x0 = Nat.shiftLeft (Nat.mul d0 k) sdx from rfl, val_shiftLeft]
        change ((d0 * k : ℕ) : ℝ) * (2 : ℝ) ^ (32 - m_pow) / 2 ^ 40 = _
        rw [pow_two_cancel_div _ (by omega : m_pow ≤ 32)]; dsimp only [D0, x0]; push_cast; ring
    have hd1x0 : val (d1x0 : ℤ) = D1 * x0 := by
        rw [show d1x0 = Nat.shiftLeft (Nat.mul d1 k) sdx from rfl, val_shiftLeft]
        change ((d1 * k : ℕ) : ℝ) * (2 : ℝ) ^ (32 - m_pow) / 2 ^ 40 = _
        rw [pow_two_cancel_div _ (by omega : m_pow ≤ 32)]; dsimp only [D1, x0]; push_cast; ring
    have hd1x1 : val (d1x1 : ℤ) = D1 * x1 := by
        rw [show d1x1 = Nat.shiftLeft (Nat.mul d1 (Nat.add k 1)) sdx from rfl, val_shiftLeft]
        change ((d1 * (k + 1) : ℕ) : ℝ) * (2 : ℝ) ^ (32 - m_pow) / 2 ^ 40 = _
        rw [pow_two_cancel_div _ (by omega : m_pow ≤ 32)]; dsimp only [D1, x1]; push_cast; ring
    have hh0 : val (h0 : ℤ) = D0 ^ 2 / 2 := by
        rw [show h0 = Nat.shiftLeft (Nat.mul d0 d0) 23 from rfl, val_shiftLeft]
        change ((d0 * d0 : ℕ) : ℝ) * 2 ^ 23 / 2 ^ 40 = _; dsimp only [D0]; push_cast; ring
    have hh1 : val (h1 : ℤ) = D1 ^ 2 / 2 := by
        rw [show h1 = Nat.shiftLeft (Nat.mul d1 d1) 23 from rfl, val_shiftLeft]
        change ((d1 * d1 : ℕ) : ℝ) * 2 ^ 23 / 2 ^ 40 = _; dsimp only [D1]; push_cast; ring
    have hds_val : val (ds : ℤ) = min D1 (max D0 x1) := by
        have hmax : val ((max d0f x1f : ℕ) : ℤ) = max D0 x1 := by
            rcases le_total d0f x1f with h | h
            · rw [max_eq_right h, max_eq_right (by rw [← hd0f, ← hx1f]; exact val_le (Int.ofNat_le.mpr h)), hx1f]
            · rw [max_eq_left h, max_eq_left (by rw [← hd0f, ← hx1f]; exact val_le (Int.ofNat_le.mpr h)), hd0f]
        change val ((min d1f (max d0f x1f) : ℕ) : ℤ) = _
        rcases le_total d1f (max d0f x1f) with h | h
        · rw [min_eq_left h, min_eq_left (by rw [← hd1f, ← hmax]; exact val_le (Int.ofNat_le.mpr h)), hd1f]
        · rw [min_eq_right h, min_eq_right (by rw [← hd1f, ← hmax]; exact val_le (Int.ofNat_le.mpr h)), hmax]
    have hx1_le5 : x1 ≤ 5 := by
        change ((k + 1 : ℕ) : ℝ) / (2 : ℝ) ^ m_pow ≤ 5; rw [div_le_iff₀ hpow]
        have hsh : Nat.shiftLeft 5 m_pow = 5 * 2 ^ m_pow := by
            change 5 <<< m_pow = _; rw [Nat.shiftLeft_eq]
        rw [hsh] at hk_bd
        have hk1 : k + 1 ≤ 5 * 2 ^ m_pow := hk_bd
        exact_mod_cast hk1
    have hD1_le : D1 ≤ 3 / 2 := by
        change (d1 : ℝ) / 256 ≤ 3 / 2; have : (d1 : ℝ) ≤ 384 := by exact_mod_cast hd1_bd
        linarith only [this]
    have hD0_d : D0 ≤ d := hd1
    have hd_D1 : d ≤ D1 := hd2
    have he_dn : ∀ x ∈ Icc x0 x1, val (e_dn : ℤ) ≤ tilt (-d) (-x) := fun x hx => by
        rw [tilt_neg_neg_eq]
        have hmin_le : min (D0 * x0 - D0 ^ 2 / 2) (D1 * x0 - D1 ^ 2 / 2) ≤ d * x0 - d ^ 2 / 2 := by
            rcases eq_or_lt_of_le (hD0_d.trans hd_D1) with heq | hlt
            · have hdd0 : d = D0 := by linarith only [hD0_d, hd_D1, heq]
              rw [hdd0]; exact min_le_left _ _
            · have hpos : 0 < D1 - D0 := sub_pos.mpr hlt
              have h1 : 0 ≤ D1 - d := sub_nonneg.mpr hd_D1
              have h2 : 0 ≤ d - D0 := sub_nonneg.mpr hD0_d
              have hid : (D1 - D0) * (d * x0 - d ^ 2 / 2) -
                      ((D1 - d) * (D0 * x0 - D0 ^ 2 / 2) + (d - D0) * (D1 * x0 - D1 ^ 2 / 2)) =
                      (D1 - D0) * (d - D0) * (D1 - d) / 2 := by ring
              have hnn : 0 ≤ (D1 - D0) * (d - D0) * (D1 - d) / 2 :=
                  div_nonneg (mul_nonneg (mul_nonneg hpos.le h2) h1) (by norm_num)
              have hm1 := min_le_left (D0 * x0 - D0 ^ 2 / 2) (D1 * x0 - D1 ^ 2 / 2)
              have hm2 := min_le_right (D0 * x0 - D0 ^ 2 / 2) (D1 * x0 - D1 ^ 2 / 2)
              nlinarith only [hid, hnn, hpos, h1, h2, hm1, hm2]
        have hmono : d * x0 - d ^ 2 / 2 ≤ d * x - d ^ 2 / 2 := by
            have := mul_le_mul_of_nonneg_left hx.1 hd_nn; linarith only [this]
        have hcomb : min (D0 * x0 - D0 ^ 2 / 2) (D1 * x0 - D1 ^ 2 / 2) ≤ d * x - d ^ 2 / 2 :=
            hmin_le.trans hmono
        rcases le_total (D0 * x0 - D0 ^ 2 / 2) (D1 * x0 - D1 ^ 2 / 2) with h | h
        · rw [min_eq_left h] at hcomb
          have hl : val (e_dn : ℤ) ≤ val (nexpDiffDn d0x0 h0 : ℤ) :=
              val_le (Int.ofNat_le.mpr (min_le_left _ _))
          have hd0e := nexpDiffDn_le d0x0 h0; rw [hd0x0, hh0] at hd0e
          exact hl.trans (hd0e.trans (exp_le_exp.mpr hcomb))
        · rw [min_eq_right h] at hcomb
          have hr : val (e_dn : ℤ) ≤ val (nexpDiffDn d1x0 h1 : ℤ) :=
              val_le (Int.ofNat_le.mpr (min_le_right _ _))
          have hd1e := nexpDiffDn_le d1x0 h1; rw [hd1x0, hh1] at hd1e
          exact hr.trans (hd1e.trans (exp_le_exp.mpr hcomb))
    have he_up : ∀ x ∈ Icc x0 x1, tilt (-d) (-x) ≤ val (e_up : ℤ) := fun x hx => by
        rw [tilt_neg_neg_eq]
        have hds_opt : d * x - d ^ 2 / 2 ≤ val (ds : ℤ) * x1 - val (ds : ℤ) ^ 2 / 2 := by
            have h1 : d * x - d ^ 2 / 2 ≤ d * x1 - d ^ 2 / 2 := by
                have := mul_le_mul_of_nonneg_left hx.2 hd_nn; linarith only [this]
            rw [hds_val]
            have h2 : d * x1 - d ^ 2 / 2 ≤ min D1 (max D0 x1) * x1 - min D1 (max D0 x1) ^ 2 / 2 := by
                rcases le_total x1 D0 with hxd0 | hxd0
                · rw [max_eq_left hxd0, min_eq_right (hD0_d.trans hd_D1)]
                  nlinarith only [hD0_d, hxd0]
                · rw [max_eq_right hxd0]
                  rcases le_total D1 x1 with hd1x | hd1x
                  · rw [min_eq_left hd1x]; nlinarith only [hd_D1, hd1x]
                  · rw [min_eq_right hd1x]; nlinarith only [sq_nonneg (d - x1)]
            linarith only [h1, h2]
        have hmul_up : val (ds : ℤ) * x1 ≤ val (nmulUp ds x1f : ℤ) := by
            rw [← hx1f]; exact le_nmulUp ds x1f
        have hsq_dn : val ((Nat.div (nmulDn ds ds) 2 : ℕ) : ℤ) ≤ val (ds : ℤ) ^ 2 / 2 := by
            have h1 := val_natDiv_le (nmulDn ds ds) 2 (by norm_num)
            rw [Nat.cast_ofNat] at h1
            have h2 : val (nmulDn ds ds : ℤ) ≤ val (ds : ℤ) ^ 2 := by rw [sq]; exact nmulDn_le ds ds
            linarith only [h1, h2]
        have hbd : val (nmulUp ds x1f : ℤ) - val ((Nat.div (nmulDn ds ds) 2 : ℕ) : ℤ) ≤ 25 := by
            have hds_le : val (ds : ℤ) ≤ 3 / 2 := by
                rw [hds_val]; exact (min_le_left _ _).trans hD1_le
            have hnm_le : val (nmulUp ds x1f : ℤ) ≤ val (ds : ℤ) * x1 + 1 := by
                have h := val_nmulUp_le_add_one ds x1f; rw [hx1f] at h; exact h
            have hx1_nn : 0 ≤ x1 := hx0_nn.trans hab
            have hprod_le : val (ds : ℤ) * x1 ≤ 3 / 2 * 5 :=
                mul_le_mul hds_le hx1_le5 hx1_nn (by norm_num)
            have hdn_nn := val_nat_nonneg (Nat.div (nmulDn ds ds) 2)
            linarith only [hnm_le, hprod_le, hdn_nn]
        refine (exp_le_exp.mpr ?_).trans (le_nexpDiffUp _ _ hbd)
        linarith only [hds_opt, hmul_up, hsq_dn]
    have hL2 : ∀ x ∈ Icc x0 x1, dualL d b (-x) ^ 2 ≤ val (L2_up : ℤ) := fun x hx =>
        dualL_neg_sq_le hd1 hd2 hd_nn hb_nn hx0_nn hx hd0x0 hd1x1 hbf (he_dn x hx) (he_up x hx)
    have hcont : Continuous (fun x => exp (-(x ^ 2 / 2)) * dualRatio d a b (-x)) := by
        unfold dualRatio dualL dualA tilt
        exact Continuous.mul (by fun_prop) (Continuous.div (by fun_prop) (by fun_prop) fun x => (hposA (-x)).ne')
    have hprod_bound : ∀ x ∈ Icc x0 x1, val (prod : ℤ) ≤ (a - b * (-x + d)) * tilt (-d) (-x) := fun x hx =>
        neg_prod_le hd2 hb_nn hx.1 haf hbf hd1f hx0f habd_nat (he_dn x hx)
    exact negCellBody_spec hab hx1f hprod_bound hL2 (massUp_ge hm) hcont hok

/-! ### Section 4: Analytic tail bounds (`z > 5` and `z < -5`) and full `DualTest` theorem -/

private theorem integral_Ioi_mul_phi_at (R : ℝ) (hR : 0 ≤ R) :
        ∫ x in Ioi R, x * phi x = phi R := by
    have h := integral_Ioi_of_hasDerivAt_of_nonneg' (g := fun x => -phi x)
        (g' := fun x => x * phi x) (a := R) (l := 0)
        (fun x _ => by simpa using (hasDerivAt_phi x).neg)
        (fun x hx => mul_nonneg (hR.trans (le_of_lt hx)) (phi_pos x).le)
        (by simpa using tendsto_phi.neg)
    rw [h]; ring

private theorem integrableOn_Ioi_mul_phi_at (R : ℝ) (hR : 0 ≤ R) :
        IntegrableOn (fun x => x * phi x) (Ioi R) :=
    integrableOn_Ioi_deriv_of_nonneg' (g := fun x => -phi x)
        (g' := fun x => x * phi x) (a := R) (l := 0)
        (fun x _ => by simpa using (hasDerivAt_phi x).neg)
        (fun x hx => mul_nonneg (hR.trans (le_of_lt hx)) (phi_pos x).le)
        (by simpa using tendsto_phi.neg)

private theorem Q_le_phi_div {t : ℝ} (ht : 0 < t) : Q t ≤ phi t / t := by
    have h := Q_le_ratio (N := [1]) (D := [0, 1]) (t := t) (c := 1) ht
        (fun x hx => by simp only [pe]; linarith)
        (fun x hx => by simp only [pe]; constructor <;> linarith)
        (fun x => by simp only [pe, pd, padd]; ring)
        (by norm_num)
    simpa only [pe, mul_zero, add_zero, mul_one, zero_add] using h

private theorem x_mul_exp_neg_antitone {d : ℝ} (hd : 3 / 8 ≤ d) {x : ℝ} (hx : 5 ≤ x) :
        x * exp (-(d * x)) ≤ 5 * exp (-(d * 5)) := by
    have h := le_of_deriv_Icc hx
        (f := fun t => -(t * exp (-(d * t))))
        (f' := fun t => (d * t - 1) * exp (-(d * t)))
        (fun t _ _ => by
            have h1 := ((hasDerivAt_id t).const_mul d).neg.exp
            have h2 := ((hasDerivAt_id t).mul h1).neg
            exact h2.congr_deriv (by simp only [Pi.neg_apply, id_eq]; ring))
        (fun t ht _ => mul_nonneg (by nlinarith) (exp_pos _).le)
    linarith

private theorem tilt_mul_phi_neg (d x : ℝ) : tilt (-d) (-x) * phi (-x) = phi (x - d) := by
    rw [tilt_neg_neg_eq, phi_exp (-x), phi_exp (x - d)]
    have : exp (d * x - d ^ 2 / 2) * (phi 0 * exp (-((-x) ^ 2 / 2))) =
            phi 0 * (exp (d * x - d ^ 2 / 2) * exp (-((-x) ^ 2 / 2))) := by ring
    rw [this, ← exp_add]; congr 2; ring

private theorem lintegral_noise_eq_volume {f : ℝ → ℝ} (hf_meas : Measurable f) :
        (∫⁻ z, ENNReal.ofReal (f z) ∂noise) = ∫⁻ z, ENNReal.ofReal (phi z * f z) := by
    have hnoise : noise = volume.withDensity (gaussianPDF 0 1) := by
        unfold noise; exact gaussianReal_of_var_ne_zero 0 one_ne_zero
    rw [hnoise]
    change (∫⁻ z, (ENNReal.ofReal ∘ f) z ∂volume.withDensity (gaussianPDF 0 1)) = _
    rw [lintegral_withDensity_eq_lintegral_mul volume (measurable_gaussianPDF 0 1)
        (ENNReal.measurable_ofReal.comp hf_meas)]
    refine lintegral_congr fun z => ?_
    have hpdf : gaussianPDF 0 1 z = ENNReal.ofReal (phi z) := rfl
    rw [Pi.mul_apply, hpdf, Function.comp_apply, ← ENNReal.ofReal_mul (phi_pos z).le]

private theorem nat_lt_of_val_lt {m n : ℕ} (h : val (m : ℤ) < val (n : ℤ)) : m < n := by
    have h1 : (0 : ℝ) < val ((n : ℤ) - (m : ℤ)) := by rw [val_sub]; linarith only [h]
    have h2 : (0 : ℤ) < (n : ℤ) - (m : ℤ) := pos_of_val h1
    omega

private theorem right_tail_bound {d1f bf : ℕ} {D1 d a b : ℝ}
        (hd2 : d ≤ D1) (hd_ge : (3 / 8 : ℝ) ≤ d) (hb_nn : 0 ≤ b) (hb_lt1 : b < 1)
        (habd_pos : b * D1 < a) (hd1f : val (d1f : ℤ) = D1) (hbf : val (bf : ℤ) = b)
        (hcont : Continuous (fun z => phi z * dualRatio d a b z))
        (hratio_nn : ∀ z : ℝ, 0 ≤ dualRatio d a b z) :
        IntegrableOn (fun z => phi z * dualRatio d a b z) (Ioi (5 : ℝ)) ∧
        ∫ z in Ioi (5 : ℝ), phi z * dualRatio d a b z ≤
            val (nmulUp (ndivUp (nmulUp (Nat.add d1f (cdiv N1 5)) (Nat.add d1f (cdiv N1 5)))
                (Nat.sub N1 bf)) (nmulUp PU0 (nexpNegUp (Nat.shiftLeft 25 39))) : ℤ) := by
    have hd_pos : 0 < d := by linarith only [hd_ge]
    have hD1_nn : 0 ≤ D1 := by linarith only [hd_pos, hd2]
    have hrtail_pt : ∀ z ∈ Ioi (5 : ℝ),
            phi z * dualRatio d a b z ≤
                ((D1 + 1 / 5) ^ 2 / (1 - b)) * (z * phi z) := fun z hz => by
        have hz5 : 5 < z := mem_Ioi.mp hz
        have hE_lt : tilt (-d) z ≤ 1 := by
            rw [tilt_neg_eq, exp_le_one_iff]
            have h1 : 0 < d * z := mul_pos hd_pos (by linarith only [hz5])
            linarith only [h1, sq_nonneg d]
        have hE_pos : 0 < tilt (-d) z := by rw [tilt_neg_eq]; exact exp_pos _
        have hA : (1 - b) * z ≤ dualA d a b z := by
            unfold dualA
            have heq : z + (a - b * (z + d)) * tilt (-d) z =
                    z * (1 - b * tilt (-d) z) + (a - b * d) * tilt (-d) z := by ring
            rw [heq]
            have h1 : 1 - b ≤ 1 - b * tilt (-d) z := by nlinarith only [hb_nn, hE_lt]
            have h2 : 0 ≤ (a - b * d) * tilt (-d) z :=
                mul_nonneg (by nlinarith only [habd_pos, hb_nn, hd2]) hE_pos.le
            nlinarith only [h1, h2, hz5]
        have hL_nn : 0 ≤ dualL d b z := by
            unfold dualL; nlinarith only [hb_lt1, hb_nn, hE_lt, hE_pos, hd_ge, hz5]
        have hL_le : dualL d b z ≤ (D1 + 1 / 5) * z := by
            unfold dualL
            have h1 : 0 ≤ b * tilt (-d) z := mul_nonneg hb_nn hE_pos.le
            nlinarith only [h1, hd2, hz5]
        have hL2 : dualL d b z ^ 2 ≤ (D1 + 1 / 5) ^ 2 * z ^ 2 := by
            rw [← mul_pow]; exact pow_le_pow_left₀ hL_nn hL_le 2
        have hrat : dualRatio d a b z ≤ ((D1 + 1 / 5) ^ 2 / (1 - b)) * z := by
            unfold dualRatio
            have h1 : dualL d b z ^ 2 / dualA d a b z ≤ ((D1 + 1 / 5) ^ 2 * z ^ 2) / ((1 - b) * z) :=
                div_le_div₀ (mul_nonneg (sq_nonneg _) (sq_nonneg _)) hL2
                    (mul_pos (by linarith only [hb_lt1]) (by linarith only [hz5])) hA
            refine h1.trans_eq ?_
            have hz0 : z ≠ 0 := by linarith only [hz5]
            field_simp
        have hmul := mul_le_mul_of_nonneg_left hrat (phi_pos z).le
        linarith only [hmul]
    have hrtail_int : IntegrableOn (fun z => phi z * dualRatio d a b z) (Ioi (5 : ℝ)) := by
        refine ((integrableOn_Ioi_mul_phi_at 5 (by norm_num)).const_mul
            ((D1 + 1 / 5) ^ 2 / (1 - b))).mono' hcont.aestronglyMeasurable ?_
        filter_upwards [ae_restrict_mem measurableSet_Ioi] with z hz
        rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (phi_pos z).le (hratio_nn z))]
        exact hrtail_pt z hz
    refine ⟨hrtail_int, ?_⟩
    have h1 : ∫ z in Ioi (5 : ℝ), phi z * dualRatio d a b z ≤
            ((D1 + 1 / 5) ^ 2 / (1 - b)) * phi 5 := by
        calc ∫ z in Ioi (5 : ℝ), phi z * dualRatio d a b z
                ≤ ∫ z in Ioi (5 : ℝ), ((D1 + 1 / 5) ^ 2 / (1 - b)) * (z * phi z) :=
                    setIntegral_mono_on hrtail_int
                        ((integrableOn_Ioi_mul_phi_at 5 (by norm_num)).const_mul _)
                        measurableSet_Ioi hrtail_pt
            _ = ((D1 + 1 / 5) ^ 2 / (1 - b)) * phi 5 := by
                    rw [integral_const_mul, integral_Ioi_mul_phi_at 5 (by norm_num)]
    have hd1p : D1 + 1 / 5 ≤ val (Nat.add d1f (cdiv N1 5) : ℤ) := by
        rw [val_natAdd, hd1f]
        have h5 := le_val_cdiv N1 5 (by norm_num); rw [val_N1, Nat.cast_ofNat] at h5
        linarith only [h5]
    have hd1p2 : (D1 + 1 / 5) ^ 2 ≤ val (nmulUp (Nat.add d1f (cdiv N1 5)) (Nat.add d1f (cdiv N1 5)) : ℤ) := by
        rw [sq]
        exact (mul_le_mul hd1p hd1p (by linarith only [hD1_nn]) (val_nat_nonneg _)).trans (le_nmulUp _ _)
    have hbf_lt : bf < N1 := nat_lt_of_val_lt (by rw [hbf, val_N1]; exact hb_lt1)
    have h1mb : val (Nat.sub N1 bf : ℤ) = 1 - b := by
        rw [val_natSub hbf_lt.le, val_N1, hbf]
    have hq1 : (D1 + 1 / 5) ^ 2 / (1 - b) ≤
            val (ndivUp (nmulUp (Nat.add d1f (cdiv N1 5)) (Nat.add d1f (cdiv N1 5))) (Nat.sub N1 bf) : ℤ) := by
        rw [← h1mb]
        exact (div_le_div_of_nonneg_right hd1p2 (by rw [h1mb]; linarith only [hb_lt1])).trans
            (le_ndivUp _ (Nat.sub_pos_of_lt hbf_lt))
    have hphi5 : phi 5 ≤ val (nmulUp PU0 (nexpNegUp (Nat.shiftLeft 25 39)) : ℤ) := by
        rw [phi_exp 5]
        have h25 : val ((Nat.shiftLeft 25 39 : ℕ) : ℤ) = 5 ^ 2 / 2 := by
            rw [val_shiftLeft]; norm_num
        have he := le_nexpNegUp (Nat.shiftLeft 25 39); rw [h25] at he
        exact (mul_le_mul le_PU0 he (exp_pos _).le (val_nat_nonneg _)).trans (le_nmulUp _ _)
    exact h1.trans ((mul_le_mul hq1 hphi5 (phi_pos 5).le (val_nat_nonneg _)).trans (le_nmulUp _ _))

private theorem left_tail_scalars {d1f bf abd Emin : ℕ} {D0 D1 a b : ℝ}
        (hEmin_pos : 0 < Emin)
        (hratio_lt : ndivUp (Nat.mul 5 N1) Emin < Nat.add abd (Nat.mul 5 bf))
        (hEmin_le : val (Emin : ℤ) ≤ exp (5 * D0 - D1 ^ 2 / 2))
        (habd_le : val (abd : ℤ) ≤ a - b * D1)
        (hd1f : val (d1f : ℤ) = D1) (hbf : val (bf : ℤ) = b) :
        let ratio_up := ndivUp (Nat.mul 5 N1) Emin
        let Amin := Nat.sub (Nat.add abd (Nat.mul 5 bf)) ratio_up
        let Lmax_t := Nat.add (nmulUp d1f ratio_up) bf
        0 < Amin ∧
        val (Amin : ℤ) ≤ (a - b * D1) + 5 * b - 5 / exp (5 * D0 - D1 ^ 2 / 2) ∧
        D1 * (5 / exp (5 * D0 - D1 ^ 2 / 2)) + b ≤ val (Lmax_t : ℤ) := by
    dsimp only
    have hratio_ge : 5 / exp (5 * D0 - D1 ^ 2 / 2) ≤ val (ndivUp (Nat.mul 5 N1) Emin : ℤ) := by
        have h5N : val (Nat.mul 5 N1 : ℤ) = 5 := by rw [val_natMul, val_N1]; norm_num
        have h1 : 5 / exp (5 * D0 - D1 ^ 2 / 2) ≤ val (Nat.mul 5 N1 : ℤ) / val (Emin : ℤ) := by
            rw [h5N]
            exact div_le_div_of_nonneg_left (by norm_num) (val_pos (Int.natCast_pos.mpr hEmin_pos)) hEmin_le
        exact h1.trans (le_ndivUp _ hEmin_pos)
    refine ⟨Nat.sub_pos_of_lt hratio_lt, ?_, ?_⟩
    · rw [val_natSub hratio_lt.le, val_natAdd, val_natMul, hbf]
      have h5 : ((5 : ℕ) : ℝ) = 5 := by norm_num
      rw [h5]; linarith only [habd_le, hratio_ge]
    · rw [val_natAdd, hbf]
      have h1 := (mul_le_mul_of_nonneg_left hratio_ge (val_nat_nonneg d1f)).trans
          (le_nmulUp d1f (ndivUp (Nat.mul 5 N1) Emin))
      rw [hd1f] at h1
      linarith only [h1]

private theorem left_tail_bound {d1f Amin Lmax_t : ℕ} {D0 D1 d a b : ℝ}
        (hd_ge : (3 / 8 : ℝ) ≤ d) (hd1 : D0 ≤ d) (hd2 : d ≤ D1) (hD1_le : D1 ≤ 3 / 2)
        (hb_nn : 0 ≤ b) (hd1f : val (d1f : ℤ) = D1)
        (hAmin_pos : 0 < Amin)
        (hAmin_le : val (Amin : ℤ) ≤ (a - b * D1) + 5 * b - 5 / exp (5 * D0 - D1 ^ 2 / 2))
        (hLmax_ge : D1 * (5 / exp (5 * D0 - D1 ^ 2 / 2)) + b ≤ val (Lmax_t : ℤ))
        (hcont : Continuous (fun z => phi z * dualRatio d a b z))
        (hratio_nn : ∀ z : ℝ, 0 ≤ dualRatio d a b z) :
        IntegrableOn (fun z => phi z * dualRatio d a b z) (Iio (-5 : ℝ)) ∧
        ∫ z in Iio (-5 : ℝ), phi z * dualRatio d a b z ≤
            val (nmulUp (ndivUp (nmulUp Lmax_t Lmax_t) Amin)
                (ndivUp (nmulUp PU0 (nexpNegUp (Nat.div (nmulDn (Nat.sub (Nat.mul 5 N1) d1f)
                    (Nat.sub (Nat.mul 5 N1) d1f)) 2))) (Nat.sub (Nat.mul 5 N1) d1f)) : ℤ) := by
    have hd_pos : 0 < d := by linarith only [hd_ge]
    have hD1_nn : 0 ≤ D1 := by linarith only [hd_pos, hd2]
    have hltail_pt : ∀ x ∈ Ioi (5 : ℝ),
            phi (-x) * dualRatio d a b (-x) ≤
                (val (Lmax_t : ℤ) ^ 2 / val (Amin : ℤ)) * phi (x - d) := fun x hx => by
        have hx5 : 5 < x := mem_Ioi.mp hx
        have hE_pos : 0 < tilt (-d) (-x) := by rw [tilt_neg_neg_eq]; exact exp_pos _
        have hxE : x / tilt (-d) (-x) ≤ 5 / exp (5 * D0 - D1 ^ 2 / 2) := by
            rw [tilt_neg_neg_eq]
            have h1 : x / exp (d * x - d ^ 2 / 2) = exp (d ^ 2 / 2) * (x * exp (-(d * x))) := by
                rw [div_eq_mul_inv, ← exp_neg, show -(d * x - d ^ 2 / 2) = d ^ 2 / 2 + -(d * x) by ring, exp_add]; ring
            have h2 := x_mul_exp_neg_antitone hd_ge hx5.le
            have h3 : exp (d ^ 2 / 2) * (5 * exp (-(d * 5))) = 5 / exp (5 * d - d ^ 2 / 2) := by
                rw [eq_div_iff (exp_pos _).ne',
                    show exp (d ^ 2 / 2) * (5 * exp (-(d * 5))) * exp (5 * d - d ^ 2 / 2) =
                        5 * (exp (d ^ 2 / 2) * exp (-(d * 5)) * exp (5 * d - d ^ 2 / 2)) by ring,
                    ← exp_add, ← exp_add,
                    show d ^ 2 / 2 + -(d * 5) + (5 * d - d ^ 2 / 2) = 0 by ring, exp_zero, mul_one]
            have h4 : 5 * D0 - D1 ^ 2 / 2 ≤ 5 * d - d ^ 2 / 2 := by
                have hsq : d ^ 2 ≤ D1 ^ 2 := by rw [sq, sq]; exact mul_le_mul hd2 hd2 hd_pos.le hD1_nn
                linarith only [hd1, hsq]
            rw [h1]
            exact (mul_le_mul_of_nonneg_left h2 (exp_pos _).le).trans
                (h3.le.trans (div_le_div_of_nonneg_left (by norm_num) (exp_pos _) (exp_le_exp.mpr h4)))
        have hA : val (Amin : ℤ) * tilt (-d) (-x) ≤ dualA d a b (-x) := by
            unfold dualA
            have heq : -x + (a - b * (-x + d)) * tilt (-d) (-x) =
                    ((a - b * d) + b * x - x / tilt (-d) (-x)) * tilt (-d) (-x) := by
                field_simp [hE_pos.ne']; ring
            rw [heq]
            refine mul_le_mul_of_nonneg_right ?_ hE_pos.le
            have hbd_le : b * d ≤ b * D1 := mul_le_mul_of_nonneg_left hd2 hb_nn
            have hbx : b * 5 ≤ b * x := mul_le_mul_of_nonneg_left hx5.le hb_nn
            linarith only [hAmin_le, hxE, hbd_le, hbx]
        have hL_neg : dualL d b (-x) ≤ 0 := by
            unfold dualL
            have h1 : 0 ≤ b * tilt (-d) (-x) := mul_nonneg hb_nn hE_pos.le
            nlinarith only [hd_ge, hx5, h1]
        have hL_abs : -dualL d b (-x) ≤ val (Lmax_t : ℤ) * tilt (-d) (-x) := by
            unfold dualL
            have h1 : d * x + b * tilt (-d) (-x) = (d * (x / tilt (-d) (-x)) + b) * tilt (-d) (-x) := by
                field_simp [hE_pos.ne']
            have h2 : d * (x / tilt (-d) (-x)) ≤ D1 * (5 / exp (5 * D0 - D1 ^ 2 / 2)) :=
                mul_le_mul hd2 hxE (div_nonneg (by linarith only [hx5]) hE_pos.le) hD1_nn
            have h3 : (d * (x / tilt (-d) (-x)) + b) * tilt (-d) (-x) ≤ val (Lmax_t : ℤ) * tilt (-d) (-x) :=
                mul_le_mul_of_nonneg_right (by linarith only [h2, hLmax_ge]) hE_pos.le
            linarith only [h1, h3]
        have hL2 : dualL d b (-x) ^ 2 ≤ val (Lmax_t : ℤ) ^ 2 * tilt (-d) (-x) ^ 2 := by
            rw [← neg_sq (dualL d b (-x)), ← mul_pow]
            exact pow_le_pow_left₀ (by linarith only [hL_neg]) hL_abs 2
        have hrat : dualRatio d a b (-x) ≤ (val (Lmax_t : ℤ) ^ 2 / val (Amin : ℤ)) * tilt (-d) (-x) := by
            unfold dualRatio
            have h1 := div_le_div₀ (mul_nonneg (sq_nonneg _) (sq_nonneg _)) hL2
                (mul_pos (val_pos (Int.natCast_pos.mpr hAmin_pos)) hE_pos) hA
            refine h1.trans_eq ?_
            field_simp [hE_pos.ne']
        have hmul := mul_le_mul_of_nonneg_left hrat (phi_pos (-x)).le
        rw [← tilt_mul_phi_neg d x]
        linarith only [hmul]
    have hphi_shift_int : IntegrableOn (fun x => phi (x - d)) (Ioi (5 : ℝ)) :=
        (phi_integrable.comp_sub_right d).integrableOn
    have hltail_int_pos : IntegrableOn (fun x => phi (-x) * dualRatio d a b (-x)) (Ioi (5 : ℝ)) := by
        refine (hphi_shift_int.const_mul (val (Lmax_t : ℤ) ^ 2 / val (Amin : ℤ))).mono'
            (hcont.comp continuous_neg).aestronglyMeasurable ?_
        filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
        rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (phi_pos (-x)).le (hratio_nn (-x)))]
        exact hltail_pt x hx
    have hltail_int : IntegrableOn (fun z => phi z * dualRatio d a b z) (Iio (-5 : ℝ)) := by
        have h := (Measure.measurePreserving_neg volume).integrableOn_comp_preimage
            (f := fun z => phi z * dualRatio d a b z) (s := Iio (-5 : ℝ))
            (Homeomorph.neg ℝ).measurableEmbedding
        have hpre : Neg.neg ⁻¹' Iio (-5 : ℝ) = Ioi (5 : ℝ) := by
            ext x; simp only [mem_preimage, mem_Iio, mem_Ioi]; constructor <;> intro hx <;> linarith only [hx]
        rw [hpre] at h
        exact h.mp hltail_int_pos
    refine ⟨hltail_int, ?_⟩
    have hchg : ∫ z in Iio (-5 : ℝ), phi z * dualRatio d a b z =
            ∫ x in Ioi (5 : ℝ), phi (-x) * dualRatio d a b (-x) := by
        have h := (Measure.measurePreserving_neg volume).setIntegral_preimage_emb
            (Homeomorph.neg ℝ).measurableEmbedding (fun z => phi z * dualRatio d a b z) (Iio (-5 : ℝ))
        have hpre : Neg.neg ⁻¹' Iio (-5 : ℝ) = Ioi (5 : ℝ) := by
            ext x; simp only [mem_preimage, mem_Iio, mem_Ioi]; constructor <;> intro hx <;> linarith only [hx]
        rw [hpre] at h; exact h.symm
    rw [hchg]
    have h1 : ∫ x in Ioi (5 : ℝ), phi (-x) * dualRatio d a b (-x) ≤
            (val (Lmax_t : ℤ) ^ 2 / val (Amin : ℤ)) * Q (5 - D1) := by
        have hshift : ∫ x in Ioi (5 : ℝ), phi (x - d) = Q (5 - d) := by
            unfold Q
            rw [← MeasureTheory.integral_indicator measurableSet_Ioi,
                ← MeasureTheory.integral_indicator measurableSet_Ioi]
            have heq : (Ioi (5 : ℝ)).indicator (fun x => phi (x - d)) =
                    fun x => (Ioi (5 - d)).indicator phi (x - d) := by
                ext x; by_cases hx : x ∈ Ioi (5 : ℝ)
                · rw [Set.indicator_of_mem hx, Set.indicator_of_mem (mem_Ioi.mpr (by linarith only [mem_Ioi.mp hx]))]
                · rw [Set.indicator_of_notMem hx, Set.indicator_of_notMem (fun h => hx (mem_Ioi.mpr (by linarith only [mem_Ioi.mp h])))]
            rw [heq]
            exact MeasureTheory.integral_sub_right_eq_self (fun u => (Ioi (5 - d)).indicator phi u) d
        have hQmono : Q (5 - d) ≤ Q (5 - D1) := by
            unfold Q
            exact setIntegral_mono_set phi_integrable.integrableOn
                (Eventually.of_forall fun u => (phi_pos u).le)
                (Eventually.of_forall fun u hu => by
                    have := mem_Ioi.mp hu; exact mem_Ioi.mpr (by linarith only [this, hd2]))
        calc ∫ x in Ioi (5 : ℝ), phi (-x) * dualRatio d a b (-x)
                ≤ ∫ x in Ioi (5 : ℝ), (val (Lmax_t : ℤ) ^ 2 / val (Amin : ℤ)) * phi (x - d) :=
                    setIntegral_mono_on hltail_int_pos (hphi_shift_int.const_mul _)
                        measurableSet_Ioi hltail_pt
            _ = (val (Lmax_t : ℤ) ^ 2 / val (Amin : ℤ)) * Q (5 - d) := by
                    rw [integral_const_mul, hshift]
            _ ≤ (val (Lmax_t : ℤ) ^ 2 / val (Amin : ℤ)) * Q (5 - D1) :=
                    mul_le_mul_of_nonneg_left hQmono (div_nonneg (sq_nonneg _) (val_nat_nonneg _))
    have h5mD1 : 0 < 5 - D1 := by linarith only [hD1_le]
    have hQub : Q (5 - D1) ≤ phi (5 - D1) / (5 - D1) := Q_le_phi_div h5mD1
    have hd1f_lt5 : d1f < Nat.mul 5 N1 := by
        have h5N : val (Nat.mul 5 N1 : ℤ) = 5 := by rw [val_natMul, val_N1]; norm_num
        exact nat_lt_of_val_lt (by rw [hd1f, h5N]; linarith only [hD1_le])
    let r_m_d1 := Nat.sub (Nat.mul 5 N1) d1f
    have hrmd1_pos : 0 < r_m_d1 := Nat.sub_pos_of_lt hd1f_lt5
    have hrmd1_val : val (r_m_d1 : ℤ) = 5 - D1 := by
        rw [show r_m_d1 = Nat.sub (Nat.mul 5 N1) d1f from rfl,
            val_natSub hd1f_lt5.le, val_natMul, val_N1, hd1f]; norm_num
    have hphi_lt : phi (5 - D1) ≤ val (nmulUp PU0 (nexpNegUp (Nat.div (nmulDn r_m_d1 r_m_d1) 2)) : ℤ) := by
        rw [phi_exp (5 - D1)]
        have hsq_dn : val ((Nat.div (nmulDn r_m_d1 r_m_d1) 2 : ℕ) : ℤ) ≤ (5 - D1) ^ 2 / 2 := by
            have hdiv := val_natDiv_le (nmulDn r_m_d1 r_m_d1) 2 (by norm_num)
            rw [Nat.cast_ofNat] at hdiv
            have hsq : val (nmulDn r_m_d1 r_m_d1 : ℤ) ≤ (5 - D1) ^ 2 := by
                rw [← hrmd1_val, sq]; exact nmulDn_le _ _
            linarith only [hdiv, hsq]
        have he : exp (-((5 - D1) ^ 2 / 2)) ≤ val (nexpNegUp (Nat.div (nmulDn r_m_d1 r_m_d1) 2) : ℤ) :=
            (exp_le_exp.mpr (by linarith only [hsq_dn])).trans
                (le_nexpNegUp (Nat.div (nmulDn r_m_d1 r_m_d1) 2))
        exact (mul_le_mul le_PU0 he (exp_pos _).le (val_nat_nonneg _)).trans (le_nmulUp _ _)
    have hq2 : phi (5 - D1) / (5 - D1) ≤
            val (ndivUp (nmulUp PU0 (nexpNegUp (Nat.div (nmulDn r_m_d1 r_m_d1) 2))) r_m_d1 : ℤ) :=
        (div_le_div_of_nonneg_right hphi_lt h5mD1.le).trans (by
            rw [← hrmd1_val]; exact le_ndivUp _ hrmd1_pos)
    have hq1 : val (Lmax_t : ℤ) ^ 2 / val (Amin : ℤ) ≤ val (ndivUp (nmulUp Lmax_t Lmax_t) Amin : ℤ) := by
        have hsq : val (Lmax_t : ℤ) ^ 2 ≤ val (nmulUp Lmax_t Lmax_t : ℤ) := by
            rw [sq]; exact le_nmulUp _ _
        exact (div_le_div_of_nonneg_right hsq (val_nat_nonneg _)).trans (le_ndivUp _ hAmin_pos)
    exact h1.trans ((mul_le_mul_of_nonneg_left hQub (div_nonneg (sq_nonneg _) (val_nat_nonneg _))).trans
        ((mul_le_mul hq1 hq2 (div_nonneg (phi_pos _).le h5mD1.le) (val_nat_nonneg _)).trans
            (le_nmulUp _ _)))

set_option maxHeartbeats 600000 in
private theorem dualTest_of_box {isFirst : Bool} {d0 d1 a16 b16 m_pow : ℕ} {d : ℝ}
        (hm : m_pow ≤ 18) (hd0_lo : 96 ≤ d0) (hd1_hi : d1 ≤ 384)
        (hd1 : (d0 : ℝ) / 256 ≤ d) (hd2 : d ≤ (d1 : ℝ) / 256)
        (hcert : checkDualBox isFirst d0 d1 a16 b16 m_pow = true) :
        DualTest d (if isFirst then 0.08 * (22 * d / 3) else 0.08 * (37 / 8 - d)) := by
    set D0 : ℝ := (d0 : ℝ) / 256
    set D1 : ℝ := (d1 : ℝ) / 256
    set a : ℝ := (a16 : ℝ) / 16
    set b : ℝ := (b16 : ℝ) / 16
    set d0f := Nat.shiftLeft d0 32
    set d1f := Nat.shiftLeft d1 32
    set af := Nat.shiftLeft a16 36
    set bf := Nat.shiftLeft b16 36
    set bd1 := nmulUp bf d1f
    -- Extract every boolean check from hcert
    unfold checkDualBox at hcert
    change (if !Nat.blt b16 16 then false
        else if !Nat.blt bd1 af then false
        else
            let abd := Nat.sub af bd1
            let E0_dn := nexpNegDn (Nat.shiftLeft (Nat.mul d1 d1) 23)
            if !Nat.ble N1 (nmulDn (Nat.add (nmulDn abd d0f) bf) E0_dn) then false
            else
                let d1_p := Nat.add d1f (cdiv N1 5)
                let rtail := nmulUp (ndivUp (nmulUp d1_p d1_p) (Nat.sub N1 bf))
                    (nmulUp PU0 (nexpNegUp (Nat.shiftLeft 25 39)))
                let Emin := nexpDiffDn (Nat.mul 5 d0f) (Nat.shiftLeft (Nat.mul d1 d1) 23)
                if !Nat.blt 0 Emin then false
                else
                    let ratio_up := ndivUp (Nat.mul 5 N1) Emin
                    let lhs_A := Nat.add abd (Nat.mul 5 bf)
                    if !Nat.blt ratio_up lhs_A then false
                    else
                        let Amin := Nat.sub lhs_A ratio_up
                        let Lmax_t := Nat.add (nmulUp d1f ratio_up) bf
                        let r_m_d1 := Nat.sub (Nat.mul 5 N1) d1f
                        let phi_lt := nmulUp PU0 (nexpNegUp (Nat.div (nmulDn r_m_d1 r_m_d1) 2))
                        let ltail := nmulUp (ndivUp (nmulUp Lmax_t Lmax_t) Amin) (ndivUp phi_lt r_m_d1)
                        let K := Nat.shiftLeft 5 m_pow
                        let rPos := sumOkAux (posCell d0 d1 a16 b16 m_pow) K true 0
                        let rNeg := sumOkAux (negCell d0 d1 a16 b16 m_pow) K true 0
                        if !(rPos.1 && rNeg.1) then false
                        else
                            let M_up := Nat.add (Nat.add (nmulUp PU0 (Nat.add rPos.2 rNeg.2)) rtail) ltail
                            let a_cost := cdiv (Nat.mul af 145) 1000
                            if isFirst then
                                Nat.blt (Nat.add a_cost M_up) (Nat.div (Nat.mul 106 d0f) 75)
                            else
                                Nat.blt (Nat.add (Nat.add (cdiv (Nat.mul 37 N1) 100) a_cost) M_up)
                                    (Nat.div (Nat.mul 208 d0f) 100)) = true at hcert
    have hb16_lt : b16 < 16 := by
        by_contra h
        have hbf' : Nat.blt b16 16 = false := Bool.eq_false_iff.mpr fun hc => h (Nat.blt_eq.mp hc)
        simp [hbf'] at hcert
    rw [if_neg (by simp [Nat.blt_eq.mpr hb16_lt])] at hcert
    have hbd1_lt : bd1 < af := by
        by_contra h
        have hf : Nat.blt bd1 af = false := Bool.eq_false_iff.mpr fun hc => h (Nat.blt_eq.mp hc)
        simp [hf] at hcert
    rw [if_neg (by simp [Nat.blt_eq.mpr hbd1_lt])] at hcert
    dsimp only at hcert
    set abd := Nat.sub af bd1
    set E0_dn := nexpNegDn (Nat.shiftLeft (Nat.mul d1 d1) 23)
    have hc1_nat : N1 ≤ nmulDn (Nat.add (nmulDn abd d0f) bf) E0_dn := by
        by_contra h
        have hf : Nat.ble N1 (nmulDn (Nat.add (nmulDn abd d0f) bf) E0_dn) = false :=
            Bool.eq_false_iff.mpr fun hc => h (Nat.ble_eq.mp hc)
        rw [hf] at hcert; simp at hcert
    rw [if_neg (by rw [Nat.ble_eq.mpr hc1_nat]; decide)] at hcert
    set d1_p := Nat.add d1f (cdiv N1 5)
    set rtail := nmulUp (ndivUp (nmulUp d1_p d1_p) (Nat.sub N1 bf))
        (nmulUp PU0 (nexpNegUp (Nat.shiftLeft 25 39)))
    set Emin := nexpDiffDn (Nat.mul 5 d0f) (Nat.shiftLeft (Nat.mul d1 d1) 23)
    have hEmin_pos : 0 < Emin := by
        by_contra h
        have hf : Nat.blt 0 Emin = false := Bool.eq_false_iff.mpr fun hc => h (Nat.blt_eq.mp hc)
        simp [hf] at hcert
    rw [if_neg (by simp [Nat.blt_eq.mpr hEmin_pos])] at hcert
    set ratio_up := ndivUp (Nat.mul 5 N1) Emin
    set lhs_A := Nat.add abd (Nat.mul 5 bf)
    have hratio_lt : ratio_up < lhs_A := by
        by_contra h
        have hf : Nat.blt ratio_up lhs_A = false := Bool.eq_false_iff.mpr fun hc => h (Nat.blt_eq.mp hc)
        simp [hf] at hcert
    rw [if_neg (by simp [Nat.blt_eq.mpr hratio_lt])] at hcert
    set Amin := Nat.sub lhs_A ratio_up
    set Lmax_t := Nat.add (nmulUp d1f ratio_up) bf
    set r_m_d1 := Nat.sub (Nat.mul 5 N1) d1f
    set phi_lt := nmulUp PU0 (nexpNegUp (Nat.div (nmulDn r_m_d1 r_m_d1) 2))
    set ltail := nmulUp (ndivUp (nmulUp Lmax_t Lmax_t) Amin) (ndivUp phi_lt r_m_d1)
    set K := Nat.shiftLeft 5 m_pow
    set rPos := sumOkAux (posCell d0 d1 a16 b16 m_pow) K true 0
    set rNeg := sumOkAux (negCell d0 d1 a16 b16 m_pow) K true 0
    have hcells_ok : rPos.1 = true ∧ rNeg.1 = true := by
        by_contra h
        have hf : (rPos.1 && rNeg.1) = false :=
            Bool.eq_false_iff.mpr fun hc => h (Bool.and_eq_true _ _ |>.mp hc)
        simp [hf] at hcert
    rw [if_neg (by simp [hcells_ok.1, hcells_ok.2])] at hcert
    set M_up := Nat.add (Nat.add (nmulUp PU0 (Nat.add rPos.2 rNeg.2)) rtail) ltail
    set a_cost := cdiv (Nat.mul af 145) 1000
    -- Basic scalar values
    have hd0f : val (d0f : ℤ) = D0 := by unfold d0f D0; rw [val_shiftLeft]; ring
    have hd1f : val (d1f : ℤ) = D1 := by unfold d1f D1; rw [val_shiftLeft]; ring
    have haf : val (af : ℤ) = a := by unfold af a; rw [val_shiftLeft]; ring
    have hbf : val (bf : ℤ) = b := by unfold bf b; rw [val_shiftLeft]; ring
    have hD0_ge : (3 / 8 : ℝ) ≤ D0 := by
        unfold D0
        have h : (96 : ℝ) ≤ d0 := by exact_mod_cast hd0_lo
        linarith only [h]
    have hD1_le : D1 ≤ 3 / 2 := by
        unfold D1
        have h : (d1 : ℝ) ≤ 384 := by exact_mod_cast hd1_hi
        linarith only [h]
    have hd_ge : (3 / 8 : ℝ) ≤ d := hD0_ge.trans hd1
    have hd_pos : 0 < d := by linarith only [hd_ge]
    have ha_nn : 0 ≤ a := div_nonneg (Nat.cast_nonneg _) (by norm_num)
    have hb_nn : 0 ≤ b := div_nonneg (Nat.cast_nonneg _) (by norm_num)
    have hb_lt1 : b < 1 := by
        unfold b
        have h : (b16 : ℝ) < 16 := by exact_mod_cast hb16_lt
        linarith only [h]
    have hbd1_ge : b * D1 ≤ val (bd1 : ℤ) := by
        rw [← hbf, ← hd1f]; exact le_nmulUp bf d1f
    have habd_pos : b * D1 < a := by
        have hlt : val (bd1 : ℤ) < val (af : ℤ) := val_lt (Int.ofNat_lt.mpr hbd1_lt)
        rw [haf] at hlt; linarith only [hbd1_ge, hlt]
    have habd_le : val (abd : ℤ) ≤ a - b * D1 := by
        change val ((af - bd1 : ℕ) : ℤ) ≤ _
        rw [Nat.cast_sub hbd1_lt.le, val_sub, haf]; linarith only [hbd1_ge]
    have hE0_le : val (E0_dn : ℤ) ≤ exp (-(D1 ^ 2 / 2)) := by
        refine (nexpNegDn_le _).trans_eq ?_
        congr 1; rw [val_shiftLeft]; change -(((d1 * d1 : ℕ) : ℝ) * 2 ^ 23 / 2 ^ 40) = _
        unfold D1; push_cast; ring
    -- Global positivity of dualA
    have hposA : ∀ z : ℝ, 0 < dualA d a b z := by
        refine dualA_pos_of_cond (by linarith only [hD0_ge]) hd1 hd2 hb_nn hb_lt1 habd_pos ?_
        have h1 : (1 : ℝ) ≤ val (nmulDn (Nat.add (nmulDn abd d0f) bf) E0_dn : ℤ) := by
            rw [← val_N1]; exact val_le (Int.ofNat_le.mpr hc1_nat)
        have h2 : val (nmulDn abd d0f : ℤ) ≤ (a - b * D1) * D0 := by
            refine (nmulDn_le abd d0f).trans ?_; rw [hd0f]
            exact mul_le_mul_of_nonneg_right habd_le (by linarith only [hD0_ge])
        have h3 : val (Nat.add (nmulDn abd d0f) bf : ℤ) ≤ (a - b * D1) * D0 + b := by
            change val ((nmulDn abd d0f + bf : ℕ) : ℤ) ≤ _
            rw [Nat.cast_add, val_add, hbf]; linarith only [h2]
        have h4 : val (nmulDn (Nat.add (nmulDn abd d0f) bf) E0_dn : ℤ) ≤
                ((a - b * D1) * D0 + b) * exp (-(D1 ^ 2 / 2)) :=
            (nmulDn_le _ _).trans (mul_le_mul h3 hE0_le (val_nat_nonneg _)
                (add_nonneg (mul_nonneg (by linarith only [habd_pos]) (by linarith only [hD0_ge])) hb_nn))
        linarith only [h1, h4]
    have hratio_nn : ∀ z : ℝ, 0 ≤ dualRatio d a b z := fun z =>
        div_nonneg (sq_nonneg _) (hposA z).le
    have hcont : Continuous (fun z => phi z * dualRatio d a b z) := by
        unfold dualRatio dualL dualA tilt
        have hphi : Continuous phi := by
            have : phi = fun z => phi 0 * exp (-(z ^ 2 / 2)) := funext phi_exp
            rw [this]; fun_prop
        exact hphi.mul (Continuous.div (by fun_prop) (by fun_prop) fun z => (hposA z).ne')
    -- Right tail bound on Ioi 5
    obtain ⟨hrtail_int, hrtail_le⟩ :=
        right_tail_bound hd2 hd_ge hb_nn hb_lt1 habd_pos hd1f hbf hcont hratio_nn
    -- Left tail bound on Iio (-5) via x = -z ∈ Ioi 5
    have hEmin_le : val (Emin : ℤ) ≤ exp (5 * D0 - D1 ^ 2 / 2) := by
        have h1 : val (Nat.mul 5 d0f : ℤ) = 5 * D0 := by
            rw [val_natMul, hd0f]; norm_num
        have h2 : val (Nat.shiftLeft (Nat.mul d1 d1) 23 : ℤ) = D1 ^ 2 / 2 := by
            rw [val_shiftLeft]; change ((d1 * d1 : ℕ) : ℝ) * 2 ^ 23 / 2 ^ 40 = _
            unfold D1; push_cast; ring
        have h3 := nexpDiffDn_le (Nat.mul 5 d0f) (Nat.shiftLeft (Nat.mul d1 d1) 23)
        rw [h1, h2] at h3
        exact h3
    obtain ⟨hAmin_pos, hAmin_le, hLmax_ge⟩ :=
        left_tail_scalars hEmin_pos hratio_lt hEmin_le habd_le hd1f hbf
    obtain ⟨hltail_int, hltail_le⟩ :=
        left_tail_bound hd_ge hd1 hd2 hD1_le hb_nn hd1f hAmin_pos hAmin_le hLmax_ge hcont hratio_nn
    -- Core integral on [-5, 5]
    have hK_eq : (K : ℝ) * (1 / (2 : ℝ) ^ m_pow) = 5 := by
        unfold K
        have hsh : Nat.shiftLeft 5 m_pow = 5 * 2 ^ m_pow := by
            change 5 <<< m_pow = _; rw [Nat.shiftLeft_eq]
        rw [hsh]; push_cast; field_simp
    have hcore_pos : ∫ z in (0 : ℝ)..5, exp (-(z ^ 2 / 2)) * dualRatio d a b z ≤ val (rPos.2 : ℤ) := by
        have hcontE : Continuous (fun z => exp (-(z ^ 2 / 2)) * dualRatio d a b z) := by
            unfold dualRatio dualL dualA tilt
            exact Continuous.mul (by fun_prop) (Continuous.div (by fun_prop) (by fun_prop) fun z => (hposA z).ne')
        have hsum := sumOkAux_spec (f := posCell d0 d1 a16 b16 m_pow)
            (g := fun k => ∫ z in ((k : ℝ) * (1 / (2 : ℝ) ^ m_pow))..(((k + 1 : ℕ) : ℝ) * (1 / (2 : ℝ) ^ m_pow)),
                exp (-(z ^ 2 / 2)) * dualRatio d a b z)
            K true 0 hcells_ok.1 (fun k _ hok => by
                simpa only [mul_one_div] using posCell_spec hm hd1 hd2 hposA hok)
        rw [sum_integral_step hcontE (1 / (2 : ℝ) ^ m_pow) K, hK_eq] at hsum
        have h0v : val ((0 : ℕ) : ℤ) = 0 := by unfold val; norm_num
        rw [h0v, sub_zero] at hsum
        exact hsum
    have hcore_neg : ∫ z in (-5 : ℝ)..0, exp (-(z ^ 2 / 2)) * dualRatio d a b z ≤ val (rNeg.2 : ℤ) := by
        have hchg : ∫ z in (-5 : ℝ)..0, exp (-(z ^ 2 / 2)) * dualRatio d a b z =
                ∫ x in (0 : ℝ)..5, exp (-(x ^ 2 / 2)) * dualRatio d a b (-x) := by
            have h := intervalIntegral.integral_comp_neg
                (f := fun z => exp (-(z ^ 2 / 2)) * dualRatio d a b z) (a := (0 : ℝ)) (b := 5)
            simp only [neg_zero, neg_sq] at h
            exact h.symm
        rw [hchg]
        have hcontE : Continuous (fun x => exp (-(x ^ 2 / 2)) * dualRatio d a b (-x)) := by
            unfold dualRatio dualL dualA tilt
            exact Continuous.mul (by fun_prop) (Continuous.div (by fun_prop) (by fun_prop) fun x => (hposA (-x)).ne')
        have hsum := sumOkAux_spec (f := negCell d0 d1 a16 b16 m_pow)
            (g := fun k => ∫ x in ((k : ℝ) * (1 / (2 : ℝ) ^ m_pow))..(((k + 1 : ℕ) : ℝ) * (1 / (2 : ℝ) ^ m_pow)),
                exp (-(x ^ 2 / 2)) * dualRatio d a b (-x))
            K true 0 hcells_ok.2 (fun k hk hok => by
                simpa only [mul_one_div] using negCell_spec hm hd1_hi hk hd1 hd2 hbd1_lt hposA hok)
        rw [sum_integral_step hcontE (1 / (2 : ℝ) ^ m_pow) K, hK_eq] at hsum
        have h0v : val ((0 : ℕ) : ℤ) = 0 := by unfold val; norm_num
        rw [h0v, sub_zero] at hsum
        exact hsum
    have hcore_int : IntegrableOn (fun z => phi z * dualRatio d a b z) (Icc (-5 : ℝ) 5) :=
        hcont.continuousOn.integrableOn_Icc
    have hcore_le : ∫ z in Icc (-5 : ℝ) 5, phi z * dualRatio d a b z ≤
            val (nmulUp PU0 (Nat.add rPos.2 rNeg.2) : ℤ) := by
        have h1 : ∫ z in Icc (-5 : ℝ) 5, phi z * dualRatio d a b z =
                phi 0 * ∫ z in (-5 : ℝ)..5, exp (-(z ^ 2 / 2)) * dualRatio d a b z := by
            rw [MeasureTheory.integral_Icc_eq_integral_Ioc,
                ← intervalIntegral.integral_of_le (by norm_num : (-5 : ℝ) ≤ 5),
                ← intervalIntegral.integral_const_mul]
            refine intervalIntegral.integral_congr fun z _ => ?_
            rw [phi_exp z]; ring
        have hcontE : Continuous (fun z => exp (-(z ^ 2 / 2)) * dualRatio d a b z) := by
            unfold dualRatio dualL dualA tilt
            exact Continuous.mul (by fun_prop) (Continuous.div (by fun_prop) (by fun_prop) fun z => (hposA z).ne')
        have hsplit := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
            (hcontE.intervalIntegrable (-5 : ℝ) 0) (hcontE.intervalIntegrable 0 5)
        have hsum_le : ∫ z in (-5 : ℝ)..5, exp (-(z ^ 2 / 2)) * dualRatio d a b z ≤
                val (Nat.add rPos.2 rNeg.2 : ℤ) := by
            rw [val_natAdd, ← hsplit]; linarith only [hcore_pos, hcore_neg]
        have hnn : 0 ≤ ∫ z in (-5 : ℝ)..5, exp (-(z ^ 2 / 2)) * dualRatio d a b z :=
            intervalIntegral.integral_nonneg (by norm_num) fun z _ =>
                mul_nonneg (exp_pos _).le (hratio_nn z)
        rw [h1]
        exact (mul_le_mul le_PU0 hsum_le hnn (val_nat_nonneg _)).trans (le_nmulUp _ _)
    -- Combine the three pieces on ℝ = Iio (-5) ∪ Icc (-5) 5 ∪ Ioi 5
    have hunion1 : Iio (-5 : ℝ) ∪ Icc (-5 : ℝ) 5 = Iic (5 : ℝ) := by
        ext z; simp only [mem_union, mem_Iio, mem_Icc, mem_Iic]
        constructor
        · rintro (h | ⟨_, h⟩) <;> linarith only [h]
        · intro h
          rcases lt_or_ge z (-5) with hz | hz
          · exact Or.inl hz
          · exact Or.inr ⟨hz, h⟩
    have hunion2 : Iic (5 : ℝ) ∪ Ioi (5 : ℝ) = univ := Iic_union_Ioi
    have hdisj1 : Disjoint (Iio (-5 : ℝ)) (Icc (-5 : ℝ) 5) :=
        disjoint_left.mpr fun z hz1 hz2 => by linarith only [mem_Iio.mp hz1, hz2.1]
    have hdisj2 : Disjoint (Iic (5 : ℝ)) (Ioi (5 : ℝ)) := Iic_disjoint_Ioi le_rfl
    have hint_Iic : IntegrableOn (fun z => phi z * dualRatio d a b z) (Iic (5 : ℝ)) := by
        rw [← hunion1]; exact hltail_int.union hcore_int
    have hint_all : Integrable (fun z => phi z * dualRatio d a b z) := by
        rw [← integrableOn_univ, ← hunion2]; exact hint_Iic.union hrtail_int
    have htotal : ∫ z, phi z * dualRatio d a b z ≤ val (M_up : ℤ) := by
        have hs1 : ∫ z in Iic (5 : ℝ), phi z * dualRatio d a b z =
                (∫ z in Iio (-5 : ℝ), phi z * dualRatio d a b z) +
                (∫ z in Icc (-5 : ℝ) 5, phi z * dualRatio d a b z) := by
            rw [← hunion1]; exact setIntegral_union hdisj1 measurableSet_Icc hltail_int hcore_int
        have hs2 : ∫ z, phi z * dualRatio d a b z =
                (∫ z in Iic (5 : ℝ), phi z * dualRatio d a b z) +
                (∫ z in Ioi (5 : ℝ), phi z * dualRatio d a b z) := by
            rw [← setIntegral_univ, ← hunion2]
            exact setIntegral_union hdisj2 measurableSet_Ioi hint_Iic hrtail_int
        unfold M_up
        rw [val_natAdd, val_natAdd, hs2, hs1]
        linarith only [hltail_le, hcore_le, hrtail_le]
    -- Convert volume integral to noise lintegral and finish DualTest
    refine ⟨a, b, val (M_up : ℤ), ha_nn, val_nat_nonneg M_up, hposA, ?_, ?_⟩
    · rw [lintegral_noise_eq_volume (by unfold dualRatio dualL dualA tilt; fun_prop)]
      rw [← ofReal_integral_eq_lintegral_ofReal hint_all
          (.of_forall fun z => mul_nonneg (phi_pos z).le (hratio_nn z))]
      exact ENNReal.ofReal_le_ofReal htotal
    · have ha_cost : a * 0.145 ≤ val (a_cost : ℤ) := by
          have h := le_val_cdiv (Nat.mul af 145) 1000 (by norm_num)
          rw [Nat.cast_ofNat] at h
          have hmul : val (Nat.mul af 145 : ℤ) = a * 145 := by
              rw [val_natMul_right, haf]; norm_num
          rw [hmul] at h; linarith only [h]
      cases isFirst
      · simp only [Bool.false_eq_true, ↓reduceIte] at hcert ⊢
        have hlt : val ((Nat.add (Nat.add (cdiv (Nat.mul 37 N1) 100) a_cost) M_up : ℕ) : ℤ) <
                val ((Nat.div (Nat.mul 208 d0f) 100 : ℕ) : ℤ) :=
            val_lt (Int.ofNat_lt.mpr (Nat.blt_eq.mp hcert))
        rw [val_natAdd, val_natAdd] at hlt
        have h37 : (0.37 : ℝ) ≤ val (cdiv (Nat.mul 37 N1) 100 : ℤ) := by
            have h := le_val_cdiv (Nat.mul 37 N1) 100 (by norm_num)
            have h37N : val (Nat.mul 37 N1 : ℤ) = 37 := by rw [val_natMul, val_N1]; norm_num
            rw [h37N, Nat.cast_ofNat] at h; linarith only [h]
        have h208 : val ((Nat.div (Nat.mul 208 d0f) 100 : ℕ) : ℤ) ≤ 2.08 * D0 := by
            have h := val_natDiv_le (Nat.mul 208 d0f) 100 (by norm_num)
            have h208d : val (Nat.mul 208 d0f : ℤ) = 208 * D0 := by rw [val_natMul, hd0f]; norm_num
            rw [h208d, Nat.cast_ofNat] at h; linarith only [h]
        linarith only [hlt, h37, ha_cost, h208, hd1]
      · simp only [↓reduceIte] at hcert ⊢
        have hlt : val ((Nat.add a_cost M_up : ℕ) : ℤ) <
                val ((Nat.div (Nat.mul 106 d0f) 75 : ℕ) : ℤ) :=
            val_lt (Int.ofNat_lt.mpr (Nat.blt_eq.mp hcert))
        rw [val_natAdd] at hlt
        have h106 : val ((Nat.div (Nat.mul 106 d0f) 75 : ℕ) : ℤ) ≤ 106 / 75 * D0 := by
            have h := val_natDiv_le (Nat.mul 106 d0f) 75 (by norm_num)
            have h106d : val (Nat.mul 106 d0f : ℤ) = 106 * D0 := by rw [val_natMul, hd0f]; norm_num
            rw [h106d, Nat.cast_ofNat] at h; linarith only [h]
        linarith only [hlt, ha_cost, h106, hd1]

/-! ### Section 5: Contiguous box-cover lemma and final `CenterCells.incident.{first,second}` theorems -/

private def covers : ℕ → ℕ → List Box → Bool
    | cur, hi, [] => Nat.beq cur hi
    | cur, hi, (d0, d1, _, _, m_pow) :: rest =>
        Nat.beq cur d0 && Nat.blt d0 d1 && Nat.ble m_pow 18 && covers d1 hi rest

private theorem covers_le {cur hi : ℕ} {L : List Box} (hc : covers cur hi L = true) :
        cur ≤ hi := by
    induction L generalizing cur with
    | nil =>
        simp only [covers, Nat.beq_eq] at hc; omega
    | cons hd tl ih =>
        obtain ⟨d0, d1, _, _, m_pow⟩ := hd
        simp only [covers, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq, Nat.ble_eq] at hc
        obtain ⟨⟨⟨rfl, hlt⟩, _⟩, hrest⟩ := hc
        exact hlt.le.trans (ih hrest)

private theorem covers_mem {lo hi : ℕ} {L : List Box} (hc : covers lo hi L = true) (hnet : lo < hi)
        {d : ℝ} (hlo : (lo : ℝ) / 256 ≤ d) (hhi : d ≤ (hi : ℝ) / 256) :
        ∃ b ∈ L, (b.1 : ℝ) / 256 ≤ d ∧ d ≤ (b.2.1 : ℝ) / 256 ∧
            lo ≤ b.1 ∧ b.2.1 ≤ hi ∧ b.2.2.2.2 ≤ 18 := by
    induction L generalizing lo with
    | nil =>
        simp only [covers, Nat.beq_eq] at hc; omega
    | cons hd tl ih =>
        obtain ⟨d0, d1, a16, b16, m_pow⟩ := hd
        simp only [covers, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq, Nat.ble_eq] at hc
        obtain ⟨⟨⟨rfl, hlt⟩, hm⟩, hrest⟩ := hc
        rcases le_total d ((d1 : ℝ) / 256) with hle | hge
        · exact ⟨(lo, d1, a16, b16, m_pow), List.mem_cons_self, hlo, hle, le_rfl, covers_le hrest, hm⟩
        · cases tl with
          | nil =>
              simp only [covers, Nat.beq_eq] at hrest
              subst hrest
              exact ⟨(lo, d1, a16, b16, m_pow), List.mem_cons_self, hlo, hhi, le_rfl, le_rfl, hm⟩
          | cons hd2 tl2 =>
              have hlt2 : d1 < hi := by
                  obtain ⟨e0, e1, _, _, _⟩ := hd2
                  simp only [covers, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq, Nat.ble_eq] at hrest
                  obtain ⟨⟨⟨rfl, hlt'⟩, _⟩, hrest2⟩ := hrest
                  exact lt_of_lt_of_le hlt' (covers_le hrest2)
              obtain ⟨b, hmem, hb1, hb2, hb3, hb4, hb5⟩ := ih hrest hlt2 hge
              exact ⟨b, List.mem_cons_of_mem _ hmem, hb1, hb2, hlt.le.trans hb3, hb4, hb5⟩

private theorem first_covers : covers 96 144 firstBoxes = true := by decide

private theorem second_covers : covers 144 384 secondBoxes = true := by decide

theorem incident_first (d : ℝ) (h1 : 3 / 8 ≤ d) (h2 : d ≤ 9 / 16) :
        DualTest d (0.08 * (22 * d / 3)) := by
    obtain ⟨⟨d0, d1, a16, b16, m_pow⟩, hmem, hd1, hd2, hlo, hhi, hm⟩ :=
        covers_mem first_covers (by omega) (d := d) (by norm_num; linarith) (by norm_num; linarith)
    have hchk : checkDualBox true d0 d1 a16 b16 m_pow = true :=
        List.all_eq_true.mp first_cert (d0, d1, a16, b16, m_pow) hmem
    simpa only [↓reduceIte] using dualTest_of_box hm hlo (by omega) hd1 hd2 hchk

theorem incident_second (d : ℝ) (h1 : 9 / 16 ≤ d) (h2 : d ≤ 3 / 2) :
        DualTest d (0.08 * (37 / 8 - d)) := by
    obtain ⟨⟨d0, d1, a16, b16, m_pow⟩, hmem, hd1, hd2, hlo, hhi, hm⟩ :=
        covers_mem second_covers (by omega) (d := d) (by norm_num; linarith) (by norm_num; linarith)
    have hchk : checkDualBox false d0 d1 a16 b16 m_pow = true :=
        List.all_eq_true.mp second_cert (d0, d1, a16, b16, m_pow) hmem
    simpa only [Bool.false_eq_true, ↓reduceIte] using dualTest_of_box hm (by omega) hhi hd1 hd2 hchk

end

end Witsenhausen.Anchor.Discharge.DualIncident


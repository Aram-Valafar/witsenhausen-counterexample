import Discharge.Exp

/-! Fixed-point arithmetic for kernel-checked certificates.

An integer `a` stands for `val a = a / 2^40`. Integer division with a positive
divisor rounds down, so every operation has a version rounded down (`Dn`) and
one rounded up (`Up`), each with a soundness lemma in `ℝ`. The exponential is
`e^n · exp f` with `n = ⌊y⌋`, Mathlib's ten-digit bounds on `e` (powered in `ℕ`,
which the kernel computes with GMP) and the degree-12 Taylor bounds of
`Exp.lean` evaluated by Horner's rule. Only `Nat`/`Int` operations appear, so
`decide +kernel` evaluates them quickly. -/

namespace Witsenhausen.Anchor.Discharge.Fix

open Real

/-- The scale `2^40`. -/
def one : ℤ := 1099511627776

noncomputable def val (a : ℤ) : ℝ := a / 2^40

theorem one_eq : (one : ℝ) = 2^40 := by norm_num [one]

@[simp] theorem val_one : val one = 1 := by
    rw [val, one_eq]; norm_num

theorem val_le {a b : ℤ} (h : a ≤ b) : val a ≤ val b := by
    unfold val; gcongr

theorem val_lt {a b : ℤ} (h : a < b) : val a < val b := by
    unfold val; gcongr

theorem val_add (a b : ℤ) : val (a + b) = val a + val b := by
    unfold val; push_cast; ring

theorem val_sub (a b : ℤ) : val (a - b) = val a - val b := by
    unfold val; push_cast; ring

theorem val_neg (a : ℤ) : val (-a) = -val a := by
    unfold val; push_cast; ring

theorem val_nonneg {a : ℤ} (h : 0 ≤ a) : 0 ≤ val a := by
    unfold val; have : (0:ℝ) ≤ a := by exact_mod_cast h
    positivity

theorem val_pos {a : ℤ} (h : 0 < a) : 0 < val a := by
    unfold val; have : (0:ℝ) < a := by exact_mod_cast h
    positivity

theorem pos_of_val {a : ℤ} (h : 0 < val a) : 0 < a := by
    unfold val at h
    have : (0:ℝ) < a := by
        by_contra c; push_neg at c
        have : (a:ℝ) / 2^40 ≤ 0 := div_nonpos_of_nonpos_of_nonneg c (by positivity)
        linarith
    exact_mod_cast this

/-! ### Division rounded down and up -/

theorem ediv_le (x : ℤ) {d : ℤ} (hd : 0 < d) : ((x / d : ℤ) : ℝ) ≤ (x : ℝ) / d := by
    rw [le_div_iff₀ (by exact_mod_cast hd)]
    exact_mod_cast Int.ediv_mul_le x hd.ne'

theorem le_ediv_up (x : ℤ) {d : ℤ} (hd : 0 < d) : (x : ℝ) / d ≤ ((-((-x) / d) : ℤ) : ℝ) := by
    have := ediv_le (-x) hd
    push_cast at this ⊢
    rw [neg_div] at this
    linarith

/-- `a·b`, rounded down. -/
def mulDn (a b : ℤ) : ℤ := a * b / one

/-- `a·b`, rounded up. -/
def mulUp (a b : ℤ) : ℤ := -((-(a * b)) / one)

/-- `a/b` for `b > 0`, rounded down. -/
def divDn (a b : ℤ) : ℤ := a * one / b

/-- `a/b` for `b > 0`, rounded up. -/
def divUp (a b : ℤ) : ℤ := -((-(a * one)) / b)

theorem one_pos : (0:ℤ) < one := by norm_num [one]

/-- `x / d` rounded down, as a fixed-point value: below `val x / d`. -/
theorem val_ediv_le (x : ℤ) {d : ℤ} (hd : 0 < d) : val (x / d) ≤ val x / d := by
    unfold val
    have h := ediv_le x hd
    have : (0:ℝ) < d := by exact_mod_cast hd
    calc ((x / d : ℤ) : ℝ) / 2^40 ≤ (x : ℝ) / d / 2^40 := by gcongr
        _ = _ := by ring

theorem le_val_ediv_up (x : ℤ) {d : ℤ} (hd : 0 < d) : val x / d ≤ val (-((-x) / d)) := by
    unfold val
    have h := le_ediv_up x hd
    have : (0:ℝ) < d := by exact_mod_cast hd
    calc (x : ℝ) / 2^40 / d = (x : ℝ) / d / 2^40 := by ring
        _ ≤ _ := by gcongr

theorem val_mul (a b : ℤ) : val (a * b) / one = val a * val b := by
    unfold val; rw [one_eq]; push_cast; ring

theorem mulDn_le (a b : ℤ) : val (mulDn a b) ≤ val a * val b :=
    (val_mul a b) ▸ val_ediv_le (a * b) one_pos

theorem le_mulUp (a b : ℤ) : val a * val b ≤ val (mulUp a b) := by
    have h := le_val_ediv_up (a * b) one_pos
    rw [val_mul] at h
    exact h

theorem divDn_le (a : ℤ) {b : ℤ} (hb : 0 < b) : val (divDn a b) ≤ val a / val b := by
    have h := val_ediv_le (a * one) hb
    unfold divDn
    refine h.trans (le_of_eq ?_)
    unfold val; push_cast; rw [one_eq]; field_simp

theorem le_divUp (a : ℤ) {b : ℤ} (hb : 0 < b) : val a / val b ≤ val (divUp a b) := by
    have h := le_val_ediv_up (a * one) hb
    unfold divUp
    refine le_trans (le_of_eq ?_) h
    unfold val; push_cast; rw [one_eq]; field_simp

/-! ### Powers of `e` and Taylor sums -/

/-- `2.7182818283^n`, rounded down. -/
def ePowDn (n : ℕ) : ℤ := ((27182818283 ^ n * 1099511627776 : ℕ) : ℤ) / ((10 ^ (10 * n) : ℕ) : ℤ)

/-- `2.7182818286^n`, rounded up. -/
def ePowUp (n : ℕ) : ℤ :=
    -((-((27182818286 ^ n * 1099511627776 : ℕ) : ℤ)) / ((10 ^ (10 * n) : ℕ) : ℤ))

theorem ePow_val (c n : ℕ) :
        val ((c ^ n * 1099511627776 : ℕ) : ℤ) / ((10 ^ (10 * n) : ℕ) : ℤ) = ((c : ℝ) / 10^10) ^ n := by
    unfold val; push_cast; rw [div_pow, ← pow_mul]; ring

theorem ePowDn_le (n : ℕ) : val (ePowDn n) ≤ 2.7182818283 ^ n := by
    have h := val_ediv_le ((27182818283 ^ n * 1099511627776 : ℕ) : ℤ)
        (d := ((10 ^ (10 * n) : ℕ) : ℤ)) (by positivity)
    rw [ePow_val] at h
    exact h.trans (le_of_eq (by norm_num))

theorem le_ePowUp (n : ℕ) : 2.7182818286 ^ n ≤ val (ePowUp n) := by
    have h := le_val_ediv_up ((27182818286 ^ n * 1099511627776 : ℕ) : ℤ)
        (d := ((10 ^ (10 * n) : ℕ) : ℤ)) (by positivity)
    rw [ePow_val] at h
    exact le_trans (le_of_eq (by norm_num)) h

/-- One Horner step `1 + y·v·p/q`, rounded down. -/
def stepDn (y v : ℤ) (p q : ℕ) : ℤ := one + y * v * p / (q * one)

/-- One Horner step `1 + y·v·p/q`, rounded up. -/
def stepUp (y v : ℤ) (p q : ℕ) : ℤ := one + -((-(y * v * p)) / (q * one))

theorem val_step (y v : ℤ) (p q : ℕ) :
        val (y * v * p) / ((q * one : ℤ) : ℝ) = val y * val v * p / q := by
    unfold val; push_cast; rw [one_eq]; field_simp

theorem stepDn_le {y v : ℤ} {V : ℝ} (p q : ℕ) (hq : 0 < q) (hy : 0 ≤ y) (hv : val v ≤ V) :
        val (stepDn y v p q) ≤ 1 + val y * V * p / q := by
    have hq' : (0:ℤ) < q * one := mul_pos (by exact_mod_cast hq) one_pos
    have h := val_ediv_le (y * v * p) hq'
    rw [val_step] at h
    unfold stepDn
    rw [val_add, val_one]
    have hy' := val_nonneg hy
    have m : val y * val v * p / q ≤ val y * V * p / q := by gcongr
    linarith

theorem le_stepUp {y v : ℤ} {V : ℝ} (p q : ℕ) (hq : 0 < q) (hy : 0 ≤ y) (hv : V ≤ val v) :
        1 + val y * V * p / q ≤ val (stepUp y v p q) := by
    have hq' : (0:ℤ) < q * one := mul_pos (by exact_mod_cast hq) one_pos
    have h := le_val_ediv_up (y * v * p) hq'
    rw [val_step] at h
    unfold stepUp
    rw [val_add, val_one]
    have hy' := val_nonneg hy
    have m : val y * V * p / q ≤ val y * val v * p / q := by gcongr
    linarith

theorem stepDn_nonneg {y v : ℤ} (p q : ℕ) (hy : 0 ≤ y) (hv : 0 ≤ v) : 0 ≤ stepDn y v p q := by
    unfold stepDn
    have : 0 ≤ y * v * p / (q * one) :=
        Int.ediv_nonneg (mul_nonneg (mul_nonneg hy hv) (by positivity)) (mul_nonneg (by positivity) one_pos.le)
    linarith [one_pos]

/-- `taylorLower y`, rounded down, for `0 ≤ y`. -/
def taylorDn (y : ℤ) : ℤ :=
    stepDn y (stepDn y (stepDn y (stepDn y (stepDn y (stepDn y (stepDn y (stepDn y
        (stepDn y (stepDn y (stepDn y (stepDn y one 1 12) 1 11) 1 10) 1 9) 1 8) 1 7) 1 6)
        1 5) 1 4) 1 3) 1 2) 1 1

/-- `taylorUpper y`, rounded up, for `0 ≤ y`. -/
def taylorUp (y : ℤ) : ℤ :=
    stepUp y (stepUp y (stepUp y (stepUp y (stepUp y (stepUp y (stepUp y (stepUp y
        (stepUp y (stepUp y (stepUp y (stepUp y one 13 144) 1 11) 1 10) 1 9) 1 8) 1 7) 1 6) 1 5)
        1 4) 1 3) 1 2) 1 1

theorem taylorDn_le {y : ℤ} (hy : 0 ≤ y) : val (taylorDn y) ≤ taylorLower (val y) := by
    unfold taylorDn
    set Y := val y
    refine (stepDn_le 1 1 (by norm_num) hy (stepDn_le 1 2 (by norm_num) hy
        (stepDn_le 1 3 (by norm_num) hy (stepDn_le 1 4 (by norm_num) hy
        (stepDn_le 1 5 (by norm_num) hy (stepDn_le 1 6 (by norm_num) hy
        (stepDn_le 1 7 (by norm_num) hy (stepDn_le 1 8 (by norm_num) hy
        (stepDn_le 1 9 (by norm_num) hy (stepDn_le 1 10 (by norm_num) hy
        (stepDn_le 1 11 (by norm_num) hy (stepDn_le 1 12 (by norm_num) hy
        (le_of_eq val_one))))))))))))).trans (le_of_eq ?_)
    unfold taylorLower
    push_cast
    ring

theorem le_taylorUp {y : ℤ} (hy : 0 ≤ y) : taylorUpper (val y) ≤ val (taylorUp y) := by
    unfold taylorUp
    set Y := val y
    refine le_trans (le_of_eq ?_) (le_stepUp 1 1 (by norm_num) hy (le_stepUp 1 2 (by norm_num) hy
        (le_stepUp 1 3 (by norm_num) hy (le_stepUp 1 4 (by norm_num) hy
        (le_stepUp 1 5 (by norm_num) hy (le_stepUp 1 6 (by norm_num) hy
        (le_stepUp 1 7 (by norm_num) hy (le_stepUp 1 8 (by norm_num) hy
        (le_stepUp 1 9 (by norm_num) hy (le_stepUp 1 10 (by norm_num) hy
        (le_stepUp 1 11 (by norm_num) hy (le_stepUp 13 144 (by norm_num) hy
        (le_of_eq val_one.symm)))))))))))))
    unfold taylorUpper
    push_cast
    ring

/-! ### The exponential -/

/-- `exp (val a)` for `0 ≤ a`, rounded down. -/
def expPosDn (a : ℤ) : ℤ := mulDn (ePowDn (a / one).toNat) (taylorDn (a % one))

/-- `exp (val a)` for `0 ≤ a`, rounded up. -/
def expPosUp (a : ℤ) : ℤ := mulUp (ePowUp (a / one).toNat) (taylorUp (a % one))

theorem split_val {a : ℤ} (ha : 0 ≤ a) :
        val a = ((a / one).toNat : ℝ) + val (a % one) ∧ 0 ≤ a % one ∧ val (a % one) < 1 := by
    have h0 : 0 ≤ a / one := Int.ediv_nonneg ha one_pos.le
    have e := Int.mul_ediv_add_emod a one
    have r0 := Int.emod_nonneg a one_pos.ne'
    have r1 := Int.emod_lt_of_pos a one_pos
    refine ⟨?_, r0, ?_⟩
    · have : ((a / one).toNat : ℝ) = ((a / one : ℤ) : ℝ) := by
          rw [← Int.cast_natCast, Int.toNat_of_nonneg h0]
      rw [this]
      unfold val
      rw [← one_eq]
      have e' : (a : ℝ) = one * (a / one : ℤ) + (a % one : ℤ) := by exact_mod_cast e.symm
      rw [e']
      field_simp [show (one : ℝ) ≠ 0 by rw [one_eq]; positivity]
    · have := val_lt r1
      rwa [val_one] at this

theorem expPosDn_le {a : ℤ} (ha : 0 ≤ a) : val (expPosDn a) ≤ exp (val a) := by
    obtain ⟨e, r0, r1⟩ := split_val ha
    unfold expPosDn
    refine (mulDn_le _ _).trans ?_
    rw [e]
    have t0 : 0 ≤ val (taylorDn (a % one)) := by
        unfold taylorDn
        exact val_nonneg (stepDn_nonneg _ _ r0 (stepDn_nonneg _ _ r0 (stepDn_nonneg _ _ r0
            (stepDn_nonneg _ _ r0 (stepDn_nonneg _ _ r0 (stepDn_nonneg _ _ r0 (stepDn_nonneg _ _ r0
            (stepDn_nonneg _ _ r0 (stepDn_nonneg _ _ r0 (stepDn_nonneg _ _ r0 (stepDn_nonneg _ _ r0
            (stepDn_nonneg _ _ r0 one_pos.le))))))))))))
    exact (mul_le_mul (ePowDn_le _) (taylorDn_le r0) t0 (by positivity)).trans
        (exp_low (val_nonneg r0))

theorem le_expPosUp {a : ℤ} (ha : 0 ≤ a) : exp (val a) ≤ val (expPosUp a) := by
    obtain ⟨e, r0, r1⟩ := split_val ha
    unfold expPosUp
    refine le_trans ?_ (le_mulUp _ _)
    rw [e]
    refine (exp_high (val_nonneg r0) r1.le).trans ?_
    have u0 : 0 ≤ taylorUpper (val (a % one)) :=
        le_trans (by linarith [one_le_taylorLower (val_nonneg r0)])
            ((taylorLower_le_exp (val_nonneg r0)).trans (exp_le_taylor (val_nonneg r0) r1.le))
    exact mul_le_mul (le_ePowUp _) (le_taylorUp r0) u0 ((by positivity : (0:ℝ) ≤ 2.7182818286 ^ _).trans
        (le_ePowUp _))

/-- `exp (val a)`, rounded down. -/
def expDn (a : ℤ) : ℤ := if 0 ≤ a then expPosDn a else divDn one (expPosUp (-a))

/-- `exp (val a)`, rounded up. -/
def expUp (a : ℤ) : ℤ := if 0 ≤ a then expPosUp a else divUp one (max 1 (expPosDn (-a)))

theorem expDn_le (a : ℤ) : val (expDn a) ≤ exp (val a) := by
    unfold expDn
    split_ifs with h
    · exact expPosDn_le h
    · have u := le_expPosUp (a := -a) (by omega)
      rw [val_neg] at u
      have p : 0 < expPosUp (-a) := pos_of_val ((exp_pos _).trans_le u)
      refine (divDn_le one p).trans ?_
      rw [val_one, div_le_iff₀ (val_pos p)]
      calc 1 = exp (val a) * exp (-val a) := by rw [← exp_add]; simp
          _ ≤ exp (val a) * val (expPosUp (-a)) := by gcongr

theorem le_expUp (a : ℤ) : exp (val a) ≤ val (expUp a) := by
    unfold expUp
    split_ifs with h
    · exact le_expPosUp h
    · have l := expPosDn_le (a := -a) (by omega)
      rw [val_neg] at l
      have p : (0:ℤ) < max 1 (expPosDn (-a)) := lt_max_of_lt_left (by norm_num)
      refine le_trans ?_ (le_divUp one p)
      rw [val_one, le_div_iff₀ (val_pos p)]
      have va : val a < 0 := by
          have : a < 0 := by omega
          have := val_lt this; unfold val at this ⊢; simpa using this
      have hm : val (max 1 (expPosDn (-a))) ≤ exp (-val a) := by
          rcases le_total 1 (expPosDn (-a)) with c | c
          · rw [max_eq_right c]; exact l
          · rw [max_eq_left c]
            calc val 1 ≤ 1 := by unfold val; norm_num
                _ ≤ exp (-val a) := one_le_exp (by linarith)
      calc exp (val a) * val (max 1 (expPosDn (-a))) ≤ exp (val a) * exp (-val a) := by gcongr
          _ = 1 := by rw [← exp_add]; simp

/-! ### The same exponential on `Nat`, for the kernel

The kernel evaluates `Nat.add`, `Nat.mul`, `Nat.div` on literals in one GMP step;
through `+`, `*`, `/` it first unfolds instances (3× slower), and `Int`
arithmetic goes through matchers too (20× slower). `expDnN` and `expUpN`
compute `expDn` and `expUp` with direct `Nat` calls. -/

def N1 : ℕ := 1099511627776

theorem one_cast : one = ((N1 : ℕ) : ℤ) := rfl

/-- `⌈x / d⌉` on `Nat`. -/
def cdiv (x d : ℕ) : ℕ := Nat.div (Nat.add x (Nat.sub d 1)) d

theorem cdiv_cast (x : ℕ) {d : ℕ} (hd : 0 < d) : -((-(x : ℤ)) / (d : ℤ)) = ((cdiv x d : ℕ) : ℤ) := by
    show _ = (((x + (d - 1)) / d : ℕ) : ℤ)
    have h := Nat.div_add_mod (x + (d - 1)) d
    have h2 := Nat.mod_lt (x + (d - 1)) hd
    generalize (x + (d - 1)) / d = q at h ⊢
    generalize (x + (d - 1)) % d = r at h h2
    have hd' : (0:ℤ) < d := by exact_mod_cast hd
    zify [show 1 ≤ d from hd] at h h2
    have e : (-(x : ℤ)) / (d : ℤ) = -(q : ℤ) :=
        ((Int.ediv_emod_unique (r := (d:ℤ) * q - x) (q := -(q:ℤ)) hd').2
            ⟨by ring, by nlinarith, by nlinarith⟩).1
    rw [e, neg_neg]

def nstepDn (y v p q : ℕ) : ℕ := Nat.add N1 (Nat.div (Nat.mul (Nat.mul y v) p) (Nat.mul q N1))
def nstepUp (y v p q : ℕ) : ℕ := Nat.add N1 (cdiv (Nat.mul (Nat.mul y v) p) (Nat.mul q N1))

theorem nstepDn_cast (y v p q : ℕ) : ((nstepDn y v p q : ℕ) : ℤ) = stepDn y v p q := by
    show (((N1 + y * v * p / (q * N1)) : ℕ) : ℤ) = _
    unfold stepDn
    rw [one_cast]
    push_cast
    rfl

theorem nstepUp_cast (y v p q : ℕ) (hq : 0 < q) : ((nstepUp y v p q : ℕ) : ℤ) = stepUp y v p q := by
    show (((N1 + cdiv (y * v * p) (q * N1)) : ℕ) : ℤ) = _
    unfold stepUp
    rw [Nat.cast_add, ← cdiv_cast _ (Nat.mul_pos hq (by norm_num [N1])), one_cast]
    push_cast
    rfl

def ntaylorDn (y : ℕ) : ℕ :=
    nstepDn y (nstepDn y (nstepDn y (nstepDn y (nstepDn y (nstepDn y (nstepDn y (nstepDn y
        (nstepDn y (nstepDn y (nstepDn y (nstepDn y N1 1 12) 1 11) 1 10) 1 9) 1 8) 1 7) 1 6)
        1 5) 1 4) 1 3) 1 2) 1 1

def ntaylorUp (y : ℕ) : ℕ :=
    nstepUp y (nstepUp y (nstepUp y (nstepUp y (nstepUp y (nstepUp y (nstepUp y (nstepUp y
        (nstepUp y (nstepUp y (nstepUp y (nstepUp y N1 13 144) 1 11) 1 10) 1 9) 1 8) 1 7) 1 6) 1 5)
        1 4) 1 3) 1 2) 1 1

theorem ntaylorDn_cast (y : ℕ) : ((ntaylorDn y : ℕ) : ℤ) = taylorDn y := by
    unfold ntaylorDn taylorDn
    simp only [nstepDn_cast, one_cast]

theorem ntaylorUp_cast (y : ℕ) : ((ntaylorUp y : ℕ) : ℤ) = taylorUp y := by
    unfold ntaylorUp taylorUp
    simp (disch := decide) only [nstepUp_cast, one_cast]

def nePowDn (n : ℕ) : ℕ := Nat.div (Nat.mul (Nat.pow 27182818283 n) N1) (Nat.pow 10 (Nat.mul 10 n))
def nePowUp (n : ℕ) : ℕ := cdiv (Nat.mul (Nat.pow 27182818286 n) N1) (Nat.pow 10 (Nat.mul 10 n))

theorem nePowDn_cast (n : ℕ) : ((nePowDn n : ℕ) : ℤ) = ePowDn n := by
    show (((27182818283 ^ n * N1) / 10 ^ (10 * n) : ℕ) : ℤ) = _
    rw [Int.natCast_div]
    rfl

theorem nePowUp_cast (n : ℕ) : ((nePowUp n : ℕ) : ℤ) = ePowUp n := by
    show ((cdiv (27182818286 ^ n * N1) (10 ^ (10 * n)) : ℕ) : ℤ) = _
    rw [← cdiv_cast _ (by positivity)]
    rfl

def nexpPosDn (a : ℕ) : ℕ := Nat.div (Nat.mul (nePowDn (Nat.div a N1)) (ntaylorDn (Nat.mod a N1))) N1
def nexpPosUp (a : ℕ) : ℕ := cdiv (Nat.mul (nePowUp (Nat.div a N1)) (ntaylorUp (Nat.mod a N1))) N1

theorem toNat_div (a : ℕ) : (((a : ℤ) / one).toNat) = a / N1 := by
    rw [one_cast, ← Int.natCast_div, Int.toNat_natCast]

theorem nexpPosDn_cast (a : ℕ) : ((nexpPosDn a : ℕ) : ℤ) = expPosDn a := by
    show (((nePowDn (a / N1) * ntaylorDn (a % N1)) / N1 : ℕ) : ℤ) = _
    unfold expPosDn mulDn
    rw [toNat_div, ← nePowDn_cast, one_cast, ← Int.natCast_mod, ← ntaylorDn_cast, Int.natCast_div]
    push_cast
    rfl

theorem nexpPosUp_cast (a : ℕ) : ((nexpPosUp a : ℕ) : ℤ) = expPosUp a := by
    show ((cdiv (nePowUp (a / N1) * ntaylorUp (a % N1)) N1 : ℕ) : ℤ) = _
    unfold expPosUp mulUp
    rw [toNat_div, ← nePowUp_cast, one_cast, ← Int.natCast_mod, ← ntaylorUp_cast,
        ← cdiv_cast _ (by norm_num [N1])]
    push_cast
    rfl

/-- `expDn` on `Nat` operations. -/
def expDnN : ℤ → ℤ
    | .ofNat n => .ofNat (nexpPosDn n)
    | .negSucc n => .ofNat (Nat.div (Nat.mul N1 N1) (nexpPosUp (Nat.succ n)))

/-- `expUp` on `Nat` operations. -/
def expUpN : ℤ → ℤ
    | .ofNat n => .ofNat (nexpPosUp n)
    | .negSucc n => .ofNat (cdiv (Nat.mul N1 N1) (max 1 (nexpPosDn (Nat.succ n))))

theorem expDnN_eq (a : ℤ) : expDnN a = expDn a := by
    unfold expDn
    rcases a with n | n
    · rw [Int.ofNat_eq_coe, if_pos (Int.natCast_nonneg n)]
      exact nexpPosDn_cast n
    · rw [if_neg (by simp)]
      have e : -Int.negSucc n = ((n + 1 : ℕ) : ℤ) := rfl
      rw [e, ← nexpPosUp_cast]
      show (((N1 * N1) / nexpPosUp (n + 1) : ℕ) : ℤ) = _
      unfold divDn
      rw [Int.natCast_div, one_cast]
      push_cast
      rfl

theorem expUpN_eq (a : ℤ) : expUpN a = expUp a := by
    unfold expUp
    rcases a with n | n
    · rw [Int.ofNat_eq_coe, if_pos (Int.natCast_nonneg n)]
      exact nexpPosUp_cast n
    · rw [if_neg (by simp)]
      have e : -Int.negSucc n = ((n + 1 : ℕ) : ℤ) := rfl
      rw [e, ← nexpPosDn_cast]
      show ((cdiv (N1 * N1) (max 1 (nexpPosDn (n + 1))) : ℕ) : ℤ) = _
      unfold divUp
      have m : (max 1 ((nexpPosDn (n + 1) : ℕ) : ℤ)) = ((max 1 (nexpPosDn (n + 1)) : ℕ) : ℤ) := by
          push_cast; rfl
      rw [m, ← cdiv_cast _ (lt_max_of_lt_left Nat.one_pos), one_cast]
      push_cast
      rfl

theorem expDnN_le (a : ℤ) : val (expDnN a) ≤ exp (val a) := expDnN_eq a ▸ expDn_le a
theorem le_expUpN (a : ℤ) : exp (val a) ≤ val (expUpN a) := expUpN_eq a ▸ le_expUp a

end Witsenhausen.Anchor.Discharge.Fix

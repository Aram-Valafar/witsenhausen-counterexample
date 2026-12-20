import Discharge.SideSound
import AnchorJumpWindow

/-! Kernel checker for `Lateral.Budget.Window.Test`: the target is below the
Riemann sum of `bar` on the 1/512 grid. Every term gets a fixed-point lower
bound. The edge i/512 and the exponent −((i+1)/512)²/2 are exact at scale 2⁻⁴⁰,
the window's `lo` and `hi` are passed exactly, and `level`, `factor`, the
floor constants and φ(0) are rounded the safe way.

Everything is computed on `ℕ`, because the kernel evaluates mixed-sign `ℤ`
arithmetic slowly. The odds change sign at the level, so the floor splits
there: below it the odds are −hi·(LV − z), above it lo·(z − LV). Truncated
subtraction gives the floor's max(·, 0). -/

namespace Witsenhausen.Anchor.Discharge.Steps

open Real Set Fix SideCheck
open Witsenhausen.Anchor.Lateral

/-- Fixed-point stand-ins: `LO`, `HI` exact, `LV ≥ level`, `FU ≥ factor lo`,
`AL ≤ 1 − 0.14/lo`, `BU ≥ 0.055/lo`, `PL ≤ φ(0)`. -/
structure P where
    LO : ℕ
    HI : ℕ
    LV : ℕ
    FU : ℕ
    AL : ℕ
    BU : ℕ
    PL : ℕ

def nmul (a b : ℕ) : ℕ := Nat.div (Nat.mul a b) N1
def ndiv (a b : ℕ) : ℕ := Nat.div (Nat.mul a N1) b

/-- i/512 at scale 2⁴⁰. -/
def nedge (i : ℕ) : ℕ := Nat.mul i 2147483648

/-- exp(−o), rounded up. -/
def expNegUp : ℕ → ℕ
    | 0 => N1
    | k + 1 => cdiv (Nat.mul N1 N1) (max 1 (nexpPosDn (k + 1)))

/-- An upper bound on exp(−odds i). -/
def nexpOdds (p : P) (i : ℕ) : ℕ :=
    if p.LV ≤ nedge i then expNegUp (nmul p.LO (Nat.sub (nedge i) p.LV))
    else nexpPosUp (cdiv (Nat.mul p.HI (Nat.sub p.LV (nedge i))) N1)

def nfloor (p : P) (i : ℕ) : ℕ :=
    Nat.sub (ndiv p.AL (Nat.add N1 (nexpOdds p i))) p.BU

/-- φ((i+1)/512): the exponent (i+1)²/2¹⁹ is exact at scale 2⁴⁰. -/
def nphi (p : P) (i : ℕ) : ℕ :=
    nmul p.PL (Nat.div (Nat.mul N1 N1)
        (nexpPosUp (Nat.mul (Nat.mul (i + 1) (i + 1)) 2097152)))

def nterm (p : P) (i : ℕ) : ℕ :=
    nmul (nmul (nphi p i) (Nat.sub (nedge i) p.FU)) (nmul (nfloor p i) (nfloor p i))

def nsum (p : P) : ℕ → ℕ → ℕ
    | _, 0 => 0
    | i, n + 1 => Nat.add (nterm p i) (nsum p (i + 1) n)

def check (p : P) (TU first last : ℕ) : Bool :=
    decide (p.LO ≤ p.HI ∧ p.FU ≤ nedge first ∧ 512 * TU < nsum p first (last - first))

/-! ### Soundness -/

theorem val_nat_nonneg (a : ℕ) : 0 ≤ val (a : ℤ) := val_nonneg (Int.natCast_nonneg a)

theorem nmul_cast (a b : ℕ) : ((nmul a b : ℕ) : ℤ) = mulDn a b := by
    show ((a * b / N1 : ℕ) : ℤ) = _
    rw [Int.natCast_div, mulDn, one_cast]
    push_cast
    rfl

theorem ndiv_cast (a b : ℕ) : ((ndiv a b : ℕ) : ℤ) = divDn a b := by
    show ((a * N1 / b : ℕ) : ℤ) = _
    rw [Int.natCast_div, divDn, one_cast]
    push_cast
    rfl

theorem val_nmul_le (a b : ℕ) : val (nmul a b : ℤ) ≤ val (a : ℤ) * val (b : ℤ) := by
    rw [nmul_cast]
    exact mulDn_le _ _

theorem val_ndiv_le (a : ℕ) {b : ℕ} (hb : 0 < b) :
        val (ndiv a b : ℤ) ≤ val (a : ℤ) / val (b : ℤ) := by
    rw [ndiv_cast]
    exact divDn_le _ (by exact_mod_cast hb)

theorem val_N1 : val (N1 : ℤ) = 1 := by rw [← one_cast, val_one]

theorem val_nedge (i : ℕ) : val (nedge i : ℤ) = Lateral.Budget.Window.edge i := by
    show val ((i * 2147483648 : ℕ) : ℤ) = _
    unfold val Lateral.Budget.Window.edge
    push_cast
    ring

theorem nedge_mono {i j : ℕ} (h : i ≤ j) : nedge i ≤ nedge j :=
    Nat.mul_le_mul_right _ h

theorem le_val_cdiv (x : ℕ) : val (x : ℤ) / 2 ^ 40 ≤ val (cdiv x N1 : ℤ) := by
    rw [← cdiv_cast x (by norm_num [N1]), ← one_cast]
    have := le_val_ediv_up (x : ℤ) Fix.one_pos
    rwa [one_eq] at this

theorem exp_le_expNegUp (o : ℕ) : exp (-val (o : ℤ)) ≤ val (expNegUp o : ℤ) := by
    cases o with
    | zero => simp [expNegUp, val_N1]
    | succ k =>
        have h := le_expUpN (Int.negSucc k)
        have e : val (Int.negSucc k) = -val (((k + 1 : ℕ)) : ℤ) := by
            rw [show Int.negSucc k = -(((k + 1 : ℕ)) : ℤ) from rfl, val_neg]
        rw [e] at h
        exact h

theorem exp_le_nexpPosUp (m : ℕ) : exp (val (m : ℤ)) ≤ val (nexpPosUp m : ℤ) :=
    le_expUpN (m : ℤ)

/-- The real hypotheses tying a window to its fixed-point stand-ins. -/
structure Fits (s : Lateral.Budget.Window) (p : P) : Prop where
    lo : s.lo = val (p.LO : ℤ)
    hi : s.hi = val (p.HI : ℤ)
    level : s.level ≤ val (p.LV : ℤ)
    factor : factor s.lo ≤ val (p.FU : ℤ)
    A : val (p.AL : ℤ) ≤ 1 - 0.14 / s.lo
    B : 0.055 / s.lo ≤ val (p.BU : ℤ)
    phi : val (p.PL : ℤ) ≤ phi 0

theorem exp_odds_le {s : Lateral.Budget.Window} {p : P} (h : Fits s p) (hLH : p.LO ≤ p.HI)
        (i : ℕ) : exp (-s.odds i) ≤ val (nexpOdds p i : ℤ) := by
    have lo0 : 0 ≤ s.lo := h.lo ▸ val_nat_nonneg _
    have hl : s.lo ≤ s.hi := by rw [h.lo, h.hi]; exact val_le (by exact_mod_cast hLH)
    have ev := val_nedge i
    unfold nexpOdds Lateral.Budget.Window.odds
    split_ifs with c
    · have d : val ((Nat.sub (nedge i) p.LV : ℕ) : ℤ) = Lateral.Budget.Window.edge i - val (p.LV : ℤ) := by
          rw [show Nat.sub (nedge i) p.LV = nedge i - p.LV from rfl, Nat.cast_sub c, val_sub, ev]
      have d0 : 0 ≤ Lateral.Budget.Window.edge i - val (p.LV : ℤ) := d ▸ val_nat_nonneg _
      have o := val_nmul_le p.LO (Nat.sub (nedge i) p.LV)
      rw [d, ← h.lo] at o
      refine (exp_le_exp.mpr ?_).trans (exp_le_expNegUp _)
      refine neg_le_neg (o.trans (le_min ?_ ?_))
      · exact mul_le_mul_of_nonneg_left (by linarith [h.level]) lo0
      · calc s.lo * (Lateral.Budget.Window.edge i - val (p.LV : ℤ))
                ≤ s.hi * (Lateral.Budget.Window.edge i - val (p.LV : ℤ)) :=
                    mul_le_mul_of_nonneg_right hl d0
            _ ≤ s.hi * (Lateral.Budget.Window.edge i - s.level) :=
                    mul_le_mul_of_nonneg_left (by linarith [h.level]) (lo0.trans hl)
    · have c' : nedge i ≤ p.LV := (not_le.mp c).le
      have d : val ((Nat.sub p.LV (nedge i) : ℕ) : ℤ) = val (p.LV : ℤ) - Lateral.Budget.Window.edge i := by
          rw [show Nat.sub p.LV (nedge i) = p.LV - nedge i from rfl, Nat.cast_sub c', val_sub, ev]
      have d0 : 0 ≤ val (p.LV : ℤ) - Lateral.Budget.Window.edge i := d ▸ val_nat_nonneg _
      have m := le_val_cdiv (Nat.mul p.HI (Nat.sub p.LV (nedge i)))
      have vm : val ((Nat.mul p.HI (Nat.sub p.LV (nedge i)) : ℕ) : ℤ) / 2 ^ 40 =
              s.hi * (val (p.LV : ℤ) - Lateral.Budget.Window.edge i) := by
          rw [h.hi, ← d, show Nat.mul p.HI (Nat.sub p.LV (nedge i)) =
              p.HI * Nat.sub p.LV (nedge i) from rfl]
          unfold val
          push_cast
          ring
      rw [vm] at m
      refine (exp_le_exp.mpr ?_).trans (exp_le_nexpPosUp _)
      refine le_trans ?_ m
      have k : -(s.hi * (val (p.LV : ℤ) - Lateral.Budget.Window.edge i)) ≤ s.odds i := by
          unfold Lateral.Budget.Window.odds
          refine le_min ?_ ?_
          · calc -(s.hi * (val (p.LV : ℤ) - Lateral.Budget.Window.edge i))
                    ≤ -(s.lo * (val (p.LV : ℤ) - Lateral.Budget.Window.edge i)) :=
                        neg_le_neg (mul_le_mul_of_nonneg_right hl d0)
                _ ≤ s.lo * (Lateral.Budget.Window.edge i - s.level) := by
                        nlinarith [h.level]
          · nlinarith [h.level, lo0.trans hl]
      unfold Lateral.Budget.Window.odds at k
      linarith

theorem floor_le {s : Lateral.Budget.Window} {p : P} (h : Fits s p) (hLH : p.LO ≤ p.HI)
        (i : ℕ) : val (nfloor p i : ℤ) ≤ s.floor i := by
    have he := exp_odds_le h hLH i
    have q : 0 < 1 + exp (-s.odds i) := by positivity
    have pos : 0 < Nat.add N1 (nexpOdds p i) := Nat.add_pos_left (by norm_num [N1]) _
    have x := val_ndiv_le p.AL pos
    have vd : val ((Nat.add N1 (nexpOdds p i) : ℕ) : ℤ) = 1 + val (nexpOdds p i : ℤ) := by
        rw [show Nat.add N1 (nexpOdds p i) = N1 + nexpOdds p i from rfl]
        push_cast
        rw [val_add, val_N1]
    rw [vd] at x
    have y : val (ndiv p.AL (Nat.add N1 (nexpOdds p i)) : ℤ) ≤ (1 - 0.14 / s.lo) / (1 + exp (-s.odds i)) :=
        x.trans ((div_le_div_of_nonneg_left (val_nat_nonneg _) q (by linarith)).trans
            (div_le_div_of_nonneg_right h.A q.le))
    unfold nfloor Lateral.Budget.Window.floor
    rw [show ∀ a b : ℕ, Nat.sub a b = a - b from fun _ _ => rfl]
    rcases le_total p.BU (ndiv p.AL (Nat.add N1 (nexpOdds p i))) with c | c
    · rw [Nat.cast_sub c, val_sub]
      exact le_max_of_le_left (sub_le_sub y h.B)
    · rw [Nat.sub_eq_zero_of_le c]
      simp

theorem nphi_le (p : P) (hp : val (p.PL : ℤ) ≤ phi 0) (i : ℕ) :
        val (nphi p i : ℤ) ≤ phi (Lateral.Budget.Window.edge (i + 1)) := by
    obtain ⟨k, hk⟩ : ∃ k, Nat.mul (Nat.mul (i + 1) (i + 1)) 2097152 = k + 1 :=
        ⟨_, (Nat.succ_pred_eq_of_pos (by positivity : 0 < (i + 1) * (i + 1) * 2097152)).symm⟩
    unfold nphi
    rw [hk]
    refine (val_nmul_le _ _).trans ?_
    have e := expDnN_le (Int.negSucc k)
    have v : val (Int.negSucc k) = -(Lateral.Budget.Window.edge (i + 1) ^ 2 / 2) := by
        rw [show Int.negSucc k = -(((k + 1 : ℕ)) : ℤ) from rfl, ← hk, val_neg]
        show -val (((i + 1) * (i + 1) * 2097152 : ℕ) : ℤ) = _
        unfold val Lateral.Budget.Window.edge
        push_cast
        ring
    rw [v] at e
    rw [phi_exp]
    exact mul_le_mul hp e (val_nat_nonneg _) (phi_pos 0).le

theorem term_le {s : Lateral.Budget.Window} {p : P} (h : Fits s p) (hLH : p.LO ≤ p.HI) {i : ℕ}
        (hE : p.FU ≤ nedge i) : val (nterm p i : ℤ) ≤ s.bar i := by
    unfold nterm Lateral.Budget.Window.bar
    have hf := floor_le h hLH i
    have f0 := val_nat_nonneg (nfloor p i)
    have hg : val ((Nat.sub (nedge i) p.FU : ℕ) : ℤ) ≤ Lateral.Budget.Window.edge i - factor s.lo := by
        rw [show Nat.sub (nedge i) p.FU = nedge i - p.FU from rfl, Nat.cast_sub hE, val_sub,
            val_nedge]
        linarith [h.factor]
    have g0 := val_nat_nonneg (Nat.sub (nedge i) p.FU)
    have ff : val (nmul (nfloor p i) (nfloor p i) : ℤ) ≤ s.floor i ^ 2 :=
        (val_nmul_le _ _).trans (by rw [sq]; exact mul_le_mul hf hf f0 (f0.trans hf))
    have pg : val (nmul (nphi p i) (Nat.sub (nedge i) p.FU) : ℤ) ≤
            phi (Lateral.Budget.Window.edge (i + 1)) * (Lateral.Budget.Window.edge i - factor s.lo) :=
        (val_nmul_le _ _).trans (mul_le_mul (nphi_le p h.phi i) hg g0 (phi_pos _).le)
    refine (val_nmul_le _ _).trans (mul_le_mul pg ff (val_nat_nonneg _)
        (mul_nonneg (phi_pos _).le (by linarith)))

theorem nsum_le {s : Lateral.Budget.Window} {p : P} (h : Fits s p) (hLH : p.LO ≤ p.HI) :
        ∀ (n i : ℕ), p.FU ≤ nedge i →
            val (nsum p i n : ℤ) ≤ ∑ k ∈ Finset.range n, s.bar (i + k)
    | 0, i, _ => by simp [nsum]
    | n + 1, i, hE => by
        have r := nsum_le h hLH n (i + 1) (hE.trans (nedge_mono (Nat.le_succ i)))
        have t := term_le h hLH hE
        rw [nsum, show ∀ a b : ℕ, Nat.add a b = a + b from fun _ _ => rfl]
        push_cast
        rw [val_add, Finset.sum_range_succ', add_zero,
            Finset.sum_congr rfl (fun k _ => by rw [← add_assoc, add_right_comm])]
        linarith

theorem test_of {s : Lateral.Budget.Window} {p : P} {TU : ℕ} (h : Fits s p)
        (hT : s.target ≤ val (TU : ℤ)) (hc : check p TU s.first s.last = true) : s.Test := by
    unfold check at hc
    simp only [decide_eq_true_eq] at hc
    obtain ⟨hLH, hE, hS⟩ := hc
    unfold Lateral.Budget.Window.Test
    rw [Finset.sum_Ico_eq_sum_range]
    have h1 := nsum_le h hLH (s.last - s.first) s.first hE
    have h2 : val ((512 * TU : ℕ) : ℤ) < val (nsum p s.first (s.last - s.first) : ℤ) :=
        val_lt (by exact_mod_cast hS)
    have e : val ((512 * TU : ℕ) : ℤ) = 512 * val (TU : ℤ) := by
        unfold val; push_cast; ring
    rw [lt_div_iff₀ (by norm_num)]
    linarith

/-- `target` from an upper bound `F` on the factor and `S` on the square root. -/
theorem target_le_of {s : Lateral.Budget.Window} {F S T : ℝ} (hlo : 0 < s.lo) (hF : factor s.lo ≤ F)
        (hS0 : 0 ≤ S) (hS : 0.1 * (s.lo * s.rate) + 0.04 ≤ S ^ 2)
        (hT : 0.08 * s.rate / s.lo + (0.021002 + F * (0.0053 * S)) / s.lo ^ 2 ≤ T) :
        s.target ≤ T := by
    unfold Lateral.Budget.Window.target
    have f0 := (factor_bounds s.lo).1.le
    have q : Real.sqrt (0.1 * (s.lo * s.rate) + 0.04) ≤ S := by
        rw [← Real.sqrt_sq hS0]
        exact Real.sqrt_le_sqrt hS
    have m : factor s.lo * (0.0053 * Real.sqrt (0.1 * (s.lo * s.rate) + 0.04)) ≤
            F * (0.0053 * S) :=
        mul_le_mul hF (by linarith) (by positivity) (f0.trans hF)
    have l2 : 0 < s.lo ^ 2 := by positivity
    have := div_le_div_of_nonneg_right (add_le_add_left m 0.021002) l2.le
    linarith

end Witsenhausen.Anchor.Discharge.Steps

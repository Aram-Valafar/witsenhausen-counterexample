import Discharge.ShapeCert.Trials.Packets

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

namespace Recurrence

/-- The rounded columns retain the multiplication rule up to a
single weighted floor error. -/
private theorem shift {v a b : ℕ} (hb : 0 < b) (ha : a ≤ 81920) (hl : b ≤ 81920) :
        |(a : ℤ) * shorten v - b * (shorten (v * a / b) : ℤ)| ≤ 81920 := by
    let m := 2 ^ 104
    let n := shorten v
    let k := shorten (v * a / b)
    have mp : 0 < m := by unfold m; positivity
    have in1 : n * m ≤ v := Nat.div_mul_le_self _ _
    have in2 : v < (n + 1) * m := (Nat.div_lt_iff_lt_mul mp).mp (Nat.lt_succ_self _)
    have eq : k = v * a / (b * m) := Nat.div_div_eq_div_mul _ _ _
    have out1 : k * (b * m) ≤ v * a := eq ▸ Nat.div_mul_le_self _ _
    have out2 : v * a < (k + 1) * (b * m) := by
        rw [eq]
        exact (Nat.div_lt_iff_lt_mul (mul_pos hb mp)).mp (Nat.lt_succ_self _)
    have u : k * b ≤ n * a + a := by
        apply le_of_mul_le_mul_right _ mp
        calc
            _ = k * (b * m) := by ring
            _ ≤ v * a := out1
            _ ≤ (n + 1) * m * a := Nat.mul_le_mul_right a in2.le
            _ = _ := by ring
    have w : n * a < k * b + b := by
        apply lt_of_mul_lt_mul_right _ (Nat.zero_le m)
        calc
            _ = n * m * a := by ring
            _ ≤ v * a := Nat.mul_le_mul_right a in1
            _ < (k + 1) * (b * m) := out2
            _ = _ := by ring
    rw [abs_le, mul_comm (a : ℤ), mul_comm (b : ℤ)]
    change -(81920 : ℤ) ≤ (n : ℤ) * a - k * b ∧ (n : ℤ) * a - k * b ≤ 81920
    have l : (k : ℤ) * b ≤ (n : ℤ) * a + a := by exact_mod_cast u
    have r : (n : ℤ) * a ≤ (k : ℤ) * b + b := by exact_mod_cast w.le
    omega

private theorem signed {i : ℤ} {a b d : ℕ}
        (h : |(i.natAbs : ℤ) * a - d * (b : ℤ)| ≤ 81920) (k : Fin 55) :
        |i * (signCode i k.castSucc * a) - d * (signCode i k.succ * b)| ≤ 81920 := by
    by_cases t : i < 0
    · rw [Int.natCast_natAbs, abs_of_neg t] at h
      simp only [signCode, if_pos t, Fin.coe_castSucc, Fin.val_succ, pow_succ]
      rw [show i * ((-1 : ℤ) ^ k.val * a) - d * ((-1 : ℤ) ^ k.val * -1 * b) =
          (-1 : ℤ) ^ (k.val + 1) * (-i * a - d * b) by ring,
          abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]
      exact h
    rw [Int.natCast_natAbs, abs_of_nonneg (not_lt.mp t)] at h
    simpa only [signCode, if_neg t, one_mul] using h

theorem atom {i : ℤ} (hi : i.natAbs ≤ 15000) (k : Fin 55) :
        |i * atomCode i k.castSucc - 20480 * atomCode i k.succ| ≤ 81920 := by
    have step : atomColumn i.natAbs k.succ.val =
            atomColumn i.natAbs k.val * i.natAbs / 20480 := by
        rw [atomColumn, Fin.val_succ, column, ← mul_assoc, mul_right_comm,
            show 81920 = 20480 * (4 : ℕ) by decide]
        exact Nat.mul_div_mul_right _ _ (by decide)
    have b := signed (i := i)
        (shift (v := atomColumn i.natAbs k.val) (by decide : 0 < 20480)
            (by omega : i.natAbs ≤ 81920) (by decide)) k
    rw [← step] at b
    exact b

theorem site {i : ℤ} (hi : i.natAbs ≤ 1100) (k : Fin 55) :
        |i * siteCode i k.castSucc - 160 * (k.val + 1 : ℤ) * siteCode i k.succ| ≤ 81920 := by
    have b := signed (i := i)
        (shift (v := siteColumn i.natAbs k.val) (by positivity : 0 < 160 * (k.val + 1))
            (by omega : i.natAbs ≤ 81920) (by omega)) k
    push_cast at b
    exact b

def endColumn (i : ℕ) := Nat.beq (shorten (siteColumn i 35)) 0

set_option maxHeartbeats 3000000 in
private theorem tailCheck (k : Fin 35) : Gauss.checkBlock endColumn 5 (k.val * 32) = true := by
    fin_cases k <;> decide +kernel

private theorem tail {n : ℕ} (hn : n ≤ 1100) (k : ℕ) (hk : 35 ≤ k) :
        shorten (siteColumn n k) = 0 := by
    induction k, hk using Nat.le_induction with
    | base =>
        let s : Fin 35 := ⟨n / 32, by omega⟩
        apply Nat.eq_of_beq_eq_true
        apply Gauss.block_ok (tailCheck s)
        · change n / 32 * 32 ≤ n
          omega
        change n < n / 32 * 32 + 2 ^ 5
        omega
    | succ k hk ih =>
        have h : siteColumn n (k+1) ≤ siteColumn n k := by
            rw [siteColumn, column]
            apply Nat.div_le_of_le_mul
            rw [mul_comm (160 * _)]
            exact Nat.mul_le_mul_left _ (by omega)
        exact Nat.eq_zero_of_le_zero ((Nat.div_le_div_right h).trans ih.le)

theorem vanishes {n : ℤ} (hn : n.natAbs ≤ 1100) {k : Degree} (hk : 35 ≤ k.val) :
        siteCode n k = 0 := by
    rw [siteCode, tail hn _ hk, Nat.cast_zero, mul_zero]

end Recurrence

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed
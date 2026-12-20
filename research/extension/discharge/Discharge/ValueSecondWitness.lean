import Discharge.Series
import Discharge.ScalarIntegrals

/-! Shared fees and Gram upper bounds for the fifteen-band trial. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondWitness

open Frozen Set MeasureTheory
noncomputable section

def root : Fin 7 → ℝ :=
    ![1.98637, 4.87513, 31.9035, 657.982, 54505, 24605000, 81000000000]

def residual : Fin 15 → ℝ :=
    fun i => ![1000, 740, 250, 50, 5, 5, 5, 5, 350, 150, 25, 2, 1, 1, 1] i / 10^30

def cutIndex (k : Fin 7) : Fin 15 := finSumFinEquiv (Sum.inr k : Slot 7 ⊕ Fin 7)

def t : Fees 7 where
    G := ![1.4e-27, 1.4e-27, 1.4e-27, 2e-27, 3e-27, 3e-27, 3e-27, 3e-27]
    H k := residual (cutIndex k) * root k
    c k := root k ^ 2
    debit i := residual (Fin.castAdd 7 i)

theorem gradient : ∀ i, 0 ≤ t.G i := by
    intro i
    fin_cases i <;> norm_num [t, Matrix.cons_val]

private theorem root_pos (k) : 0 < root k := by
    fin_cases k <;> norm_num [root, Matrix.cons_val]

theorem slopes : ∀ k, 0 < t.c k := fun k => pow_pos (root_pos k) _

private theorem sqrt_price (k) : Real.sqrt (t.c k) = root k :=
    Real.sqrt_sq (root_pos k).le

private theorem linear_eq : t.linear = residual := by
    have h (k) : t.H k / Real.sqrt (t.c k) = residual (cutIndex k) := by
        rw [sqrt_price]
        exact mul_div_cancel_right₀ _ (root_pos k).ne'
    unfold Fees.linear
    simp only [h]
    funext i
    fin_cases i <;> rfl

def gramUnits : Fin 15 → Fin 15 → ℕ :=
    ![![173540, 93390, 1200, 1200, 1200, 1200, 1200, 1200, 90920, 11500, 1200, 1200, 1200, 1200, 1200],
      ![93390, 9355290, 270060, 1200, 1200, 1200, 1200, 1200, 1271710, 831700, 15850, 1200, 1200, 1200, 1200],
      ![1200, 270060, 9110270, 151420, 1200, 1200, 1200, 1200, 69800, 1218730, 486980, 4270, 1200, 1200, 1200],
      ![1200, 1200, 151420, 8844490, 63710, 1200, 1200, 1200, 1200, 49000, 1220610, 211780, 1550, 1200, 1200],
      ![1200, 1200, 1200, 63710, 8590460, 20920, 1200, 1200, 1200, 1200, 23820, 1240100, 67080, 1230, 1200],
      ![1200, 1200, 1200, 1200, 20920, 8670170, 5960, 1200, 1200, 1200, 1200, 8770, 1305400, 16230, 1210],
      ![1200, 1200, 1200, 1200, 1200, 5960, 8894140, 2180, 1200, 1200, 1200, 1200, 2970, 1448340, 4030],
      ![1200, 1200, 1200, 1200, 1200, 1200, 2180, 9244980, 1200, 1200, 1200, 1200, 1200, 1550, 2202710],
      ![90920, 1271710, 69800, 1200, 1200, 1200, 1200, 1200, 463860, 150620, 4790, 1200, 1200, 1200, 1200],
      ![11500, 831700, 1218730, 49000, 1200, 1200, 1200, 1200, 150620, 465630, 92870, 2150, 1200, 1200, 1200],
      ![1200, 15850, 486980, 1220610, 23820, 1200, 1200, 1200, 4790, 92870, 558550, 43670, 1330, 1200, 1200],
      ![1200, 1200, 4270, 211780, 1240100, 8770, 1200, 1200, 1200, 2150, 43670, 705450, 15000, 1210, 1200],
      ![1200, 1200, 1200, 1550, 67080, 1305400, 2970, 1200, 1200, 1200, 1330, 15000, 872010, 4330, 1210],
      ![1200, 1200, 1200, 1200, 1230, 16230, 1448340, 1550, 1200, 1200, 1200, 1210, 4330, 1076860, 1820],
      ![1200, 1200, 1200, 1200, 1200, 1210, 4030, 2202710, 1200, 1200, 1200, 1200, 1210, 1820, 2038860]]

def N : Gram 15 := fun i k => gramUnits i k / (10^7 : ℝ)


private def weight : Fin 15 → ℕ :=
    ![358178, 21545959, 15397552, 4215730, 559006, 223739, 288395, 3397108,
      3126686, 3991625, 1445339, 204239, 57606, 68975, 971531]

private def spare : Fin 15 → ℕ :=
    ![319692, 10991, 9402, 11032, 29361, 62869, 50342, 10679,
      22031, 13764, 17032, 66733, 217040, 182432, 19454]

set_option maxHeartbeats 3000000 in
private theorem weight_test : ∀ i, 0 < weight i ∧ 8740 < spare i ∧
        (∑ k, gramUnits i k * weight k) + 10 * spare i * weight i ≤ 10^7 * weight i := by
    decide +kernel

private def energyWeights : Frozen.Weights N 0.00874 where
    w i := weight i
    c i := 1 - spare i / (10^6 : ℝ)
    positive i := Nat.cast_pos.mpr (weight_test i).1
    spare i := by
        rw [sub_sub_cancel]
        have h : (8740 : ℝ) < spare i := by exact_mod_cast (weight_test i).2.1
        linarith
    test i := by
        have z := Nat.cast_le (α := ℝ) |>.mpr (weight_test i).2.2
        push_cast at z
        simp only [N, div_mul_eq_mul_div, ← Finset.sum_div]
        linarith only [z]

theorem rows : ∃ w : Frozen.Weights N 0.00874, 2 * allowance t.linear w.c < 1.80e-52 := by
    refine ⟨energyWeights, ?_⟩
    rw [linear_eq]
    norm_num [allowance, Fin.sum_univ_succ, energyWeights, spare, residual, Matrix.cons_val]

private theorem scale_lt_155 : (ScalarIntegrals.Fixed.scale : ℝ) ≤ (10 : ℝ)^155 := by
    have h : ScalarIntegrals.Fixed.scale ≤ 10^155 := by decide +kernel
    exact_mod_cast h

private theorem exp_hi_of {a b hi d : ℕ} {x : ℝ} (hb : 0 < b)
        (heq : (a : ℝ) / b = x)
        (hk : 10^d * ScalarIntegrals.Fixed.decay a b + 10^d * 10^21 ≤
            hi * ScalarIntegrals.Fixed.scale) :
        Real.exp (-x) ≤ (hi / 10^d : ℝ) := by
    have h := (ScalarIntegrals.Fixed.decay_spec a hb).2
    rw [heq, ScalarIntegrals.Fixed.value] at h
    have kr : (10 : ℝ)^d * (ScalarIntegrals.Fixed.decay a b : ℝ) + (10 : ℝ)^d * (10 : ℝ)^21 ≤
            (hi : ℝ) * ScalarIntegrals.Fixed.scale := by exact_mod_cast hk
    have hs := ScalarIntegrals.Fixed.sreal
    have hsc := scale_lt_155
    generalize (ScalarIntegrals.Fixed.scale : ℝ) = sc at h kr hs hsc
    generalize (ScalarIntegrals.Fixed.decay a b : ℝ) = dec at h kr
    have h10 : (0 : ℝ) < (10 : ℝ)^d := by positivity
    have h2 : (1e-134 : ℝ) * sc ≤ (10 : ℝ)^21 := by linarith
    have hv : dec / sc + 1e-134 ≤ (hi : ℝ) / (10 : ℝ)^d := by
        rw [← le_sub_iff_add_le, div_le_iff₀ hs, sub_mul, div_mul_eq_mul_div,
            le_sub_iff_add_le, le_div_iff₀ h10]
        have h3 := mul_le_mul_of_nonneg_left h2 h10.le
        linarith only [kr, h3]
    linarith [(abs_le.mp h).1, hv]

private theorem exp_l2_hi : Real.exp (-(((24909/12500 : ℝ)^2) / 2)) ≤ (1373165411165370 / 10^16 : ℝ) :=
    exp_hi_of (a := 620458281) (b := 312500000) (hi := 1373165411165370) (d := 16) (by decide)
        (by push_cast; norm_num) (by decide +kernel)

private theorem exp_l3_hi : Real.exp (-(((1687231/500000 : ℝ)^2) / 2)) ≤ (3367795527787066 / 10^18 : ℝ) :=
    exp_hi_of (a := 2846748447361) (b := 500000000000) (hi := 3367795527787066) (d := 18) (by decide)
        (by push_cast; norm_num) (by decide +kernel)

private theorem exp_l4_hi : Real.exp (-(((2416883/500000 : ℝ)^2) / 2)) ≤ (843899888951583 / 10^20 : ℝ) :=
    exp_hi_of (a := 5841323435689) (b := 500000000000) (hi := 843899888951583) (d := 20) (by decide)
        (by push_cast; norm_num) (by decide +kernel)


private theorem mills {x E U : ℝ} (hx : 0 < x)
        (he : Real.exp (-(x^2/2)) ≤ E) (hu : 0.398942281 * E / x ≤ U) : Q x ≤ U :=
    Q_le_of (N := [1]) (D := [0, 1]) (R := []) (c := 1) hx (by norm_num)
        (by norm_num) (by norm_num) (by simpa [pe] using hx)
        (fun z => by simp [pe]) (fun z => by simp [pe, pd, padd]; ring)
        (by norm_num) he (by simpa [pe] using hu)

private theorem first_tail : Q (3.29 / 5) ≤ 0.27 := by
    refine Q_le_series (S := [0, 1, 0, 1/3, 0, 1/15]) (c := 1/15) (m := 6)
        (E := 0.78) (by norm_num) (by norm_num) (by norm_num [pe])
        (fun x => by simp only [pe, pd, padd]; ring) (by norm_num [pe])
        ?_ (by norm_num) (by norm_num [pe])
    linarith [Real.add_one_le_exp (-((3.29 / 5)^2 / 2))]

set_option maxHeartbeats 1200000 in
theorem charge (X : Layout 7) (ha : wider.accepts X) (_ : valid X.cuts large.R)
        (i : Slot 7) : t.G i * Real.sqrt (source.real (part X.cuts large.R i)) ≤ t.debit i := by
    have step (j : Slot 7) {g d cap a : ℝ} (hg : 0 < g) (hd : 0 ≤ d)
            (hc : g^2 * cap ≤ d^2) (ha : a ≤ start X.cuts j) (hq : Q (a / 5) ≤ cap) :
            g * Real.sqrt (source.real (part X.cuts large.R j)) ≤ d := by
        have hm : source.real (part X.cuts large.R j) ≤ Q (a / 5) := by
            rw [← source_Ioi]
            exact measureReal_mono (fun x hx => ha.trans_lt hx.1)
        rw [mul_comm, ← le_div_iff₀ hg, Real.sqrt_le_left (div_nonneg hd hg.le),
            div_pow, le_div_iff₀ (pow_pos hg 2), mul_comm]
        exact (mul_le_mul_of_nonneg_left (hm.trans hq) (sq_nonneg g)).trans hc
    have q2 : Q (9.96360 / 5) ≤ 0.03 := by
        rw [show (9.96360 : ℝ) / 5 = 24909 / 12500 by norm_num]
        exact mills (by norm_num) exp_l2_hi (by norm_num)
    have q3 : Q (16.87231 / 5) ≤ 0.0005 := by
        rw [show (16.87231 : ℝ) / 5 = 1687231 / 500000 by norm_num]
        exact mills (by norm_num) exp_l3_hi (by norm_num)
    have q4 : Q (24.16883 / 5) ≤ 1e-6 := by
        rw [show (24.16883 : ℝ) / 5 = 2416883 / 500000 by norm_num]
        exact mills (by norm_num) exp_l4_hi (by norm_num)
    fin_cases i
    · change (1.4e-27 : ℝ) * Real.sqrt (source.real (part X.cuts large.R 0)) ≤ 1000 / 10^30
      exact step 0 (cap := 1/2) (a := 0) (by norm_num) (by norm_num) (by norm_num)
          (by simp [start]) (by norm_num [Q_zero])
    · change (1.4e-27 : ℝ) * Real.sqrt (source.real (part X.cuts large.R 1)) ≤ 740 / 10^30
      refine step 1 (by norm_num) (by norm_num) (by norm_num) ?_ first_tail
      have h : 3.294624623518283 - 1e-7 ≤ X.cuts 0 := (ha.1 0).1
      change _ ≤ X.cuts 0
      linarith only [h]
    · change (1.4e-27 : ℝ) * Real.sqrt (source.real (part X.cuts large.R 2)) ≤ 250 / 10^30
      refine step 2 (by norm_num) (by norm_num) (by norm_num) ?_ q2
      have h : 9.963610305449927 - 1e-7 ≤ X.cuts 1 := (ha.1 1).1
      change _ ≤ X.cuts 1
      linarith only [h]
    · change (2e-27 : ℝ) * Real.sqrt (source.real (part X.cuts large.R 3)) ≤ 50 / 10^30
      refine step 3 (by norm_num) (by norm_num) (by norm_num) ?_ q3
      have h : 16.872317120805644 - 1e-7 ≤ X.cuts 2 := (ha.1 2).1
      change _ ≤ X.cuts 2
      linarith only [h]
    · change (3e-27 : ℝ) * Real.sqrt (source.real (part X.cuts large.R 4)) ≤ 5 / 10^30
      refine step 4 (by norm_num) (by norm_num) (by norm_num) ?_ q4
      have h : 24.168841239096252 - 1e-7 ≤ X.cuts 3 := (ha.1 3).1
      change _ ≤ X.cuts 3
      linarith only [h]
    · change (3e-27 : ℝ) * Real.sqrt (source.real (part X.cuts large.R 5)) ≤ 5 / 10^30
      refine step 5 (by norm_num) (by norm_num) (by norm_num) ?_ q4
      have h : 31.972097192235628 - 0.00004 ≤ X.cuts 4 := (ha.1 4).1
      change _ ≤ X.cuts 4
      linarith only [h]
    · change (3e-27 : ℝ) * Real.sqrt (source.real (part X.cuts large.R 6)) ≤ 5 / 10^30
      refine step 6 (by norm_num) (by norm_num) (by norm_num) ?_ q4
      have h : 40.36884 ≤ X.cuts 5 := (ha.1 5).1
      change _ ≤ X.cuts 5
      linarith only [h]
    · change (3e-27 : ℝ) * Real.sqrt (source.real (part X.cuts large.R 7)) ≤ 5 / 10^30
      refine step 7 (by norm_num) (by norm_num) (by norm_num) ?_ q4
      have h : 49.353 ≤ X.cuts 6 := (ha.1 6).1
      change _ ≤ X.cuts 6
      linarith only [h]

theorem second_gradient (X : Layout 7) (_ : wider.accepts X) (_ : valid X.cuts large.R) :
        ∀ i, 0 ≤ t.G i := gradient

theorem second_slopes (X : Layout 7) (_ : wider.accepts X) (_ : valid X.cuts large.R) :
        ∀ k, 0 < t.c k := slopes

end

end Witsenhausen.Anchor.Discharge.ValueSecondWitness

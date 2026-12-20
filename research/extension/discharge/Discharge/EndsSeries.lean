import Discharge.EndsBand

/-! Soundness of the `ω`-series of the band integrals and of the bound `amax`. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

open Witsenhausen.Anchor Real MeasureTheory

theorem le_foldl_max (f : ℕ → ℕ) :
        ∀ K k, k < K → f k ≤ (List.range K).foldl (fun m k => max m (f k)) 0
    | 0, k, h => absurd h (Nat.not_lt_zero k)
    | K + 1, k, h => by
        rw [List.range_succ, List.foldl_append]
        simp only [List.foldl_cons, List.foldl_nil]
        rcases Nat.lt_succ_iff_lt_or_eq.mp h with h | h
        · exact (le_foldl_max f K k h).trans (le_max_left _ _)
        · subst h; exact le_max_right _ _

theorem alR_le_amax (i : Fin 6) (cX : ℤ) (hok : ∀ k < 16, (alCell i cX x0T k).ok = true)
        {z u : ℝ} (hz : |z| ≤ G Z0) (hu : |u| ≤ 1) : |alR i cX z u| ≤ G (amax i cX) := by
    rw [abs_le] at hu
    set t := (u + 1) * 8 with ht
    have t0 : 0 ≤ t := by rw [ht]; nlinarith
    have t1 : t ≤ 16 := by rw [ht]; nlinarith
    set k := min ⌊t⌋₊ 15 with hk
    have k16 : k < 16 := by omega
    have a1 : (k : ℝ) ≤ t := le_trans (by exact_mod_cast min_le_left _ _) (Nat.floor_le t0)
    have a2 : t ≤ k + 1 := by
        rcases le_total ⌊t⌋₊ 15 with h | h
        · rw [hk, min_eq_left h]; exact (Nat.lt_floor_add_one t).le
        · rw [hk, min_eq_right h]; norm_num; linarith
    have hv : In uD (u - F (ucOf k)) z := by
        refine ⟨?_, hz⟩
        rw [F_ucOf, show G uD.h = 1 / 16 by simp only [uD, G]; norm_num [Bn], abs_le]
        constructor <;> linarith
    have h := rng_le (has_alCell i cX k) (hok k k16) hv
    simp only [add_sub_cancel] at h
    exact h.trans (G_mono (le_foldl_max (fun k => rng uD (alCell i cX x0T k)) 16 k k16))

theorem rexp_bound {y : ℝ} (hy : |y| ≤ 25 / 2) :
        |exp y - ∑ m ∈ Finset.range 24, y ^ m / (m.factorial : ℝ)| ≤
            |y| ^ 24 / (Nat.factorial 24 : ℝ) * 2 := by
    have h := Complex.exp_bound' (x := (y : ℂ)) (n := 24)
        (by rw [Complex.norm_real, Real.norm_eq_abs]; push_cast; linarith)
    have e : Complex.exp (y : ℂ) - ∑ m ∈ Finset.range 24, (y : ℂ) ^ m / (m.factorial : ℂ) =
            ((exp y - ∑ m ∈ Finset.range 24, y ^ m / (m.factorial : ℝ) : ℝ) : ℂ) := by
        push_cast [Complex.ofReal_exp]; rfl
    rw [e, Complex.norm_real, Real.norm_eq_abs, Complex.norm_real, Real.norm_eq_abs] at h
    exact h

theorem has_seriesH {d : Dom} (hd : d.t0 = Z0) {nus : List TM} {nu : ℕ → ℝ → ℝ} (hn : LHas nus nu)
        {X : TM} {xf : ℝ → ℝ → ℝ} (hX : X.Has d xf) (j : ℕ) :
        ∀ n acc (A : ℝ → ℝ → ℝ), acc.Has d A → (seriesH d nus X j n acc).Has d (fun v z =>
            ∑ m ∈ Finset.range n, xf v z ^ m / (m.factorial : ℝ) * nu (m + j) z +
                xf v z ^ n / (n.factorial : ℝ) * A v z)
    | 0, acc, A, h => by simpa [seriesH] using h
    | n + 1, acc, A, h => by
        have h' := has_add (hn d hd (n + j)) (has_mul (has_mul hX h) (has_recip d (Nat.succ_pos n)))
        have ih := has_seriesH hd hn hX j n _ _ h'
        refine has_congr ih fun v z _ => ?_
        simp only [Finset.sum_range_succ, Nat.factorial_succ]
        push_cast
        field_simp
        ring

theorem has_series {d : Dom} {s : ℕ} (hd : d.t0 = Z0) (hh : d.h = Bn / 2 ^ s) {nus : List TM}
        {am : ℕ} {om : ℤ} {j : ℕ} (hj : j ≤ 1) {al E : ℝ → ℝ → ℝ}
        (hn : LHas nus (fun n z => if n < 25 then ∫ u in (-1 : ℝ)..1, E z u * al z u ^ n else 0))
        (hal : ∀ z, |z| ≤ G Z0 → ∀ u, |u| ≤ 1 → |al z u| ≤ G am)
        (habs : ∀ z, |z| ≤ G Z0 → ∫ u in (-1 : ℝ)..1, |E z u| = |∫ u in (-1 : ℝ)..1, E z u|)
        (hc : ∀ z, Continuous (al z) ∧ Continuous (E z)) :
        (series d s nus am om j).Has d
            (fun v z => ∫ u in (-1 : ℝ)..1, E z u * al z u ^ j * exp ((F om + v) * al z u)) := by
    have hacc := has_seriesH hd hn (has_var d om) j (NS - 1) (nus.getD (NS - 1 + j) zeroT) _
        (hn d hd (NS - 1 + j))
    unfold series
    dsimp only
    apply has_widen hacc
    intro hok v z hdv
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hok
    obtain ⟨h1, h2⟩ := hok
    have hz : |z| ≤ G Z0 := hd ▸ hdv.2
    obtain ⟨hca, hcE⟩ := hc z
    set x := F om + v with hx
    set oa := upN (om.natAbs + Bn / 2 ^ s) am
    -- the polynomial part as one integral
    have I (m : ℕ) : IntervalIntegrable (fun u => E z u * al z u ^ m) volume (-1) 1 :=
        (hcE.mul (hca.pow m)).intervalIntegrable _ _
    have hP : ∑ m ∈ Finset.range (NS - 1), x ^ m / (m.factorial : ℝ) *
                (if m + j < 25 then ∫ u in (-1 : ℝ)..1, E z u * al z u ^ (m + j) else 0) +
            x ^ (NS - 1) / ((NS - 1).factorial : ℝ) *
                (if NS - 1 + j < 25 then ∫ u in (-1 : ℝ)..1, E z u * al z u ^ (NS - 1 + j) else 0) =
            ∫ u in (-1 : ℝ)..1, E z u * al z u ^ j *
                ∑ m ∈ Finset.range 24, (x * al z u) ^ m / (m.factorial : ℝ) := by
        rw [show NS - 1 = 23 from rfl, if_pos (by omega)]
        have e1 : ∑ m ∈ Finset.range 23, x ^ m / (m.factorial : ℝ) *
                (if m + j < 25 then ∫ u in (-1 : ℝ)..1, E z u * al z u ^ (m + j) else 0) =
                ∑ m ∈ Finset.range 23, x ^ m / (m.factorial : ℝ) *
                    ∫ u in (-1 : ℝ)..1, E z u * al z u ^ (m + j) :=
            Finset.sum_congr rfl fun m hm => by
                rw [if_pos (by simp only [Finset.mem_range] at hm; omega)]
        rw [e1, ← Finset.sum_range_succ (fun m =>
            x ^ m / (m.factorial : ℝ) * ∫ u in (-1 : ℝ)..1, E z u * al z u ^ (m + j)) 23]
        · rw [show (23 + 1 : ℕ) = 24 from rfl]
          simp_rw [← intervalIntegral.integral_const_mul]
          rw [← intervalIntegral.integral_finset_sum fun m _ => (I (m + j)).const_mul _]
          congr 1; funext u
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun m _ => ?_
          rw [mul_pow, pow_add]; ring
    -- the remainder
    have hxb : |x| ≤ G (om.natAbs + Bn / 2 ^ s) := by
        rw [G_add, hx]
        refine (abs_add_le _ _).trans (add_le_add (le_of_eq (abs_F om)) ?_)
        rw [← hh]; exact hdv.1
    have hoa : G oa ≤ 25 / 2 := by
        have : (2 * oa : ℝ) ≤ 25 * Bn := by exact_mod_cast (show 2 * oa ≤ 25 * Bn from h1)
        unfold G; rw [div_le_iff₀ Bn_pos]; linarith
    have hpt : ∀ u ∈ Set.Icc (-1 : ℝ) 1,
            |E z u * al z u ^ j * exp (x * al z u) - E z u * al z u ^ j *
                ∑ m ∈ Finset.range 24, (x * al z u) ^ m / (m.factorial : ℝ)| ≤
            |E z u| * (G am ^ j * G (rhoN oa)) := by
        intro u hu
        have ha := hal z hz u (abs_le.mpr ⟨hu.1, hu.2⟩)
        have hxa : |x * al z u| ≤ G oa := by
            rw [abs_mul]
            exact (mul_le_mul hxb ha (abs_nonneg _) (G_nonneg _)).trans (G_mul_le _ _)
        have r := rexp_bound (hxa.trans hoa)
        have r2 : |x * al z u| ^ 24 / (Nat.factorial 24 : ℝ) * 2 ≤ G (rhoN oa) := by
            have k := G_cdiv_le (oa ^ NS * 2) (d := Bn ^ (NS - 1) * NS.factorial)
                (Nat.mul_pos (pow_pos Bn_natpos _) (Nat.factorial_pos _))
            have m1 : |x * al z u| ^ 24 / (Nat.factorial 24 : ℝ) * 2 ≤
                    G oa ^ 24 / (Nat.factorial 24 : ℝ) * 2 := by gcongr
            have m2 : G oa ^ 24 / (Nat.factorial 24 : ℝ) * 2 =
                    G (oa ^ NS * 2) / ((Bn ^ (NS - 1) * NS.factorial : ℕ) : ℝ) := by
                have hB' : (Bn : ℝ) ≠ 0 := Bn_pos.ne'
                simp only [G, NS]; push_cast
                rw [div_pow]; field_simp
            exact m1.trans (m2.le.trans k)
        rw [← mul_sub, abs_mul, abs_mul, abs_pow, mul_assoc]
        exact mul_le_mul_of_nonneg_left (mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) ha j)
            (r.trans r2) (abs_nonneg _) (pow_nonneg (G_nonneg _) _)) (abs_nonneg _)
    have hE0 : |∫ u in (-1 : ℝ)..1, E z u| ≤ G (rng d (nus.getD 0 zeroT)) := by
        have := rng_le (hn d hd 0) h2 hdv
        simpa using this
    have hint : IntervalIntegrable (fun u => E z u * al z u ^ j * exp (x * al z u)) volume (-1) 1 := by
        apply Continuous.intervalIntegrable; fun_prop
    have hint2 : IntervalIntegrable (fun u => E z u * al z u ^ j *
            ∑ m ∈ Finset.range 24, (x * al z u) ^ m / (m.factorial : ℝ)) volume (-1) 1 := by
        apply Continuous.intervalIntegrable; fun_prop
    rw [hP, ← intervalIntegral.integral_sub hint hint2]
    refine (intervalIntegral.abs_integral_le_integral_abs (by norm_num)).trans ?_
    refine (intervalIntegral.integral_mono_on (by norm_num) (hint.sub hint2).abs
        ((hcE.abs.mul continuous_const).intervalIntegrable _ _) hpt).trans ?_
    rw [intervalIntegral.integral_mul_const, habs z hz]
    simp only [G, Nat.cast_zero, zero_div, zero_mul, add_zero]
    have hR0 := G_mul_le (rhoN oa) (rng d (nus.getD 0 zeroT))
    have key : |∫ u in (-1 : ℝ)..1, E z u| * (G am ^ j * G (rhoN oa)) ≤
            G am ^ j * G (upN (rhoN oa) (rng d (nus.getD 0 zeroT))) := by
        calc _ = G am ^ j * (G (rhoN oa) * |∫ u in (-1 : ℝ)..1, E z u|) := by ring
            _ ≤ G am ^ j * (G (rhoN oa) * G (rng d (nus.getD 0 zeroT))) :=
                mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hE0 (G_nonneg _))
                    (pow_nonneg (G_nonneg _) _)
            _ ≤ _ := mul_le_mul_of_nonneg_left hR0 (pow_nonneg (G_nonneg _) _)
    refine key.trans ?_
    rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hj with rfl | rfl
    · simp [G]
    · simp only [pow_one, if_neg one_ne_zero]
      have := G_mul_le (upN (rhoN oa) (rng d (nus.getD 0 zeroT))) am
      unfold G at this ⊢; linarith [this]

end Witsenhausen.Anchor.Discharge.EndsTM

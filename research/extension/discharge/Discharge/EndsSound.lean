import Discharge.EndsCalc

/-! Soundness of the model computation in `EndsCalc`: each model encloses
the real quantity it is built for. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

open Witsenhausen.Anchor Real

theorem has_congr {d : Dom} {T : TM} {f g : ℝ → ℝ → ℝ} (h : T.Has d f)
        (e : ∀ v z, In d v z → f v z = g v z) : T.Has d g := by
    intro hok v z hd
    rw [← e v z hd]
    exact h hok v z hd

theorem F_floor_div (a : ℤ) {D : ℕ} (hD : 0 < D) :
        |(a : ℝ) / D - F (a * Bn / (D : ℤ))| ≤ G 1 := by
    have hD' : (0 : ℤ) < D := by exact_mod_cast hD
    have h1 := Int.ediv_mul_le (a * Bn) hD'.ne'
    have h2 := Int.lt_ediv_add_one_mul_self (a * Bn) hD'
    have hB := Bn_pos
    have hDr : (0 : ℝ) < D := by exact_mod_cast hD
    set n := a * Bn / (D : ℤ)
    have k1 : (n : ℝ) * D ≤ a * Bn := by exact_mod_cast h1
    have k2 : (a * Bn : ℝ) < ((n : ℝ) + 1) * D := by exact_mod_cast h2
    have q1 : 0 ≤ (a : ℝ) / D - (n : ℝ) / Bn := by
        rw [div_sub_div _ _ hDr.ne' hB.ne']; apply div_nonneg <;> nlinarith
    have q2 : (a : ℝ) / D - (n : ℝ) / Bn ≤ 1 / Bn := by
        rw [div_sub_div _ _ hDr.ne' hB.ne', div_le_div_iff₀ (by positivity) hB]; nlinarith
    unfold F G
    rw [abs_le]; push_cast; constructor <;> linarith

theorem G_one_le : G 1 = 1 / Bn := by simp [G]

theorem zpow_bound {z : ℝ} (hz : |z| ≤ G Z0) (k : ℕ) : |z ^ (k + 1)| ≤ G Z0 ^ k * |z| := by
    rw [abs_pow, pow_succ]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg z) hz k) (abs_nonneg z)

theorem G_pow_div (a : ℕ) (k : ℕ) (P : ℕ) (hP : 0 < P) :
        (a : ℝ) / P * G Z0 ^ (k + 1) ≤ G (cdivN (a * Z0 ^ (k + 1)) (P * Bn ^ k)) := by
    have h := G_cdiv_le (a * Z0 ^ (k + 1)) (Nat.mul_pos hP (pow_pos Bn_natpos k))
    refine le_trans (le_of_eq ?_) h
    have hB' : (Bn : ℝ) ≠ 0 := Bn_pos.ne'
    unfold G; push_cast; rw [div_pow]; field_simp; ring

/-- `phasePoly c` as a model in `z`. -/
theorem has_zpoly (d : Dom) (hd0 : d.t0 = Z0) (c : Fin 6 → ℤ) :
        (zpoly c).Has d (fun _ z => Reference.phasePoly c z) := by
    intro _ v z hd
    have hz : |z| ≤ G Z0 := hd0 ▸ hd.2
    simp only [zpoly, eval_single, aff, G_add]
    set m0 := c 0 - c 2 + c 4
    set m1 := c 1 - 3 * c 3 + 5 * c 5
    set m2 := 2 * c 2 - 8 * c 4
    set m3 := 4 * c 3 - 20 * c 5
    set m4 := 8 * c 4
    set m5 := 16 * c 5
    have e : Reference.phasePoly c z = (m0 : ℝ) / (10 ^ 15 : ℕ) + (m1 : ℝ) / (10 ^ 15 : ℕ) * z +
            ((m2 : ℝ) / (10 ^ 15 : ℕ) * z ^ 2 + (m3 : ℝ) / (10 ^ 15 : ℕ) * z ^ 3 +
            (m4 : ℝ) / (10 ^ 15 : ℕ) * z ^ 4 + (m5 : ℝ) / (10 ^ 15 : ℕ) * z ^ 5) := by
        simp only [Reference.phasePoly, m0, m1, m2, m3, m4, m5]
        push_cast
        ring
    have r0 := F_floor_div m0 (D := 10 ^ 15) (by positivity)
    have r1 := F_floor_div m1 (D := 10 ^ 15) (by positivity)
    have ht := abs_nonneg z
    have abs_term : ∀ (m : ℤ) (k : ℕ), |(m : ℝ) / (10 ^ 15 : ℕ) * z ^ (k + 2)| ≤
            G (cdivN (m.natAbs * Z0 ^ (k + 1)) (10 ^ 15 * Bn ^ k)) * |z| := by
        intro m k
        have hm : |(m : ℝ)| = m.natAbs := by rw [Nat.cast_natAbs, Int.cast_abs]
        rw [abs_mul, abs_div, hm, abs_of_pos (by positivity : (0:ℝ) < ((10 ^ 15 : ℕ) : ℝ))]
        have hp := zpow_bound hz (k + 1)
        have hg := G_pow_div m.natAbs k (10 ^ 15) (by positivity)
        calc (m.natAbs : ℝ) / ((10 ^ 15 : ℕ) : ℝ) * |z ^ (k + 2)|
                ≤ (m.natAbs : ℝ) / ((10 ^ 15 : ℕ) : ℝ) * (G Z0 ^ (k + 1) * |z|) := by gcongr
            _ = (m.natAbs : ℝ) / ((10 ^ 15 : ℕ) : ℝ) * G Z0 ^ (k + 1) * |z| := by ring
            _ ≤ _ := by gcongr
    have a2 : |(m2 : ℝ) / (10 ^ 15 : ℕ) * z ^ 2| ≤ G (cdivN (m2.natAbs * Z0) (10 ^ 15)) * |z| := by
        simpa using abs_term m2 0
    have a3 : |(m3 : ℝ) / (10 ^ 15 : ℕ) * z ^ 3| ≤ G (cdivN (m3.natAbs * Z0 ^ 2) (10 ^ 15 * Bn)) * |z| := by
        simpa using abs_term m3 1
    have a4 : |(m4 : ℝ) / (10 ^ 15 : ℕ) * z ^ 4| ≤
            G (cdivN (m4.natAbs * Z0 ^ 3) (10 ^ 15 * Bn ^ 2)) * |z| := abs_term m4 2
    have a5 : |(m5 : ℝ) / (10 ^ 15 : ℕ) * z ^ 5| ≤
            G (cdivN (m5.natAbs * Z0 ^ 4) (10 ^ 15 * Bn ^ 3)) * |z| := abs_term m5 3
    have eP : ((10 ^ 15 : ℕ) : ℤ) = (10 ^ 15 : ℤ) := by norm_num
    rw [eP] at r0 r1
    rw [e]
    have r1t : |((m1 : ℝ) / ((10 ^ 15 : ℕ) : ℝ) - F (m1 * Bn / 10 ^ 15)) * z| ≤ G 1 * |z| := by
        rw [abs_mul]; exact mul_le_mul_of_nonneg_right r1 ht
    have q := abs_add_le ((m0 : ℝ) / (10 ^ 15 : ℕ) - F (m0 * Bn / 10 ^ 15) +
        ((m1 : ℝ) / (10 ^ 15 : ℕ) - F (m1 * Bn / 10 ^ 15)) * z)
        ((m2 : ℝ) / (10 ^ 15 : ℕ) * z ^ 2 + (m3 : ℝ) / (10 ^ 15 : ℕ) * z ^ 3 +
            (m4 : ℝ) / (10 ^ 15 : ℕ) * z ^ 4 + (m5 : ℝ) / (10 ^ 15 : ℕ) * z ^ 5)
    have q1 := abs_add_le ((m0 : ℝ) / (10 ^ 15 : ℕ) - F (m0 * Bn / 10 ^ 15))
        (((m1 : ℝ) / (10 ^ 15 : ℕ) - F (m1 * Bn / 10 ^ 15)) * z)
    have q2 := abs_add_le ((m2 : ℝ) / (10 ^ 15 : ℕ) * z ^ 2 + (m3 : ℝ) / (10 ^ 15 : ℕ) * z ^ 3 +
            (m4 : ℝ) / (10 ^ 15 : ℕ) * z ^ 4) ((m5 : ℝ) / (10 ^ 15 : ℕ) * z ^ 5)
    have q3 := abs_add_le ((m2 : ℝ) / (10 ^ 15 : ℕ) * z ^ 2 + (m3 : ℝ) / (10 ^ 15 : ℕ) * z ^ 3)
            ((m4 : ℝ) / (10 ^ 15 : ℕ) * z ^ 4)
    have q4 := abs_add_le ((m2 : ℝ) / (10 ^ 15 : ℕ) * z ^ 2) ((m3 : ℝ) / (10 ^ 15 : ℕ) * z ^ 3)
    calc _ = |((m0 : ℝ) / (10 ^ 15 : ℕ) - F (m0 * Bn / 10 ^ 15) +
                ((m1 : ℝ) / (10 ^ 15 : ℕ) - F (m1 * Bn / 10 ^ 15)) * z) +
                ((m2 : ℝ) / (10 ^ 15 : ℕ) * z ^ 2 + (m3 : ℝ) / (10 ^ 15 : ℕ) * z ^ 3 +
                (m4 : ℝ) / (10 ^ 15 : ℕ) * z ^ 4 + (m5 : ℝ) / (10 ^ 15 : ℕ) * z ^ 5)| := by ring_nf
        _ ≤ _ := by linarith

theorem has_zero (d : Dom) : zeroT.Has d (fun _ _ => 0) := by
    intro _ v z _
    simp [zeroT, eval, G]

theorem F_half : F ((Bn / 2 : ℕ) : ℤ) = 1 / 2 := by
    unfold F; rw [show (Bn / 2 : ℕ) = 9223372036854775808 by norm_num [Bn], Bn_eq]; norm_num

theorem F_neghalf : F (-((Bn / 2 : ℕ) : ℤ)) = -(1 / 2) := by rw [F_neg, F_half]

theorem F_two : F (2 * Bn) = 2 := by
    unfold F; push_cast; field_simp [Bn_pos.ne']

noncomputable def cofN (i : Fin 6) (j : ℕ) (z : ℝ) : ℝ :=
    if h : j < 16 then Reference.phasePoly (Reference.curves i ⟨j, h⟩) z else 0

theorem has_coef (d : Dom) (hd0 : d.t0 = Z0) (i : Fin 6) (j : ℕ) :
        (coef i j).Has d (fun _ z => cofN i j z) := by
    unfold coef cofN
    split_ifs with h
    · exact has_zpoly d hd0 _
    · exact has_zero d

theorem mode_succ_succ (x : ℝ) (n : ℕ) :
        Reference.mode x (n + 2) = 2 * x * Reference.mode x (n + 1) - Reference.mode x n := rfl

theorem has_twoT (d : Dom) : twoT.Has d (fun _ _ => 2) := has_cst d (by rw [F_two]; simp [G])

theorem has_chebSum {d : Dom} {X : TM} {co : ℕ → TM} {xf : ℝ → ℝ → ℝ} {cf : ℕ → ℝ → ℝ}
        (hX : X.Has d xf) (hco : ∀ j, (co j).Has d (fun _ z => cf j z)) :
        ∀ n j a b acc (A : ℝ → ℝ → ℝ), a.Has d (fun v z => Reference.mode (xf v z) j) →
        b.Has d (fun v z => Reference.mode (xf v z) (j + 1)) → acc.Has d A →
        (chebSum d X co n j a b acc).Has d (fun v z => A v z +
            ∑ m ∈ Finset.range n, cf (j + m) z * Reference.mode (xf v z) (j + m))
    | 0, j, a, b, acc, A, _, _, hacc => by
        simpa [chebSum] using hacc
    | n + 1, j, a, b, acc, A, ha, hb, hacc => by
        have hb' := has_congr (has_sub (has_mul (has_mul hX hb) (has_twoT d)) ha)
            (g := fun v z => Reference.mode (xf v z) (j + 1 + 1))
            (fun v z _ => by simp only [mode_succ_succ]; ring)
        have hacc' := has_add hacc (has_mul (hco j) ha)
        have ih := has_chebSum hX hco n (j + 1) b _ _ _ hb hb' hacc'
        refine has_congr ih fun v z _ => ?_
        rw [Finset.sum_range_succ' _ n]
        simp only [add_zero]
        rw [add_assoc]
        congr 1
        rw [add_comm]
        congr 1
        refine Finset.sum_congr rfl fun m _ => ?_
        rw [show j + 1 + m = j + (m + 1) by ring]

theorem has_x0S {d : Dom} (hd0 : d.t0 = Z0) :
        ∀ n j acc (A : ℝ → ℝ → ℝ), acc.Has d A →
        (x0S n j acc).Has d (fun v z => A v z - ∑ m ∈ Finset.range n, cofN 5 (j + m) z)
    | 0, j, acc, A, h => by simpa [x0S] using h
    | n + 1, j, acc, A, h => by
        have ih := has_x0S hd0 n (j + 1) _ _ (has_sub h (has_coef d hd0 5 j))
        refine has_congr ih fun v z _ => ?_
        rw [Finset.sum_range_succ' _ n]
        simp only [add_zero]
        have : ∑ m ∈ Finset.range n, cofN 5 (j + 1 + m) z = ∑ m ∈ Finset.range n, cofN 5 (j + (m + 1)) z :=
            Finset.sum_congr rfl fun m _ => by rw [show j + 1 + m = j + (m + 1) by ring]
        rw [this]; ring

/-- The signal value at the outer end of the left curve `5`, as a function of `z`. -/
noncomputable def x0R (z : ℝ) : ℝ := -∑ m ∈ Finset.range 16, cofN 5 m z

theorem has_x0T (d : Dom) (hd0 : d.t0 = Z0) : x0T.Has d (fun _ z => x0R z) := by
    have := has_x0S hd0 16 0 zeroT _ (has_zero d)
    refine has_congr this fun v z _ => ?_
    simp [x0R]

/-- `α = physical − x0 − c` on the left curve `i`, at `u` and phase `z`. -/
noncomputable def alR (i : Fin 6) (cX : ℤ) (z u : ℝ) : ℝ :=
    -(∑ m ∈ Finset.range 16, cofN i m z * Reference.mode (-u) m) - x0R z - F cX

theorem has_negvar (d : Dom) (m : ℤ) : (neg (var m)).Has d (fun v _ => -(F m + v)) :=
    has_neg (has_var d m)

theorem has_alCell (i : Fin 6) (cX : ℤ) (k : ℕ) :
        (alCell i cX x0T k).Has uD (fun v z => alR i cX z (F (ucOf k) + v)) := by
    have hd0 : uD.t0 = Z0 := rfl
    have hX := has_negvar uD (ucOf k)
    have h1 := has_chebSum (cf := cofN i) hX (fun j => has_coef uD hd0 i j) 16 0 one (neg (var (ucOf k)))
        zeroT (fun _ _ => 0)
        (has_congr (has_one uD) fun v z _ => by simp [Reference.mode])
        (has_congr hX fun v z _ => by simp [Reference.mode]) (has_zero uD)
    have := has_addc (has_sub (has_neg h1) (has_x0T uD hd0)) (-cX)
    refine has_congr this fun v z _ => ?_
    simp only [alR, F_neg, zero_add]
    ring

end Witsenhausen.Anchor.Discharge.EndsTM

import Discharge.Inside

/-! Geometry, endpoint identities, monotonicity, slope and width bounds for the
nine-band early calibration board (`LocationCells.family`). All phase checks
use `|z| ≤ 1` and `|T_k(z)| ≤ 1`, avoiding any external table or grid. -/

open Set

namespace Witsenhausen.Anchor.Discharge.EarlyBoard

open Cal Reference

noncomputable section

private theorem short_adjacent (F : Frame 4) (j : Fin 8) :
        (F.short j.castSucc).b = (F.short j.succ).a := by
    fin_cases j <;> rfl

theorem early_adjacent (e : Extended) (_ : ∀ l, RankBox e l) (_ : Moving e) (j : Fin 8) :
        ((early e).tile j.castSucc).P.b = ((early e).tile j.succ).P.a :=
    short_adjacent (Nine.atPhase (midpoint e.toFirst)) j

theorem early_match (e : Extended) (_ : ∀ l, RankBox e l) (_ : Moving e) (j : Fin 8) :
        ((early e).tile j.castSucc).e = ((early e).tile j.succ).c := rfl

private theorem early_outer_cut (z : ℝ) : Nine.eval (Nine.edges 4) z = Endpoint.early.x := by
    have last : Nine.edges 4 = ![3162500000000000, 0, 0, 0, 0, 0, 0, 0, 0, 0] := rfl
    rw [Nine.eval, last]
    simp only [Fin.sum_univ_succ, Fin.sum_univ_zero,
        Matrix.cons_val_zero, Matrix.cons_val_succ,
        Int.cast_zero, zero_mul, add_zero, Reference.mode]
    norm_num [Endpoint.early]

theorem early_ends_left (e : Extended) (_ : ∀ l, RankBox e l) (_ : Moving e) :
        ((early e).tile 0).P.a = -Endpoint.early.x :=
    congrArg Neg.neg (early_outer_cut (16 * outward (midpoint e.toFirst) true / 3))

theorem early_ends_right (e : Extended) (_ : ∀ l, RankBox e l) (_ : Moving e) :
        ((early e).tile (Fin.last 8)).P.b = Endpoint.early.x :=
    early_outer_cut (16 * outward (midpoint e.toFirst) false / 3)

theorem early_ends_l (e : Extended) (_ : ∀ l, RankBox e l) (_ : Moving e) :
        ((early e).tile 0).c = -e.moving true := rfl

theorem early_ends_r (e : Extended) (_ : ∀ l, RankBox e l) (_ : Moving e) :
        ((early e).tile (Fin.last 8)).e = e.moving false := rfl

theorem early_actual (e : Extended) (hb : ∀ l, RankBox e l) (hm : Moving e) (i : Fin 9) :
        ((early e).tile i).c < ((early e).tile i).e := by
    have bt := hb true
    have bf := hb false
    have mt := hm.span true
    have mf := hm.span false
    fin_cases i
    · change -e.moving true < -e.w true; linarith [mt.1]
    · change -e.w true < -e.u true; linarith [bt.third.1]
    · change -e.u true < -e.v true; linarith [bt.second.1]
    · change -e.v true < -e.t true; linarith [bt.first.1]
    · change -e.t true < e.t false; linarith [bt.t.1, bf.t.1]
    · change e.t false < e.v false; linarith [bf.first.1]
    · change e.v false < e.u false; linarith [bf.second.1]
    · change e.u false < e.w false; linarith [bf.third.1]
    · change e.w false < e.moving false; linarith [mf.1]

/-! ### Nominal frame tests (`ordered`, `derivative`, `width`) for `Nine.atPhase` -/

private def slopeBound : ℕ → ℤ
    | 0 => 0
    | 1 => 1
    | n + 2 => 2 + 2 * slopeBound (n + 1) + slopeBound n

private theorem mode_deriv_bound {u : ℝ} (hu : |u| ≤ 1) (n : ℕ) :
        |deriv (fun y => Reference.mode y n) u| ≤ (slopeBound n : ℝ) := by
    induction n using Nat.twoStepInduction with
    | zero =>
        simp only [Reference.mode, deriv_const', abs_zero, slopeBound, Int.cast_zero, le_rfl]
    | one =>
        simp only [Reference.mode, deriv_id'', abs_one, slopeBound, Int.cast_one, le_rfl]
    | more n h0 h1 =>
        have d0 := ((mode_smooth n).differentiable le_rfl u).hasDerivAt
        have d1 := ((mode_smooth (n + 1)).differentiable le_rfl u).hasDerivAt
        have d2 : HasDerivAt (fun y => Reference.mode y (n + 2))
                ((2 * Reference.mode u (n + 1) + 2 * u * deriv (fun y => Reference.mode y (n + 1)) u) -
                    deriv (fun y => Reference.mode y n) u) u := by
            have e : (fun y => Reference.mode y (n + 2)) =
                    fun y => 2 * y * Reference.mode y (n + 1) - Reference.mode y n := by
                ext y; rfl
            rw [e]
            have h2y : HasDerivAt (fun y : ℝ => 2 * y) 2 u := by
                simpa using (hasDerivAt_id' u).const_mul (2 : ℝ)
            exact (h2y.mul d1).sub d0
        rw [d2.deriv]
        have m1 : |Reference.mode u (n + 1)| ≤ 1 := abs_mode_le hu (n + 1)
        have s1 : |2 * u * deriv (fun y => Reference.mode y (n + 1)) u| ≤
                2 * (slopeBound (n + 1) : ℝ) := by
            rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
            have p1 : |u| * |deriv (fun y => Reference.mode y (n + 1)) u| ≤
                    1 * (slopeBound (n + 1) : ℝ) :=
                mul_le_mul hu h1 (abs_nonneg _) zero_le_one
            linarith
        have htri : |2 * Reference.mode u (n + 1) +
                2 * u * deriv (fun y => Reference.mode y (n + 1)) u -
                deriv (fun y => Reference.mode y n) u| ≤
                |2 * Reference.mode u (n + 1)| +
                |2 * u * deriv (fun y => Reference.mode y (n + 1)) u| +
                |deriv (fun y => Reference.mode y n) u| := by
            calc _ ≤ |2 * Reference.mode u (n + 1) +
                        2 * u * deriv (fun y => Reference.mode y (n + 1)) u| +
                        |deriv (fun y => Reference.mode y n) u| := abs_sub _ _
              _ ≤ _ := add_le_add_right (abs_add_le _ _) _
        rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at htri
        simp only [slopeBound, Int.cast_add, Int.cast_ofNat, Int.cast_mul]
        linarith

private theorem nine_eval_dev (c : Fin 10 → ℤ) {z : ℝ} (hz : |z| ≤ 1) :
        |Nine.eval c z - (c 0 : ℝ) / 10^14| ≤
            ((∑ k : Fin 9, |c k.succ| : ℤ) : ℝ) / 10^14 := by
    unfold Nine.eval
    rw [Fin.sum_univ_succ, Fin.val_zero, show Reference.mode z 0 = 1 from rfl, mul_one,
        add_div, add_sub_cancel_left, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 10^14)]
    apply div_le_div_of_nonneg_right _ (by norm_num)
    push_cast
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => ?_)
    rw [abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg (c k.succ : ℝ)) (abs_mode_le hz k.succ.val)

private theorem nine_eval_abs (c : Fin 10 → ℤ) {z : ℝ} (hz : |z| ≤ 1) :
        |Nine.eval c z| ≤ ((∑ k : Fin 10, |c k| : ℤ) : ℝ) / 10^14 := by
    unfold Nine.eval
    rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 10^14)]
    apply div_le_div_of_nonneg_right _ (by norm_num)
    push_cast
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => ?_)
    rw [abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg (c k : ℝ)) (abs_mode_le hz k.val)

private theorem nine_edge_ints :
        (Nine.edges 0 0 - ∑ k : Fin 9, |Nine.edges 0 k.succ| ≥ 310000000000000) ∧
        (Nine.edges 0 0 + ∑ k : Fin 9, |Nine.edges 0 k.succ| ≤ 349000000000000) ∧
        (Nine.edges 1 0 - ∑ k : Fin 9, |Nine.edges 1 k.succ| ≥ 977000000000000) ∧
        (Nine.edges 1 0 + ∑ k : Fin 9, |Nine.edges 1 k.succ| ≤ 1016000000000000) ∧
        (Nine.edges 2 0 - ∑ k : Fin 9, |Nine.edges 2 k.succ| ≥ 1667000000000000) ∧
        (Nine.edges 2 0 + ∑ k : Fin 9, |Nine.edges 2 k.succ| ≤ 1708000000000000) ∧
        (Nine.edges 3 0 - ∑ k : Fin 9, |Nine.edges 3 k.succ| ≥ 2395000000000000) ∧
        (Nine.edges 3 0 + ∑ k : Fin 9, |Nine.edges 3 k.succ| ≤ 2439000000000000) := by
    decide +kernel

private theorem nine_edge_bounds {θ : ℝ} (hθ : |θ| < 3/16) (l : Bool) :
        (Nine.atPhase θ).edge l 0 ∈ Icc (3.10 : ℝ) 3.49 ∧
        (Nine.atPhase θ).edge l 1 ∈ Icc (9.77 : ℝ) 10.16 ∧
        (Nine.atPhase θ).edge l 2 ∈ Icc (16.67 : ℝ) 17.08 ∧
        (Nine.atPhase θ).edge l 3 ∈ Icc (23.95 : ℝ) 24.39 ∧
        (Nine.atPhase θ).edge l 4 = 31.625 := by
    have hz : |16 * outward θ l / 3| ≤ 1 := by
        rw [abs_div, abs_mul, Cal.abs_outward]
        norm_num
        linarith
    have bound (i : Fin 5) (lo hi : ℤ)
            (hlo : Nine.edges i 0 - ∑ k : Fin 9, |Nine.edges i k.succ| ≥ lo)
            (hhi : Nine.edges i 0 + ∑ k : Fin 9, |Nine.edges i k.succ| ≤ hi) :
            (Nine.atPhase θ).edge l i ∈ Icc ((lo : ℝ) / 10^14) ((hi : ℝ) / 10^14) := by
        have d := abs_le.mp (nine_eval_dev (Nine.edges i) hz)
        have hlo' : ((lo : ℝ) / 10^14) ≤
                ((Nine.edges i 0 : ℝ) - ((∑ k : Fin 9, |Nine.edges i k.succ| : ℤ) : ℝ)) / 10^14 := by
            apply div_le_div_of_nonneg_right _ (by norm_num)
            exact_mod_cast hlo
        have hhi' : ((Nine.edges i 0 : ℝ) + ((∑ k : Fin 9, |Nine.edges i k.succ| : ℤ) : ℝ)) / 10^14 ≤
                ((hi : ℝ) / 10^14) := by
            apply div_le_div_of_nonneg_right _ (by norm_num)
            exact_mod_cast hhi
        change Nine.eval (Nine.edges i) (16 * outward θ l / 3) ∈ _
        constructor <;> linarith [d.1, d.2, hlo', hhi',
            sub_div (Nine.edges i 0 : ℝ) ((∑ k : Fin 9, |Nine.edges i k.succ| : ℤ) : ℝ) (10^14),
            add_div (Nine.edges i 0 : ℝ) ((∑ k : Fin 9, |Nine.edges i k.succ| : ℤ) : ℝ) (10^14)]
    have ⟨a0, b0, a1, b1, a2, b2, a3, b3⟩ := nine_edge_ints
    refine ⟨?_, ?_, ?_, ?_, early_outer_cut _⟩
    · simpa [show (310000000000000 : ℝ) / 10^14 = 3.10 by norm_num,
             show (349000000000000 : ℝ) / 10^14 = 3.49 by norm_num] using bound 0 _ _ a0 b0
    · simpa [show (977000000000000 : ℝ) / 10^14 = 9.77 by norm_num,
             show (1016000000000000 : ℝ) / 10^14 = 10.16 by norm_num] using bound 1 _ _ a1 b1
    · simpa [show (1667000000000000 : ℝ) / 10^14 = 16.67 by norm_num,
             show (1708000000000000 : ℝ) / 10^14 = 17.08 by norm_num] using bound 2 _ _ a2 b2
    · simpa [show (2395000000000000 : ℝ) / 10^14 = 23.95 by norm_num,
             show (2439000000000000 : ℝ) / 10^14 = 24.39 by norm_num] using bound 3 _ _ a3 b3

private theorem nine_span_ge {θ : ℝ} (hθ : |θ| < 3/16) (l : Bool) (i : Fin 5) :
        (6.2 : ℝ) ≤ (Nine.atPhase θ).edge l i - (Nine.atPhase θ).prev l i := by
    have bt := nine_edge_bounds hθ true
    have bf := nine_edge_bounds hθ false
    cases l <;> fin_cases i
    · change 6.2 ≤ (Nine.atPhase θ).edge false 0 - -(Nine.atPhase θ).edge true 0
      linarith [bt.1.1, bf.1.1]
    · change 6.2 ≤ (Nine.atPhase θ).edge false 1 - (Nine.atPhase θ).edge false 0
      linarith [bf.1.2, bf.2.1.1]
    · change 6.2 ≤ (Nine.atPhase θ).edge false 2 - (Nine.atPhase θ).edge false 1
      linarith [bf.2.1.2, bf.2.2.1.1]
    · change 6.2 ≤ (Nine.atPhase θ).edge false 3 - (Nine.atPhase θ).edge false 2
      linarith [bf.2.2.1.2, bf.2.2.2.1.1]
    · change 6.2 ≤ (Nine.atPhase θ).edge false 4 - (Nine.atPhase θ).edge false 3
      linarith [bf.2.2.2.1.2, bf.2.2.2.2]
    · change 6.2 ≤ (Nine.atPhase θ).edge true 0 - -(Nine.atPhase θ).edge false 0
      linarith [bt.1.1, bf.1.1]
    · change 6.2 ≤ (Nine.atPhase θ).edge true 1 - (Nine.atPhase θ).edge true 0
      linarith [bt.1.2, bt.2.1.1]
    · change 6.2 ≤ (Nine.atPhase θ).edge true 2 - (Nine.atPhase θ).edge true 1
      linarith [bt.2.1.2, bt.2.2.1.1]
    · change 6.2 ≤ (Nine.atPhase θ).edge true 3 - (Nine.atPhase θ).edge true 2
      linarith [bt.2.2.1.2, bt.2.2.2.1.1]
    · change 6.2 ≤ (Nine.atPhase θ).edge true 4 - (Nine.atPhase θ).edge true 3
      linarith [bt.2.2.2.1.2, bt.2.2.2.2]

private theorem nine_curve_ints :
        ∀ i : Fin 5,
            (Nine.curves i 1 0 - ∑ k : Fin 9, |Nine.curves i 1 k.succ|) -
                (∑ j : Fin 14, slopeBound (j.val + 2) * ∑ k : Fin 10, |Nine.curves i ⟨j.val + 2, by omega⟩ k|) ≥ 0 ∧
            (Nine.curves i 1 0 + ∑ k : Fin 9, |Nine.curves i 1 k.succ|) +
                (∑ j : Fin 14, slopeBound (j.val + 2) * ∑ k : Fin 10, |Nine.curves i ⟨j.val + 2, by omega⟩ k|) ≤ 15500000000000 ∧
            (∑ j : Fin 15, ∑ k : Fin 10, |Nine.curves i j.succ k|) ≤ 20600000000000 := by
    decide +kernel

private theorem deriv_physical_eq (p : Curve) (x : ℝ) :
        deriv p.physical x =
            (2 / (p.b - p.a)) *
                ∑ j : Fin 16, p.coeff j *
                    deriv (fun y => Reference.mode y j) (if p.mirror then -p.up x else p.up x) := by
    have hup : HasDerivAt p.up (2 / (p.b - p.a)) x := by
        have e : p.up = fun y => (2 / (p.b - p.a)) * (y - p.a) - 1 := by
            ext y; unfold Curve.up; ring
        rw [e]
        simpa using (((hasDerivAt_id' x).sub_const p.a).const_mul (2 / (p.b - p.a))).sub_const 1
    have hsum : ∀ (f : ℝ → ℝ) (df : ℝ), HasDerivAt f df x →
            HasDerivAt (fun y => ∑ j : Fin 16, p.coeff j * Reference.mode (f y) j)
                (df * ∑ j : Fin 16, p.coeff j * deriv (fun t => Reference.mode t j) (f x)) x := by
        intro f df hf
        have term (j : Fin 16) : HasDerivAt (fun y => p.coeff j * Reference.mode (f y) j)
                (p.coeff j * (deriv (fun t => Reference.mode t j) (f x) * df)) x :=
            (((mode_smooth j).differentiable le_rfl (f x)).hasDerivAt.comp x hf).const_mul _
        convert HasDerivAt.fun_sum (u := Finset.univ) (fun j _ => term j) using 1
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j _
        ring
    cases hm : p.mirror
    · have e : p.physical = fun y => ∑ j : Fin 16, p.coeff j * Reference.mode (p.up y) j := by
          ext y; simp [Curve.physical, hm]
      rw [e, if_neg (by simp)]
      exact (hsum p.up (2 / (p.b - p.a)) hup).deriv
    · have e : p.physical = fun y => -(∑ j : Fin 16, p.coeff j * Reference.mode (-p.up y) j) := by
          ext y; simp [Curve.physical, hm]
      rw [e, if_pos rfl]
      have hneg := (hsum (fun y => -p.up y) (-(2 / (p.b - p.a))) hup.neg).neg
      exact hneg.deriv.trans (by ring)

private theorem curve_test_of_bounds (p : Curve) (hspan : (6.2 : ℝ) ≤ p.b - p.a)
        (hlo : 0 ≤ p.coeff 1 - ∑ j : Fin 14, (slopeBound (j.val + 2) : ℝ) * |p.coeff ⟨j.val + 2, by omega⟩|)
        (hhi : p.coeff 1 + ∑ j : Fin 14, (slopeBound (j.val + 2) : ℝ) * |p.coeff ⟨j.val + 2, by omega⟩| ≤ 0.155)
        (hwid : ∑ j : Fin 15, |p.coeff j.succ| ≤ 0.206) : p.Test := by
    have hab : p.a < p.b := by linarith
    refine ⟨hab, ?_, ?_⟩
    · intro x hx
      rw [deriv_physical_eq p x]
      set v := if p.mirror then -p.up x else p.up x
      have hu : |p.up x| ≤ 1 := by
          have d : 0 < p.b - p.a := sub_pos.mpr hab
          have q0 : 0 ≤ (x - p.a) / (p.b - p.a) := div_nonneg (by linarith [hx.1]) d.le
          have q1 : (x - p.a) / (p.b - p.a) ≤ 1 := (div_le_one d).mpr (by linarith [hx.2])
          unfold Curve.up
          rw [mul_div_assoc, abs_le]
          constructor <;> linarith
      have hv : |v| ≤ 1 := by
          unfold v; cases p.mirror <;> simp [hu]
      have hsplit : ∑ j : Fin 16, p.coeff j * deriv (fun y => Reference.mode y j) v =
              p.coeff 1 + ∑ j : Fin 14,
                  p.coeff ⟨j.val + 2, by omega⟩ * deriv (fun y => Reference.mode y (j.val + 2)) v := by
          rw [Fin.sum_univ_succ, Fin.val_zero]
          have d0 : deriv (fun y => Reference.mode y 0) v = 0 := by simp [Reference.mode]
          rw [d0, mul_zero, zero_add, Fin.sum_univ_succ]
          have d1 : deriv (fun y => Reference.mode y 1) v = 1 := by simp [Reference.mode]
          change p.coeff 1 * deriv (fun y => Reference.mode y 1) v + _ = _
          rw [d1, mul_one]
          rfl
      have htail : |∑ j : Fin 14, p.coeff ⟨j.val + 2, by omega⟩ *
              deriv (fun y => Reference.mode y (j.val + 2)) v| ≤
              ∑ j : Fin 14, (slopeBound (j.val + 2) : ℝ) * |p.coeff ⟨j.val + 2, by omega⟩| := by
          refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
          rw [abs_mul, mul_comm]
          exact mul_le_mul_of_nonneg_right (mode_deriv_bound hv _) (abs_nonneg _)
      have hsum_lo : 0 ≤ ∑ j : Fin 16, p.coeff j * deriv (fun y => Reference.mode y j) v := by
          rw [hsplit]
          linarith [(abs_le.mp htail).1]
      have hsum_hi : ∑ j : Fin 16, p.coeff j * deriv (fun y => Reference.mode y j) v ≤ 0.155 := by
          rw [hsplit]
          linarith [(abs_le.mp htail).2]
      have hfac_pos : 0 ≤ 2 / (p.b - p.a) := by positivity
      have hfac_hi : 2 / (p.b - p.a) ≤ 2 / 6.2 :=
          div_le_div_of_nonneg_left (by norm_num) (by norm_num) hspan
      constructor
      · exact mul_nonneg hfac_pos hsum_lo
      · calc (2 / (p.b - p.a)) * _ ≤ (2 / 6.2) * 0.155 :=
                mul_le_mul hfac_hi hsum_hi hsum_lo (by norm_num)
          _ = 0.05 := by norm_num
    · have ha := curve_dev p hab (left_mem_Icc.mpr hab.le)
      have hb := curve_dev p hab (right_mem_Icc.mpr hab.le)
      unfold Curve.high Curve.low
      set c := if p.mirror then -p.coeff 0 else p.coeff 0
      linarith [(abs_le.mp ha).1, (abs_le.mp hb).2]

private theorem nine_curve_test {θ : ℝ} (hθ : |θ| < 3/16) (l : Bool) (i : Fin 5)
        (p : Curve) (hspan : (6.2 : ℝ) ≤ p.b - p.a)
        (hc : p.coeff = (Nine.atPhase θ).coeff l i) : p.Test := by
    have hz : |16 * outward θ l / 3| ≤ 1 := by
        rw [abs_div, abs_mul, Cal.abs_outward]
        norm_num
        linarith
    have ⟨i1, i2, i3⟩ := nine_curve_ints i
    have c1 := abs_le.mp (nine_eval_dev (Nine.curves i 1) hz)
    have c1_eq : p.coeff 1 = Nine.eval (Nine.curves i 1) (16 * outward θ l / 3) := by
        rw [hc]; rfl
    have ca (j : Fin 16) : |p.coeff j| ≤ ((∑ k : Fin 10, |Nine.curves i j k| : ℤ) : ℝ) / 10^14 := by
        rw [hc]
        exact nine_eval_abs (Nine.curves i j) hz
    have sb_nn (n : ℕ) : (0 : ℝ) ≤ (slopeBound n : ℝ) := by
        induction n using Nat.twoStepInduction with
        | zero => simp [slopeBound]
        | one => simp [slopeBound]
        | more n h0 h1 => simp only [slopeBound, Int.cast_add, Int.cast_ofNat, Int.cast_mul]; linarith
    have tail_le : ∑ j : Fin 14, (slopeBound (j.val + 2) : ℝ) * |p.coeff ⟨j.val + 2, by omega⟩| ≤
            ((∑ j : Fin 14, slopeBound (j.val + 2) *
                ∑ k : Fin 10, |Nine.curves i ⟨j.val + 2, by omega⟩ k| : ℤ) : ℝ) / 10^14 := by
        calc _ ≤ ∑ j : Fin 14, (slopeBound (j.val + 2) : ℝ) *
                    (((∑ k : Fin 10, |Nine.curves i ⟨j.val + 2, by omega⟩ k| : ℤ) : ℝ) / 10^14) :=
                Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (ca _) (sb_nn _)
          _ = _ := by
                simp only [← mul_div_assoc, ← Finset.sum_div]
                push_cast
                rfl
    have wid_le : ∑ j : Fin 15, |p.coeff j.succ| ≤ 0.206 := by
        calc _ ≤ ∑ j : Fin 15, (((∑ k : Fin 10, |Nine.curves i j.succ k| : ℤ) : ℝ) / 10^14) :=
                Finset.sum_le_sum fun j _ => ca _
          _ = ((∑ j : Fin 15, ∑ k : Fin 10, |Nine.curves i j.succ k| : ℤ) : ℝ) / 10^14 := by
                rw [← Finset.sum_div]; push_cast; rfl
          _ ≤ (20600000000000 : ℝ) / 10^14 := by
                apply div_le_div_of_nonneg_right _ (by norm_num)
                exact_mod_cast i3
          _ = 0.206 := by norm_num
    set S1 : ℤ := ∑ k : Fin 9, |Nine.curves i 1 k.succ|
    set S2 : ℤ := ∑ j : Fin 14, slopeBound (j.val + 2) *
        ∑ k : Fin 10, |Nine.curves i ⟨j.val + 2, by omega⟩ k|
    apply curve_test_of_bounds p hspan _ _ wid_le
    · have h1 : (0 : ℝ) ≤ ((Nine.curves i 1 0 - S1 - S2 : ℤ) : ℝ) / 10^14 := by
          apply div_nonneg _ (by norm_num)
          exact_mod_cast i1
      rw [Int.cast_sub, Int.cast_sub, sub_div, sub_div] at h1
      linarith [c1.1, c1_eq, tail_le, h1]
    · have h2 : ((Nine.curves i 1 0 + S1 + S2 : ℤ) : ℝ) / 10^14 ≤
                (15500000000000 : ℝ) / 10^14 := by
          apply div_le_div_of_nonneg_right _ (by norm_num)
          exact_mod_cast i2
      rw [Int.cast_add, Int.cast_add, add_div, add_div] at h2
      have eq155 : (15500000000000 : ℝ) / 10^14 = 0.155 := by norm_num
      linarith [c1.2, c1_eq, tail_le, h2, eq155]

theorem early_nominal (e : Extended) (_ : ∀ l, RankBox e l) (hm : Moving e) (i : Fin 9) :
        ((early e).tile i).P.Test := by
    have hθ := hm.shift
    fin_cases i
    · exact nine_curve_test hθ true 4 _ (by change 6.2 ≤ -(Nine.atPhase _).prev true 4 - -(Nine.atPhase _).edge true 4; linarith [nine_span_ge hθ true 4]) rfl
    · exact nine_curve_test hθ true 3 _ (by change 6.2 ≤ -(Nine.atPhase _).prev true 3 - -(Nine.atPhase _).edge true 3; linarith [nine_span_ge hθ true 3]) rfl
    · exact nine_curve_test hθ true 2 _ (by change 6.2 ≤ -(Nine.atPhase _).prev true 2 - -(Nine.atPhase _).edge true 2; linarith [nine_span_ge hθ true 2]) rfl
    · exact nine_curve_test hθ true 1 _ (by change 6.2 ≤ -(Nine.atPhase _).prev true 1 - -(Nine.atPhase _).edge true 1; linarith [nine_span_ge hθ true 1]) rfl
    · exact nine_curve_test hθ false 0 _ (nine_span_ge hθ false 0) rfl
    · exact nine_curve_test hθ false 1 _ (nine_span_ge hθ false 1) rfl
    · exact nine_curve_test hθ false 2 _ (nine_span_ge hθ false 2) rfl
    · exact nine_curve_test hθ false 3 _ (nine_span_ge hθ false 3) rfl
    · exact nine_curve_test hθ false 4 _ (nine_span_ge hθ false 4) rfl

end

end Witsenhausen.Anchor.Discharge.EarlyBoard

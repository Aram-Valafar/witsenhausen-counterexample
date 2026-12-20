import Discharge.EndsGSound
import Discharge.EndsCell

/-! Soundness of the general `y` cells of `EndsGCalc`: `totalG P Bd` encloses
`∫_{-7}^{7} ĝ(w)² φ(w) dw` as a function of the phase offset. Adapted from
`EndsSeries` and `EndsCell`, with the phase range `P.T` and the band centres
`P.cA`, `P.cB` as parameters. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

open Witsenhausen.Anchor Real MeasureTheory

theorem has_seriesHT {T : ℕ} {d : Dom} (hd : d.t0 = T) {nus : List TM} {nu : ℕ → ℝ → ℝ} (hn : LHasT T nus nu)
        {X : TM} {xf : ℝ → ℝ → ℝ} (hX : X.Has d xf) (j : ℕ) :
        ∀ n acc (A : ℝ → ℝ → ℝ), acc.Has d A → (seriesH d nus X j n acc).Has d (fun v z =>
            ∑ m ∈ Finset.range n, xf v z ^ m / (m.factorial : ℝ) * nu (m + j) z +
                xf v z ^ n / (n.factorial : ℝ) * A v z)
    | 0, acc, A, h => by simpa [seriesH] using h
    | n + 1, acc, A, h => by
        have h' := has_add (hn d hd (n + j)) (has_mul (has_mul hX h) (has_recip d (Nat.succ_pos n)))
        have ih := has_seriesHT hd hn hX j n _ _ h'
        refine has_congr ih fun v z _ => ?_
        simp only [Finset.sum_range_succ, Nat.factorial_succ]
        push_cast
        field_simp
        ring

theorem has_seriesT {T : ℕ} {d : Dom} {s : ℕ} (hd : d.t0 = T) (hh : d.h = Bn / 2 ^ s) {nus : List TM}
        {am : ℕ} {om : ℤ} {j : ℕ} (hj : j ≤ 1) {al E : ℝ → ℝ → ℝ}
        (hn : LHasT T nus (fun n z => if n < 25 then ∫ u in (-1 : ℝ)..1, E z u * al z u ^ n else 0))
        (hal : ∀ z, |z| ≤ G T → ∀ u, |u| ≤ 1 → |al z u| ≤ G am)
        (habs : ∀ z, |z| ≤ G T → ∫ u in (-1 : ℝ)..1, |E z u| = |∫ u in (-1 : ℝ)..1, E z u|)
        (hc : ∀ z, Continuous (al z) ∧ Continuous (E z)) :
        (series d s nus am om j).Has d
            (fun v z => ∫ u in (-1 : ℝ)..1, E z u * al z u ^ j * exp ((F om + v) * al z u)) := by
    have hacc := has_seriesHT hd hn (has_var d om) j (NS - 1) (nus.getD (NS - 1 + j) zeroT) _
        (hn d hd (NS - 1 + j))
    unfold series
    dsimp only
    apply has_widen hacc
    intro hok v z hdv
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hok
    obtain ⟨h1, h2⟩ := hok
    have hz : |z| ≤ G T := hd ▸ hdv.2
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

variable {P : Par}

/-- The fitted rule, shifted by the outer value: the true quantity of a cell. -/
noncomputable def gtRG (P : Par) (EA aA EB aB : ℝ → ℝ → ℝ) (κ w z : ℝ) : ℝ :=
    (SX EA aA 1 (w - F P.cA) z + F P.cA * SX EA aA 0 (w - F P.cA) z +
        exp (κ + F (P.cB - P.cA) * w) * (SX EB aB 1 (w - F P.cB) z + F P.cB * SX EB aB 0 (w - F P.cB) z)) /
    (SX EA aA 0 (w - F P.cA) z + exp (κ + F (P.cB - P.cA) * w) * SX EB aB 0 (w - F P.cB) z)

structure GoodG (P : Par) (Bd : Bands) (EA aA EB aB : ℝ → ℝ → ℝ) (κ : ℝ) : Prop where
    nA : LHasT P.T Bd.nA (fun n z => if n < 25 then ∫ u in (-1 : ℝ)..1, EA z u * aA z u ^ n else 0)
    nB : LHasT P.T Bd.nB (fun n z => if n < 25 then ∫ u in (-1 : ℝ)..1, EB z u * aB z u ^ n else 0)
    alA : ∀ z, |z| ≤ G P.T → ∀ u, |u| ≤ 1 → |aA z u| ≤ G Bd.aA
    alB : ∀ z, |z| ≤ G P.T → ∀ u, |u| ≤ 1 → |aB z u| ≤ G Bd.aB
    absA : ∀ z, |z| ≤ G P.T → ∫ u in (-1 : ℝ)..1, |EA z u| = |∫ u in (-1 : ℝ)..1, EA z u|
    absB : ∀ z, |z| ≤ G P.T → ∫ u in (-1 : ℝ)..1, |EB z u| = |∫ u in (-1 : ℝ)..1, EB z u|
    cA' : ∀ z, Continuous (aA z) ∧ Continuous (EA z)
    cB' : ∀ z, Continuous (aB z) ∧ Continuous (EB z)
    k1 : F Bd.kLo ≤ κ
    k2 : κ ≤ F Bd.kHi
    pos : ∀ z, |z| ≤ G P.T → ∀ ω, 0 < SX EA aA 0 ω z ∧ 0 < SX EB aB 0 ω z

theorem cellG_eq (Bd : Bands) (s : ℕ) (wc : ℤ) : cellG P Bd s wc = intT s (mul (cellDG P.T s)
        (mul (cellDG P.T s) (mul (cellDG P.T s) (gTG P Bd s wc) (gTG P Bd s wc)) (phTG P.T s wc))
        (ivc 7359186146747302452 7359186146747302453)) := rfl

theorem has_seriesSG {d : Dom} {s : ℕ} (hd : d.t0 = P.T) (hh : d.h = Bn / 2 ^ s) {nus : List TM}
        {am : ℕ} {om : ℤ} {j : ℕ} (hj : j ≤ 1) {al E : ℝ → ℝ → ℝ}
        (hn : LHasT P.T nus (fun n z => if n < 25 then ∫ u in (-1 : ℝ)..1, E z u * al z u ^ n else 0))
        (hal : ∀ z, |z| ≤ G P.T → ∀ u, |u| ≤ 1 → |al z u| ≤ G am)
        (habs : ∀ z, |z| ≤ G P.T → ∫ u in (-1 : ℝ)..1, |E z u| = |∫ u in (-1 : ℝ)..1, E z u|)
        (hc : ∀ z, Continuous (al z) ∧ Continuous (E z)) :
        (series d s nus am om j).Has d (fun v z => SX E al j (F om + v) z) :=
    has_seriesT hd hh hj hn hal habs hc

theorem has_gTG {Bd : Bands} {EA aA EB aB : ℝ → ℝ → ℝ} {κ : ℝ} (H : GoodG P Bd EA aA EB aB κ)
        (s : ℕ) (wc : ℤ) : (gTG P Bd s wc).Has (cellDG P.T s) (fun v z => gtRG P EA aA EB aB κ (F wc + v) z) := by
    have hd : (cellDG P.T s).t0 = P.T := rfl
    have hh : (cellDG P.T s).h = Bn / 2 ^ s := rfl
    have sA0 := has_seriesSG hd hh (om := wc - P.cA) (j := 0) (by norm_num) H.nA H.alA H.absA H.cA'
    have sA1 := has_seriesSG hd hh (om := wc - P.cA) (j := 1) le_rfl H.nA H.alA H.absA H.cA'
    have sB0 := has_seriesSG hd hh (om := wc - P.cB) (j := 0) (by norm_num) H.nB H.alB H.absB H.cB'
    have sB1 := has_seriesSG hd hh (om := wc - P.cB) (j := 1) le_rfl H.nB H.alB H.absB H.cB'
    have hFs (c : ℤ) (v : ℝ) : F (wc - c) + v = F wc + v - F c := by
        rw [sub_eq_add_neg, F_add, F_neg]; ring
    have hlam : F (P.cB - P.cA) = F P.cB - F P.cA := by rw [sub_eq_add_neg, F_add, F_neg]; ring
    have hlw := F_ediv ((P.cB - P.cA) * wc)
    have hcw : (((P.cB - P.cA) * wc : ℤ) : ℝ) / (Bn : ℝ) ^ 2 = F (P.cB - P.cA) * F wc := by unfold F; push_cast; ring
    rw [hcw] at hlw
    have hL := hlam
    set c := κ + F (P.cB - P.cA) * F wc with hc
    have lo1 : F (Bd.kLo + (P.cB - P.cA) * wc / ↑Bn) ≤ c := by rw [F_add]; linarith [H.k1, hlw.1]
    have hi1 : c ≤ F (Bd.kHi + (P.cB - P.cA) * wc / ↑Bn + 1) := by
        rw [F_add, F_add, F_one]; linarith [H.k2, hlw.2]
    have hlamC : (cst (P.cB - P.cA) 0).Has (cellDG P.T s) (fun _ _ => F (P.cB - P.cA)) := has_cst _ (by simp [G])
    have hlamN : (cst (-(P.cB - P.cA)) 0).Has (cellDG P.T s) (fun _ _ => -F (P.cB - P.cA)) :=
        has_cst _ (by rw [F_neg]; simp [G])
    unfold gTG
    dsimp only
    split_ifs with hhi
    · have hR := has_expLin (cellDG P.T s) (P.cB - P.cA) lo1 hi1
      have hnum := has_add sA1 (has_mul hR (has_add (has_mul sB0 hlamC) sB1))
      have hden := has_add sA0 (has_mul hR sB0)
      have hg := has_addc (has_mul hnum (has_invT (K := 24) hden)) P.cA
      refine has_congr hg fun v z hv => ?_
      obtain ⟨pa, pb⟩ := H.pos z hv.2 (F wc + v - F P.cA)
      have pb' := (H.pos z hv.2 (F wc + v - F P.cB)).2
      have e1 : exp (F (P.cB - P.cA) * v + c) = exp (κ + F (P.cB - P.cA) * (F wc + v)) := by rw [hc]; ring_nf
      simp only [hFs, e1]
      exact formA hL pa pb' (exp_pos _)
    · have hR := has_expLin (cellDG P.T s) (-(P.cB - P.cA)) (c := -c)
          (lo := -(Bd.kHi + (P.cB - P.cA) * wc / ↑Bn + 1)) (hi := -(Bd.kLo + (P.cB - P.cA) * wc / ↑Bn))
          (by rw [F_neg]; linarith) (by rw [F_neg]; linarith)
      have hnum := has_add sB1 (has_mul hR (has_add (has_mul sA0 hlamN) sA1))
      have hden := has_add sB0 (has_mul hR sA0)
      have hg := has_addc (has_mul hnum (has_invT (K := 24) hden)) P.cB
      refine has_congr hg fun v z hv => ?_
      obtain ⟨pa, _⟩ := H.pos z hv.2 (F wc + v - F P.cA)
      have pb' := (H.pos z hv.2 (F wc + v - F P.cB)).2
      have e1 : exp (F (-(P.cB - P.cA)) * v + -c) = (exp (κ + F (P.cB - P.cA) * (F wc + v)))⁻¹ := by
          rw [← exp_neg, F_neg, hc]; ring_nf
      simp only [hFs, e1]
      exact formB hL pa pb' (exp_pos _)

theorem gtRG_cont {Bd : Bands} {EA aA EB aB : ℝ → ℝ → ℝ} {κ : ℝ} (H : GoodG P Bd EA aA EB aB κ)
        {z : ℝ} (hz : |z| ≤ G P.T) : Continuous fun w => gtRG P EA aA EB aB κ w z := by
    have sa : Continuous fun w : ℝ => w - F P.cA := by fun_prop
    have sb : Continuous fun w : ℝ => w - F P.cB := by fun_prop
    have a0 := (SX_cont (H.cA' z) 0).comp sa
    have a1 := (SX_cont (H.cA' z) 1).comp sa
    have b0 := (SX_cont (H.cB' z) 0).comp sb
    have b1 := (SX_cont (H.cB' z) 1).comp sb
    have r : Continuous fun w : ℝ => exp (κ + F (P.cB - P.cA) * w) := by fun_prop
    unfold gtRG
    refine Continuous.div ?_ ?_ fun w => ?_
    · exact (a1.add (continuous_const.mul a0)).add (r.mul (b1.add (continuous_const.mul b0)))
    · exact a0.add (r.mul b0)
    · have p1 := (H.pos z hz (w - F P.cA)).1
      have p2 := (H.pos z hz (w - F P.cB)).2
      exact (add_pos p1 (mul_pos (exp_pos _) p2)).ne'

theorem G_cellDG {T s : ℕ} (hs : s ≤ 64) : G (cellDG T s).h = 1 / 2 ^ s := by
    have hB : Bn = 2 ^ 64 := by norm_num [Bn]
    have e : (Bn / 2 ^ s : ℕ) * 2 ^ s = Bn := by
        rw [hB]; exact Nat.div_mul_cancel (pow_dvd_pow 2 hs)
    have e' : ((Bn / 2 ^ s : ℕ) : ℝ) * 2 ^ s = Bn := by exact_mod_cast e
    have hX : ((Bn / 2 ^ s : ℕ) : ℝ) ≠ 0 := by
        intro h0; rw [h0, zero_mul] at e'; exact Bn_pos.ne' e'.symm
    simp only [cellDG, G]
    rw [← e']; field_simp

/-- The integrand of the risk on the window, at phase `z`. -/
noncomputable def rIG (P : Par) (EA aA EB aB : ℝ → ℝ → ℝ) (κ z w : ℝ) : ℝ :=
    gtRG P EA aA EB aB κ w z ^ 2 * (exp (-w ^ 2 / 2) * (√(2 * π))⁻¹)

theorem rIG_cont {Bd : Bands} {EA aA EB aB : ℝ → ℝ → ℝ} {κ : ℝ} (H : GoodG P Bd EA aA EB aB κ)
        {z : ℝ} (hz : |z| ≤ G P.T) : Continuous (rIG P EA aA EB aB κ z) := by
    have := gtRG_cont H hz
    unfold rIG; fun_prop

theorem has_cellG {Bd : Bands} {EA aA EB aB : ℝ → ℝ → ℝ} {κ : ℝ} (H : GoodG P Bd EA aA EB aB κ)
        {s : ℕ} (hs : s ≤ 64) (wc : ℤ) (d : Dom) (hd : d.t0 = P.T) :
        (cellG P Bd s wc).Has d (fun _ z => ∫ v in -(1 / 2 ^ s : ℝ)..(1 / 2 ^ s),
            rIG P EA aA EB aB κ z (F wc + v)) := by
    have hg := has_gTG H s wc
    have hconst : |-(F wc) ^ 2 / 2 - F (-(wc * wc) / (2 * Bn))| ≤ G 1 := by
        have := F_ediv_int (-(wc * wc)) (D := 2 * Bn) (by have := Bn_natpos; omega)
        have e : (((-(wc * wc) : ℤ)) : ℝ) / (((2 * Bn : ℤ)) * Bn) = -(F wc) ^ 2 / 2 := by
            unfold F; push_cast; field_simp
        rwa [e] at this
    have hph := has_expT (K := 16) (has_add (has_cst (cellDG P.T s) hconst) (has_quad (cellDG P.T s) (-wc)
        (-(Bn / 2 : ℕ))))
    have hc := has_ivc (cellDG P.T s) invsqrt_lo invsqrt_hi
    have hI := has_mul (has_mul (has_mul hg hg) hph) hc
    rw [cellG_eq]
    refine has_intT (G_cellDG hs) (has_congr hI fun v z _ => ?_) (fun z hz => ?_) d hd
    · have ex : -(F wc) ^ 2 / 2 + (F (-wc) * v + F (-((Bn / 2 : ℕ) : ℤ)) * v ^ 2) =
              -(F wc + v) ^ 2 / 2 := by
          rw [F_neg, F_neg, F_half]; ring
      beta_reduce
      rw [ex]; unfold rIG; ring
    · exact (rIG_cont H hz).comp (continuous_add_left _)

/-! ### The total -/

theorem has_foldG {Bd : Bands} {EA aA EB aB : ℝ → ℝ → ℝ} {κ : ℝ} (H : GoodG P Bd EA aA EB aB κ)
        (d : Dom) (hd : d.t0 = P.T) : ∀ (L : List (ℕ × ℤ)) (acc : TM) (A : ℝ → ℝ),
        (∀ sw ∈ L, sw.1 ≤ 64) → acc.Has d (fun _ z => A z) →
        (L.foldl (fun acc sw => add acc (cellG P Bd sw.1 sw.2)) acc).Has d (fun _ z => A z +
            (L.map fun sw => ∫ v in -(1 / 2 ^ sw.1 : ℝ)..(1 / 2 ^ sw.1),
                rIG P EA aA EB aB κ z (F sw.2 + v)).sum)
    | [], acc, A, _, h => by simpa using h
    | sw :: L, acc, A, hL, h => by
        have h' := has_add h (has_cellG H (hL sw (by simp)) sw.2 d hd)
        have := has_foldG H d hd L _ _ (fun x hx => hL x (by simp [hx])) h'
        simp only [List.foldl_cons, List.map_cons, List.sum_cons]
        refine has_congr this fun v z _ => ?_
        ring

theorem has_totalG {Bd : Bands} {EA aA EB aB : ℝ → ℝ → ℝ} {κ : ℝ} (H : GoodG P Bd EA aA EB aB κ)
        (d : Dom) (hd : d.t0 = P.T) :
        (totalG P Bd).Has d (fun _ z => ∫ w in (-7 : ℝ)..7, rIG P EA aA EB aB κ z w) := by
    have h := has_foldG H d hd cellList zeroT (fun _ => 0) (by
        rw [cellList_eq]; intro sw hsw
        simp only [mkL, List.mem_append, List.mem_map] at hsw
        rcases hsw with ((⟨k, _, rfl⟩ | ⟨k, _, rfl⟩) | ⟨k, _, rfl⟩) <;> norm_num)
        (has_zero d)
    refine has_congr h fun v z hv => ?_
    have hc := rIG_cont H (hd ▸ hv.2)
    rw [cellList_eq, List.map_append, List.map_append, List.sum_append, List.sum_append,
        sum_mkL hc _ (by norm_num), sum_mkL hc _ (by norm_num), sum_mkL hc _ (by norm_num), zero_add]
    have i1 : ((-7 : ℤ) : ℝ) + 2 * ((144 : ℕ) : ℝ) / 2 ^ 5 = ((2 : ℤ) : ℝ) := by norm_num
    have i2 : ((2 : ℤ) : ℝ) + 2 * ((128 : ℕ) : ℝ) / 2 ^ 7 = ((4 : ℤ) : ℝ) := by norm_num
    have i3 : ((4 : ℤ) : ℝ) + 2 * ((48 : ℕ) : ℝ) / 2 ^ 5 = (7 : ℝ) := by norm_num
    rw [i1, i2, i3, intervalIntegral.integral_add_adjacent_intervals (hc.intervalIntegrable _ _)
            (hc.intervalIntegrable _ _),
        intervalIntegral.integral_add_adjacent_intervals (hc.intervalIntegrable _ _)
            (hc.intervalIntegrable _ _)]
    norm_num

end Witsenhausen.Anchor.Discharge.EndsTM

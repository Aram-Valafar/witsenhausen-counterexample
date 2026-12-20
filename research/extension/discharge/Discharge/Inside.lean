import Discharge.Triples

/-! `CalibrationCells.triples.profiles.inside`. On [a, b] the curve argument lies in
[−1, 1] where |T_j| ≤ 1 (T_j(cos θ) = cos jθ), so the deviation from the centre
coefficient is at most Σ_{j≥1} |c_j|. At phase 0 the coefficients are
(c₀ − c₂ + c₄)/10¹⁵ of the phase data, and the integer tail sums are at most
121128071539684 for every inner band (kernel `decide`). -/

namespace Witsenhausen.Anchor.Discharge

open Cal Matrix Set

theorem refMode_cos (θ : ℝ) (n : ℕ) : Reference.mode (Real.cos θ) n = Real.cos (n * θ) := by
    induction n using Nat.twoStepInduction with
    | zero => simp [Reference.mode]
    | one => simp [Reference.mode]
    | more n h k =>
        simp only [Reference.mode, h, k]
        push_cast
        have e1 : ((n:ℝ) + 2) * θ = ((n:ℝ) + 1) * θ + θ := by ring
        have e2 : (n:ℝ) * θ = ((n:ℝ) + 1) * θ - θ := by ring
        rw [e1, e2, Real.cos_add, Real.cos_sub]
        ring

theorem abs_mode_le {u : ℝ} (hu : |u| ≤ 1) (n : ℕ) : |Reference.mode u n| ≤ 1 := by
    rw [← Real.cos_arccos (abs_le.1 hu).1 (abs_le.1 hu).2, refMode_cos]
    exact Real.abs_cos_le_one _

theorem curve_dev (p : Curve) (hab : p.a < p.b) {x : ℝ} (hx : x ∈ Icc p.a p.b) :
        |p.physical x - (if p.mirror then -p.coeff 0 else p.coeff 0)| ≤
            ∑ j : Fin 15, |p.coeff j.succ| := by
    have hu : |p.up x| ≤ 1 := by
        have d : 0 < p.b - p.a := sub_pos.2 hab
        have q0 : 0 ≤ (x - p.a)/(p.b - p.a) := div_nonneg (by linarith [hx.1]) d.le
        have q1 : (x - p.a)/(p.b - p.a) ≤ 1 := (div_le_one d).2 (by linarith [hx.2])
        unfold Curve.up
        rw [mul_div_assoc, abs_le]
        constructor <;> linarith
    have key : ∀ v, |v| ≤ 1 → |∑ j : Fin 16, p.coeff j * Reference.mode v j - p.coeff 0| ≤
            ∑ j : Fin 15, |p.coeff j.succ| := by
        intro v hv
        have m0 : Reference.mode v 0 = 1 := rfl
        rw [Fin.sum_univ_succ, Fin.val_zero, m0, mul_one, add_sub_cancel_left]
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
        rw [abs_mul]
        exact mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hv _)
    unfold Curve.physical
    cases hm : p.mirror
    · simpa using key _ hu
    · simp only [if_true]
      have := key (-p.up x) (by rwa [abs_neg])
      rw [← abs_neg]
      convert this using 2
      ring

theorem atPhase_coeff (l : Bool) (k : Fin 6) (j : Fin 16) : (Eleven.atPhase 0).coeff l k j =
        ((Eleven.curves k j 0 - Eleven.curves k j 2 + Eleven.curves k j 4 : ℤ) : ℝ) / 10^15 := by
    simp only [Eleven.atPhase, Reference.phasePoly, outward]
    cases l <;> simp <;> ring

def bandK : Fin 7 → Fin 6 := ![3, 2, 1, 0, 1, 2, 3]

theorem trial_coeff (i : Fin 7) (j : Fin 16) : (Triple.trial i 0).coeff j =
        ((Eleven.curves (bandK i) j 0 - Eleven.curves (bandK i) j 2 +
            Eleven.curves (bandK i) j 4 : ℤ) : ℝ) / 10^15 := by
    fin_cases i
    · exact atPhase_coeff true 3 j
    · exact atPhase_coeff true 2 j
    · exact atPhase_coeff true 1 j
    · exact atPhase_coeff false 0 j
    · exact atPhase_coeff false 1 j
    · exact atPhase_coeff false 2 j
    · exact atPhase_coeff false 3 j

theorem tail_ints : ∀ i : Fin 7, (∑ j : Fin 15, |Eleven.curves (bandK i) j.succ 0 -
        Eleven.curves (bandK i) j.succ 2 + Eleven.curves (bandK i) j.succ 4|) ≤ 121128071539684 := by
    decide +kernel

theorem side_terms : ∀ i : Fin 7, Triple.change i + fixedWidth (bandIndex i) ≤ 0.002662 := by
    intro i
    fin_cases i <;> simp [Triple.change, fixedWidth, bandIndex] <;> norm_num

theorem triples_inside : ∀ i, ∀ x ∈ Icc (Triple.trial i 0).a (Triple.trial i 0).b,
        |(Triple.trial i 0).physical x - Triple.centerOf i| + Triple.change i +
            fixedWidth (bandIndex i) ≤ 0.13 := by
    intro i x hx
    have d := curve_dev (Triple.trial i 0) (triples_base i) hx
    have s : ∑ j : Fin 15, |(Triple.trial i 0).coeff j.succ| ≤ 121128071539684 / 10^15 := by
        simp only [trial_coeff, abs_div, abs_of_pos (by norm_num : (0:ℝ) < 10^15)]
        rw [← Finset.sum_div]
        gcongr
        have := tail_ints i
        exact_mod_cast this
    have t := side_terms i
    change |(Triple.trial i 0).physical x - (if (Triple.trial i 0).mirror then
        -(Triple.trial i 0).coeff 0 else (Triple.trial i 0).coeff 0)| + _ + _ ≤ _
    linarith

end Witsenhausen.Anchor.Discharge

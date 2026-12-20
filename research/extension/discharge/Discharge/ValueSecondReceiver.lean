import Discharge.ValueSecondGrid

namespace Witsenhausen.Anchor.Discharge.ValueSecondGrid

open Frozen hiding total
open ScalarIntegrals ScalarIntegrals.Fixed

set_option exponentiation.threshold 1024
set_option maxRecDepth 4096

def Verified : Prop := ∀ q : Fin 86, checkBlock q = true

private theorem member {p u v k n : ℕ}
        (h : checkRows p u v n = true) (hk : k < n) :
        checkRow (p+k) (read 608 p k 0 u) (read 608 p k 1 v) = true := by
    induction n with
    | zero => omega
    | succ n ih =>
        rw [checkRows, Bool.and_eq_true] at h
        rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hk) with lt | rfl
        · exact ih h.2 lt
        exact h.1

private theorem envelope_le (j : ℕ) {x : ℝ} (hx : j / 608 - 54.2 ≤ |x|) :
        Real.exp (-(x^2 / 2)) ≤ (envelope j : ℝ) / Fixed.scale + 1e-134 := by
    have h := (decay_spec ((5*j - 271*608)^2) (by decide : 0 < 2*(5*608)^2)).2
    have bound : (↑(5*j - 271*608 : ℕ) : ℝ) ≤ (5*608) * |x| := by
        rcases le_total (5*j) (271*608) with small | big
        · rw [Nat.sub_eq_zero_of_le small, Nat.cast_zero]
          positivity
        rw [Nat.cast_sub big]
        push_cast
        linarith
    have e : (↑((5*j - 271*608)^2 : ℕ) : ℝ) / ↑(2*(5*608)^2 : ℕ) ≤ x^2 / 2 := by
        rw [Nat.cast_pow]
        have b := pow_le_pow_left₀ (by positivity) bound 2
        rw [mul_pow, sq_abs] at b
        push_cast
        linarith
    refine (Real.exp_le_exp.mpr (neg_le_neg e)).trans ?_
    unfold envelope
    rw [Fixed.value] at h
    linarith only [(abs_le.mp h).1]

private theorem round_error (d a g : ℕ)
        (h : 10^40 * diff ((60*sc192 + g)*d) (a*sc192) ≤ sc192 * (d + 10^55)) :
        |(60 + val192 g) * (d / (T : ℝ)) - a / (T : ℝ)| ≤
            1e-40 * (d / (T : ℝ)) + 1e-65 := by
    have hc := Nat.cast_le (α := ℝ) |>.mpr h
    have diff_cast (m n : ℕ) : (diff m n : ℝ) = |(m : ℝ) - n| := by
        unfold diff
        rcases le_total m n with le | le
        · rw [Nat.sub_eq_zero_of_le le, zero_add, Nat.cast_sub le,
              abs_of_nonpos (sub_nonpos.mpr (by exact_mod_cast le)), neg_sub]
        rw [Nat.sub_eq_zero_of_le le, add_zero, Nat.cast_sub le,
            abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast le))]
    rw [Nat.cast_mul, diff_cast] at hc
    push_cast at hc
    have eq : (60 + val192 g) * (d / (T : ℝ)) - a / (T : ℝ) =
            ((60 * (sc192 : ℝ) + g)*d - a*sc192) / ((sc192 : ℝ)*T) := by
        unfold val192 T sc192
        field_simp
    rw [eq, abs_div, abs_of_pos (by norm_num [sc192,T] : 0 < (sc192 : ℝ)*T),
        div_le_iff₀ (by norm_num [sc192,T])]
    unfold T sc192
    unfold sc192 at hc
    push_cast at hc ⊢
    linear_combination (1 / 10^40) * hc

theorem evalG192_spec (checked : Verified) (j : ℕ) (hj : j ≤ 43776)
        {x : ℝ} (hx : j / 608 - 54.2 ≤ |x|) :
        let y := (j : ℝ) / 608
        let g := large.num y / large.den y
        |g| ≤ 60 ∧ evalG192 j ≤ 60 * sc192 ∧
        Real.exp (-(x^2 / 2)) * |val192 (evalG192 j) - g| ≤ 1e-37 := by
    let p := 512 * (j / 512)
    let k := j % 512
    have hpk : p+k = j := Nat.div_add_mod _ _
    have hk : k < blockLength (j / 512) := by unfold blockLength k; omega
    have h := member (checked ⟨j / 512, by omega⟩) hk
    have hs := ValueSecondMoments.sample p k (by unfold k; omega)
    change checkRow (p+k) _ _ = true at h
    rw [hpk, checkRow] at h
    dsimp only at h
    rw [decide_eq_true_eq] at h
    rw [hpk] at hs
    let y := (j : ℝ) / 608
    let g := large.num y / large.den y
    let d := read 608 p k 0 (total 608 p 0 Fifteen.atoms)
    let a := read 608 p k 1 (total 608 p 1 Fifteen.atoms)
    let D := (d : ℝ) / T
    let A := (a : ℝ) / T
    let b := val192 (evalG192 j)
    obtain ⟨hg, hd, ha⟩ : |g| ≤ 60 ∧ |D - large.den y| ≤ 5e-67 ∧
        |A - (60+g)*large.den y| ≤ 5e-67 := hs
    obtain ⟨hb, he, hr⟩ := h
    refine ⟨hg, hb, ?_⟩
    have hv : |b| ≤ 60 := by
        unfold b val192
        rw [abs_of_nonneg (div_nonneg (Nat.cast_nonneg _) (by norm_num [sc192])),
            div_le_iff₀ (by norm_num [sc192])]
        exact_mod_cast hb
    have hd0 : 0 ≤ D := div_nonneg (Nat.cast_nonneg _) (by norm_num [T])
    have h1 : |(60 + b)*D - A| ≤ 1e-40 * D + 1e-65 := round_error d a _ hr
    have h2 : |(60 + g)*(large.den y - D)| ≤ 120 * 5e-67 := by
        rw [abs_mul, abs_sub_comm]
        exact mul_le_mul ((abs_add_le _ _).trans (by norm_num; linarith only [hg]))
            hd (abs_nonneg _) (by norm_num)
    have err : D * |b - g| ≤ 1e-40 * D + 1e-64 := by
        conv_lhs => lhs; rw [← abs_of_nonneg hd0]
        rw [← abs_mul]
        have eq : D*(b-g) = (60+b)*D - A + (A - (60+g)*large.den y) +
                (60+g)*(large.den y-D) := by ring
        rw [eq]
        refine (abs_add_le _ _).trans ?_
        have hh := (abs_add_le _ _).trans (add_le_add h1 ha)
        linarith only [hh,h2]
    have ew : Real.exp (-(x^2/2)) ≤ 1e26*D + 2e-42 := by
        have hc : (10:ℝ)^54 * envelope j ≤ ((d:ℝ) + 10^12) * Fixed.scale := by
            exact_mod_cast he
        refine (envelope_le j hx).trans ?_
        unfold D T
        rw [← le_sub_iff_add_le, div_le_iff₀ sreal]
        unfold Fixed.scale at hc ⊢
        push_cast at hc ⊢
        refine (le_div_iff₀' (by norm_num : (0 : ℝ) < 10^54)).mpr hc |>.trans ?_
        ring_nf
        norm_num
    have small : Real.exp (-(x^2/2)) ≤ 1 :=
        Real.exp_le_one_iff.mpr (neg_nonpos.mpr (by positivity))
    change Real.exp (-(x^2/2)) * |b-g| ≤ _
    by_cases close : |b-g| ≤ 1e-40
    · exact (mul_le_of_le_one_left (abs_nonneg _) small).trans (close.trans (by norm_num))
    have hbnd : |b-g| ≤ 120 := (abs_sub _ _).trans (by linarith only [hv,hg])
    have h3 := mul_le_mul_of_nonneg_right ew (sub_nonneg.mpr (le_of_not_ge close))
    linarith only [h3, small, err, hbnd]

end Witsenhausen.Anchor.Discharge.ValueSecondGrid

import Discharge.CalLinksKernel

/-! Soundness of the fused A/B-frame `y`-shift evaluators (`fusedEvalVal`, `fusedEvalBox`),
exact `exp(-x^2/2)` polynomial convolution (`applyExpNegHalfSq`), rigorous Gaussian tail bounds,
structural `List SN` `y`-quadrature loop, and certified Chebyshev band-moment checker. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalLinksEval

open Witsenhausen.Anchor.Cal Witsenhausen.Anchor.Shape
open Witsenhausen.Anchor.Discharge.CalLinksCore
open Witsenhausen.Anchor.Discharge.CalLinksKernel

/-! ### Section 1: `sigmoidSafeVal_sound` & `sigmoidSafeJet2_sound` -/

theorem sigmoidSafeVal_sound {pref prefInv quad : Iv} {P Q : ℝ}
    (hP : pref.Has P) (hPinv : prefInv.Has P⁻¹) (hPpos : 0 < P)
    (hQ : quad.Has Q) (hok : (sigmoidSafeVal pref prefInv quad).1 = true) :
    let (_, w0, w1) := sigmoidSafeVal pref prefInv quad
    let r := P * Real.exp Q
    w0.Has (1 - r / (1 + r)) ∧ w1.Has (r / (1 + r)) := by
  let r : ℝ := P * Real.exp Q
  have hr_pos : 0 < r := mul_pos hPpos (Real.exp_pos Q)
  have h1r : 0 < 1 + r := by linarith
  have hr_le1 : r / (1 + r) ≤ 1 := (div_le_one h1r).mpr (by linarith)
  have hr_nn : 0 ≤ r / (1 + r) := div_nonneg hr_pos.le h1r.le
  have hr_alt : r / (1 + r) = 1 / (1 + P⁻¹ * Real.exp (-Q)) := by
    dsimp only [r]; rw [Real.exp_neg]; field_simp [hPpos.ne', (Real.exp_pos Q).ne']; ring
  unfold sigmoidSafeVal at hok ⊢
  by_cases h1 : quad.hi.neg = true
  · simp only [h1, if_true]
    have hR : (pref.mul quad.exp).Has r := hP.mul (hQ.exp (Or.inl h1))
    let R := pref.mul quad.exp
    have hlo1 : (if !R.lo.neg then SN.divPosDn R.lo (Nat.add S R.lo.mag) else SN.zero).toReal ≤ r / (1 + r) := by
      split_ifs with h
      · have hn : R.lo.neg = false := Bool.eq_false_iff.mpr (by simpa using h)
        have hd : 0 < Nat.add S R.lo.mag := by rw [Nat.add_eq]; unfold S; omega
        refine (SN.divPosDn_le R.lo hd).trans ?_
        have hrl : R.lo.toReal = (R.lo.mag : ℝ) / S := by simp [SN.toReal, hn]
        have hden : ((Nat.add S R.lo.mag : ℕ) : ℝ) / S = 1 + R.lo.toReal := by
          rw [hrl, Nat.add_eq, Nat.cast_add, add_div, div_self S_pos.ne']
        rw [hden]
        have h1rl : 0 < 1 + R.lo.toReal := by rw [hrl]; positivity
        rw [div_le_div_iff₀ h1rl h1r]; nlinarith [hR.1]
      · rw [SN.toReal_zero]; exact hr_nn
    have hhi1 : r / (1 + r) ≤ (if !R.hi.neg then SN.divPosUp R.hi (Nat.add S R.hi.mag) else SN.one).toReal := by
      split_ifs with h
      · have hn : R.hi.neg = false := Bool.eq_false_iff.mpr (by simpa using h)
        have hd : 0 < Nat.add S R.hi.mag := by rw [Nat.add_eq]; unfold S; omega
        refine le_trans ?_ (SN.le_divPosUp R.hi hd)
        have hrh : R.hi.toReal = (R.hi.mag : ℝ) / S := by simp [SN.toReal, hn]
        have hden : ((Nat.add S R.hi.mag : ℕ) : ℝ) / S = 1 + R.hi.toReal := by
          rw [hrh, Nat.add_eq, Nat.cast_add, add_div, div_self S_pos.ne']
        rw [hden]
        have h1rh : 0 < 1 + R.hi.toReal := by rw [hrh]; positivity
        rw [div_le_div_iff₀ h1r h1rh]; nlinarith [hR.2]
      · rw [SN.toReal_one]; exact hr_le1
    have hw1 : (⟨if !R.lo.neg then SN.divPosDn R.lo (Nat.add S R.lo.mag) else SN.zero,
        SN.min SN.one (if !R.hi.neg then SN.divPosUp R.hi (Nat.add S R.hi.mag) else SN.one)⟩ : Iv).Has (r / (1 + r)) :=
      ⟨hlo1, by rw [SN.toReal_min, SN.toReal_one]; exact le_min hr_le1 hhi1⟩
    exact ⟨⟨by rw [SN.toReal_sub, SN.toReal_one]; linarith [hw1.2],
            by rw [SN.toReal_sub, SN.toReal_one]; linarith [hw1.1]⟩, hw1⟩
  · simp only [h1, Bool.false_eq_true, if_false] at hok ⊢
    by_cases h2 : (!quad.lo.neg) = true
    · simp only [h2, if_true]
      have hneg_hi : quad.neg.hi.neg = true := by
        simp only [Iv.neg, SN.opp]; exact h2
      have hRinv : (prefInv.mul quad.neg.exp).Has (P⁻¹ * Real.exp (-Q)) :=
        hPinv.mul (hQ.neg.exp (Or.inl hneg_hi))
      let Rinv := prefInv.mul quad.neg.exp
      have hlo2 : (if !Rinv.hi.neg then SN.divPosDn SN.one (Nat.add S Rinv.hi.mag) else SN.zero).toReal ≤ r / (1 + r) := by
        rw [hr_alt]
        split_ifs with h
        · have hn : Rinv.hi.neg = false := Bool.eq_false_iff.mpr (by simpa using h)
          have hd : 0 < Nat.add S Rinv.hi.mag := by rw [Nat.add_eq]; unfold S; omega
          refine (SN.divPosDn_le SN.one hd).trans ?_
          have hrh : Rinv.hi.toReal = (Rinv.hi.mag : ℝ) / S := by simp [SN.toReal, hn]
          have hden : ((Nat.add S Rinv.hi.mag : ℕ) : ℝ) / S = 1 + Rinv.hi.toReal := by
            rw [hrh, Nat.add_eq, Nat.cast_add, add_div, div_self S_pos.ne']
          rw [hden, SN.toReal_one]
          exact one_div_le_one_div_of_le (by positivity) (by linarith [hRinv.2])
        · rw [SN.toReal_zero]; positivity
      have hhi2 : r / (1 + r) ≤ (if !Rinv.lo.neg then SN.divPosUp SN.one (Nat.add S Rinv.lo.mag) else SN.one).toReal := by
        rw [hr_alt]
        split_ifs with h
        · have hn : Rinv.lo.neg = false := Bool.eq_false_iff.mpr (by simpa using h)
          have hd : 0 < Nat.add S Rinv.lo.mag := by rw [Nat.add_eq]; unfold S; omega
          refine le_trans ?_ (SN.le_divPosUp SN.one hd)
          have hrl : Rinv.lo.toReal = (Rinv.lo.mag : ℝ) / S := by simp [SN.toReal, hn]
          have hden : ((Nat.add S Rinv.lo.mag : ℕ) : ℝ) / S = 1 + Rinv.lo.toReal := by
            rw [hrl, Nat.add_eq, Nat.cast_add, add_div, div_self S_pos.ne']
          rw [hden, SN.toReal_one]
          have h1rl : 0 < 1 + Rinv.lo.toReal := by rw [hrl]; positivity
          exact one_div_le_one_div_of_le h1rl (by linarith [hRinv.1])
        · rw [SN.toReal_one, ← hr_alt]; exact hr_le1
      have hw1 : (⟨if !Rinv.hi.neg then SN.divPosDn SN.one (Nat.add S Rinv.hi.mag) else SN.zero,
          SN.min SN.one (if !Rinv.lo.neg then SN.divPosUp SN.one (Nat.add S Rinv.lo.mag) else SN.one)⟩ : Iv).Has (r / (1 + r)) :=
        ⟨hlo2, by rw [SN.toReal_min, SN.toReal_one]; exact le_min hr_le1 hhi2⟩
      exact ⟨⟨by rw [SN.toReal_sub, SN.toReal_one]; linarith [hw1.2],
              by rw [SN.toReal_sub, SN.toReal_one]; linarith [hw1.1]⟩, hw1⟩
    · simp only [h2, Bool.false_eq_true, if_false, Bool.and_eq_true] at hok ⊢
      have hR : (pref.mul quad.exp).Has (Real.exp (Real.log P + Q)) := by
        rw [Real.exp_add, Real.exp_log hPpos]
        exact hP.mul (hQ.exp ((expOkB_iff _).mp hok.1))
      have hRinv : (prefInv.mul quad.neg.exp).Has (Real.exp (-(Real.log P + Q))) := by
        rw [neg_add, Real.exp_add, Real.exp_neg, Real.exp_log hPpos]
        exact hPinv.mul (hQ.neg.exp ((expOkB_iff _).mp hok.2))
      have hEq : Real.exp (Real.log P + Q) = r := by rw [Real.exp_add, Real.exp_log hPpos]
      simpa only [hEq] using sigmoidVal_sound hR hRinv

theorem sigmoidSafeJet2_sound {pref prefInv quad d1 d2 : Iv} {P Q : ℝ → ℝ} {a b : ℝ}
    (hPpos : ∀ x : ℝ, 0 < P x)
    (hL1 : ∀ x : ℝ, DifferentiableAt ℝ (fun t => Real.log (P t) + Q t) x)
    (hL2 : ∀ x : ℝ, DifferentiableAt ℝ (deriv (fun t => Real.log (P t) + Q t)) x)
    (hP : ∀ x ∈ Icc a b, pref.Has (P x))
    (hPinv : ∀ x ∈ Icc a b, prefInv.Has (P x)⁻¹)
    (hQ : ∀ x ∈ Icc a b, quad.Has (Q x))
    (hd1 : ∀ x ∈ Icc a b, d1.Has (deriv (fun t => Real.log (P t) + Q t) x))
    (hd2 : ∀ x ∈ Icc a b, d2.Has (deriv (deriv (fun t => Real.log (P t) + Q t)) x))
    (hok : (sigmoidSafeJet2 pref prefInv quad d1 d2).1 = true) :
    let (_, w0, w1) := sigmoidSafeJet2 pref prefInv quad d1 d2
    w0.Has (fun x => 1 - (P x * Real.exp (Q x)) / (1 + P x * Real.exp (Q x))) a b ∧
    w1.Has (fun x => (P x * Real.exp (Q x)) / (1 + P x * Real.exp (Q x))) a b := by
  let L : ℝ → ℝ := fun x => Real.log (P x) + Q x
  have hre : ∀ x, Real.exp (L x) = P x * Real.exp (Q x) := fun x => by
    dsimp only [L]; rw [Real.exp_add, Real.exp_log (hPpos x)]
  let f : ℝ → ℝ := fun x => (P x * Real.exp (Q x)) / (1 + P x * Real.exp (Q x))
  have hf_eq : f = fun x => Real.exp (L x) / (1 + Real.exp (L x)) := funext fun x => by simp only [f, hre]
  have hden_ne : ∀ x : ℝ, 1 + Real.exp (L x) ≠ 0 := fun x => (by linarith [Real.exp_pos (L x)] : 0 < 1 + Real.exp (L x)).ne'
  have hf_deriv : ∀ x : ℝ, HasDerivAt f ((1 - f x) * f x * deriv L x) x := fun x => by
    rw [hf_eq]
    have he : HasDerivAt (fun t => Real.exp (L t)) (Real.exp (L x) * deriv L x) x := (hL1 x).hasDerivAt.exp
    have hd : HasDerivAt (fun t => Real.exp (L t) / (1 + Real.exp (L t))) _ x :=
      he.div ((hasDerivAt_const x (1 : ℝ)).add he) (hden_ne x)
    convert hd using 1
    field_simp [hden_ne x]; ring
  have hf_diff : ∀ x : ℝ, DifferentiableAt ℝ f x := fun x => (hf_deriv x).differentiableAt
  have hfd1_eq : deriv f = fun x => (1 - f x) * f x * deriv L x := funext fun x => (hf_deriv x).deriv
  have hf2_deriv : ∀ x : ℝ, HasDerivAt (deriv f)
      ((1 - f x) * f x * (deriv (deriv L) x + ((1 - f x) - f x) * (deriv L x) ^ 2)) x := fun x => by
    rw [hfd1_eq]
    have hp : HasDerivAt (fun t => (1 - f t) * f t) (((1 - f x) - f x) * ((1 - f x) * f x * deriv L x)) x := by
      have h1 : HasDerivAt (fun t => (1 - f t) * f t)
          ((0 - (1 - f x) * f x * deriv L x) * f x + (1 - f x) * ((1 - f x) * f x * deriv L x)) x :=
        ((hasDerivAt_const x (1 : ℝ)).sub (hf_deriv x)).mul (hf_deriv x)
      convert h1 using 1; ring
    have h2 : HasDerivAt (fun t => (1 - f t) * f t * deriv L t) _ x := hp.mul (hL2 x).hasDerivAt
    convert h2 using 1; ring
  have hfd2_eq : deriv (deriv f) = fun x =>
      (1 - f x) * f x * (deriv (deriv L) x + ((1 - f x) - f x) * (deriv L x) ^ 2) :=
    funext fun x => (hf2_deriv x).deriv
  have hok_val : (sigmoidSafeVal pref prefInv quad).1 = true := hok
  have hs : ∀ x ∈ Icc a b,
      (sigmoidSafeVal pref prefInv quad).2.1.Has (1 - f x) ∧
      (sigmoidSafeVal pref prefInv quad).2.2.Has (f x) := fun x hx =>
    sigmoidSafeVal_sound (hP x hx) (hPinv x hx) (hPpos x) (hQ x hx) hok_val
  have hw1 : (sigmoidSafeJet2 pref prefInv quad d1 d2).2.2.Has f a b := by
    refine ⟨hf_diff, fun x => (hf2_deriv x).differentiableAt, ?_, ?_, ?_⟩
    · intro x hx; exact (hs x hx).2
    · intro x hx
      rw [hfd1_eq]
      exact ((hs x hx).1.mul (hs x hx).2).mul (hd1 x hx)
    · intro x hx
      rw [hfd2_eq]
      exact ((hs x hx).1.mul (hs x hx).2).mul ((hd2 x hx).add (((hs x hx).1.sub (hs x hx).2).mul (hd1 x hx).sq))
  have hw0 : (sigmoidSafeJet2 pref prefInv quad d1 d2).2.1.Has (fun x => 1 - f x) a b := by
    have h1 : deriv (fun x => 1 - f x) = fun x => -deriv f x := funext fun x => by
      have hd : HasDerivAt (fun t => 1 - f t) (0 - (1 - f x) * f x * deriv L x) x :=
        (hasDerivAt_const x (1 : ℝ)).sub (hf_deriv x)
      rw [hd.deriv, hfd1_eq]; ring
    have h2 : deriv (deriv (fun x => 1 - f x)) = fun x => -deriv (deriv f) x := by
      rw [h1]; exact funext fun _ => deriv.neg
    refine ⟨fun x => (differentiableAt_const 1).sub (hf_diff x),
      by rw [h1]; exact fun x => (hf2_deriv x).differentiableAt.neg,
      fun x hx => (hs x hx).1,
      fun x hx => by rw [h1]; exact (hw1.2.2.2.1 x hx).neg,
      fun x hx => by rw [h2]; exact (hw1.2.2.2.2 x hx).neg⟩
  exact ⟨hw0, hw1⟩

/-! ### Section 2: Exact `exp(-x^2/2)` Polynomial Convolution (`applyExpNegHalfSq`) -/

/-- Convolve `C_0..C_7` with `Q(x) = 1 - x^2/2 + x^4/8 - x^6/48` and return `(D_0..D_7, extra_rem)`.
Runs ONCE per `u`-bin (zero cost inside the `y`-loop!), accounting for the exact `exp(-x^2/2)` factor! -/
def expConvCoeffs (C : Fin 8 → Iv) : Fin 8 → Iv := fun i =>
  match i.val with
  | 0 => C 0
  | 1 => C 1
  | 2 => (C 2).sub ((C 0).divNat 2)
  | 3 => (C 3).sub ((C 1).divNat 2)
  | 4 => ((C 4).sub ((C 2).divNat 2)).add ((C 0).divNat 8)
  | 5 => ((C 5).sub ((C 3).divNat 2)).add ((C 1).divNat 8)
  | 6 => (((C 6).sub ((C 4).divNat 2)).add ((C 2).divNat 8)).sub ((C 0).divNat 48)
  | _ => (((C 7).sub ((C 5).divNat 2)).add ((C 3).divNat 8)).sub ((C 1).divNat 48)

/-- Pure-`Nat` upper bound on the deg `≥ 8` cross terms of `(∑_{p<8} C_p x^p) * (1 - x^2/2 + x^4/8 - x^6/48)`
plus `|P(x)| * |exp(-x^2/2) - Q(x)|` (using `|exp(-u) - (1 - u + u^2/2 - u^3/6)| ≤ u^4/24 * exp(u) ≤ u^4/12` for `u ≤ 1/2`, i.e. `R ≤ 1`). -/
def expConvRem (C : Fin 8 → Iv) (R : ℕ) : ℕ :=
  let c0 := (C 0).maxAbs; let c1 := (C 1).maxAbs; let c2 := (C 2).maxAbs; let c3 := (C 3).maxAbs
  let c4 := (C 4).maxAbs; let c5 := (C 5).maxAbs; let c6 := (C 6).maxAbs; let c7 := (C 7).maxAbs
  let R1 := R
  let R2 := nmulUp R1 R1
  let R3 := nmulUp R2 R1
  let R4 := nmulUp R2 R2
  let R5 := nmulUp R4 R1
  let R6 := nmulUp R4 R2
  let R7 := nmulUp R6 R1
  let R8 := nmulUp R4 R4
  let R9 := nmulUp R8 R1
  let R10 := nmulUp R8 R2
  let R11 := nmulUp R8 R3
  let R12 := nmulUp R8 R4
  let R13 := nmulUp R8 R5
  -- High-degree cross terms (p + k >= 8):
  -- k=2 (-1/2): p=6 (R8), p=7 (R9)
  -- k=4 (+1/8): p=4 (R8), p=5 (R9), p=6 (R10), p=7 (R11)
  -- k=6 (-1/48): p=2 (R8), p=3 (R9), p=4 (R10), p=5 (R11), p=6 (R12), p=7 (R13)
  let t2 := Nat.add (ndivUp (nmulUp c6 R8) 2) (ndivUp (nmulUp c7 R9) 2)
  let t4 := Nat.add (Nat.add (ndivUp (nmulUp c4 R8) 8) (ndivUp (nmulUp c5 R9) 8))
                    (Nat.add (ndivUp (nmulUp c6 R10) 8) (ndivUp (nmulUp c7 R11) 8))
  let t6a := Nat.add (Nat.add (ndivUp (nmulUp c2 R8) 48) (ndivUp (nmulUp c3 R9) 48))
                     (ndivUp (nmulUp c4 R10) 48)
  let t6b := Nat.add (Nat.add (ndivUp (nmulUp c5 R11) 48) (ndivUp (nmulUp c6 R12) 48))
                     (ndivUp (nmulUp c7 R13) 48)
  -- P_max = c0 + c1*R + ... + c7*R^7
  let Pmax := Nat.add (Nat.add (Nat.add c0 (nmulUp c1 R1)) (Nat.add (nmulUp c2 R2) (nmulUp c3 R3)))
                      (Nat.add (Nat.add (nmulUp c4 R4) (nmulUp c5 R5)) (Nat.add (nmulUp c6 R6) (nmulUp c7 R7)))
  -- |exp(-x^2/2) - Q(x)| <= (x^2/2)^4 / 24 * exp(x^2/2) <= R^8 / 192 (since exp(R^2/2) <= 2 for R <= 1!)
  let ttail := nmulUp Pmax (ndivUp R8 192)
  Nat.add (Nat.add t2 t4) (Nat.add (Nat.add t6a t6b) ttail)

/-- Exact bound on `|exp(-x^2/2) - (1 - x^2/2 + x^4/8 - x^6/48)| ≤ x^8 / 192` for `|x| ≤ 1`. -/
theorem abs_exp_neg_half_sq_sub_Q {x : ℝ} (hx : |x| ≤ 1) :
    |Real.exp (-(x ^ 2) / 2) - (1 - x ^ 2 / 2 + x ^ 4 / 8 - x ^ 6 / 48)| ≤ |x| ^ 8 / 192 := by
  have h1 := abs_exp_sub_sum_le (-(x ^ 2) / 2) 4
  have hsum : ∑ n ∈ Finset.range 4, (-(x ^ 2) / 2) ^ n / (Nat.factorial n : ℝ) =
      1 - x ^ 2 / 2 + x ^ 4 / 8 - x ^ 6 / 48 := by
    norm_num [Finset.sum_range_succ, Nat.factorial]; ring
  rw [hsum] at h1
  have habs : |-(x ^ 2) / 2| = x ^ 2 / 2 := by
    rw [abs_div, abs_neg, abs_of_nonneg (sq_nonneg x), abs_of_pos (by norm_num : (0 : ℝ) < 2)]
  rw [habs] at h1
  have hx2 : x ^ 2 ≤ 1 := by
    rw [← sq_abs]; nlinarith [abs_nonneg x]
  have hexp2 : Real.exp (x ^ 2 / 2) ≤ 2 := by
    have hle : x ^ 2 / 2 ≤ 1 / 2 := by linarith
    have he1 : Real.exp (1 / 2 : ℝ) ^ 2 ≤ 2 ^ 2 := by
      rw [← Real.exp_nat_mul]
      norm_num
      have := Real.exp_one_lt_d9
      linarith
    have he2 : Real.exp (1 / 2 : ℝ) ≤ 2 := by nlinarith [Real.exp_pos (1 / 2 : ℝ)]
    exact (Real.exp_le_exp.mpr hle).trans he2
  have hfact : (Nat.factorial 4 : ℝ) = 24 := by norm_num [Nat.factorial]
  rw [hfact] at h1
  refine h1.trans ?_
  have hpow : (x ^ 2 / 2) ^ 4 / 24 = |x| ^ 8 / 384 := by
    have : |x| ^ 8 = (x ^ 2) ^ 4 := by rw [← sq_abs]; ring
    rw [this]; ring
  rw [hpow]
  nlinarith [pow_nonneg (abs_nonneg x) 8]

private theorem pow_le_rchain {R : ℕ} :
    let R1 := R; let R2 := nmulUp R1 R1; let R3 := nmulUp R2 R1; let R4 := nmulUp R2 R2
    let R5 := nmulUp R4 R1; let R6 := nmulUp R4 R2; let R7 := nmulUp R6 R1; let R8 := nmulUp R4 R4
    let R9 := nmulUp R8 R1; let R10 := nmulUp R8 R2; let R11 := nmulUp R8 R3
    let R12 := nmulUp R8 R4; let R13 := nmulUp R8 R5
    let r : ℝ := (R : ℝ) / S
    r ^ 2 ≤ (R2 : ℝ) / S ∧ r ^ 3 ≤ (R3 : ℝ) / S ∧ r ^ 4 ≤ (R4 : ℝ) / S ∧
    r ^ 5 ≤ (R5 : ℝ) / S ∧ r ^ 6 ≤ (R6 : ℝ) / S ∧ r ^ 7 ≤ (R7 : ℝ) / S ∧
    r ^ 8 ≤ (R8 : ℝ) / S ∧ r ^ 9 ≤ (R9 : ℝ) / S ∧ r ^ 10 ≤ (R10 : ℝ) / S ∧
    r ^ 11 ≤ (R11 : ℝ) / S ∧ r ^ 12 ≤ (R12 : ℝ) / S ∧ r ^ 13 ≤ (R13 : ℝ) / S := by
  intro R1 R2 R3 R4 R5 R6 R7 R8 R9 R10 R11 R12 R13 r
  have hr : 0 ≤ r := by positivity
  have h2 : r ^ 2 ≤ (R2 : ℝ) / S := by rw [sq]; exact le_nmulUp R1 R1
  have h3 : r ^ 3 ≤ (R3 : ℝ) / S := by
    calc r ^ 3 = r ^ 2 * r := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right h2 hr
      _ ≤ _ := le_nmulUp R2 R1
  have h4 : r ^ 4 ≤ (R4 : ℝ) / S := by
    calc r ^ 4 = r ^ 2 * r ^ 2 := by ring
      _ ≤ _ := mul_le_mul h2 h2 (by positivity) (by positivity)
      _ ≤ _ := le_nmulUp R2 R2
  have h5 : r ^ 5 ≤ (R5 : ℝ) / S := by
    calc r ^ 5 = r ^ 4 * r := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right h4 hr
      _ ≤ _ := le_nmulUp R4 R1
  have h6 : r ^ 6 ≤ (R6 : ℝ) / S := by
    calc r ^ 6 = r ^ 4 * r ^ 2 := by ring
      _ ≤ _ := mul_le_mul h4 h2 (by positivity) (by positivity)
      _ ≤ _ := le_nmulUp R4 R2
  have h7 : r ^ 7 ≤ (R7 : ℝ) / S := by
    calc r ^ 7 = r ^ 6 * r := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right h6 hr
      _ ≤ _ := le_nmulUp R6 R1
  have h8 : r ^ 8 ≤ (R8 : ℝ) / S := by
    calc r ^ 8 = r ^ 4 * r ^ 4 := by ring
      _ ≤ _ := mul_le_mul h4 h4 (by positivity) (by positivity)
      _ ≤ _ := le_nmulUp R4 R4
  have h9 : r ^ 9 ≤ (R9 : ℝ) / S := by
    calc r ^ 9 = r ^ 8 * r := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right h8 hr
      _ ≤ _ := le_nmulUp R8 R1
  have h10 : r ^ 10 ≤ (R10 : ℝ) / S := by
    calc r ^ 10 = r ^ 8 * r ^ 2 := by ring
      _ ≤ _ := mul_le_mul h8 h2 (by positivity) (by positivity)
      _ ≤ _ := le_nmulUp R8 R2
  have h11 : r ^ 11 ≤ (R11 : ℝ) / S := by
    calc r ^ 11 = r ^ 8 * r ^ 3 := by ring
      _ ≤ _ := mul_le_mul h8 h3 (by positivity) (by positivity)
      _ ≤ _ := le_nmulUp R8 R3
  have h12 : r ^ 12 ≤ (R12 : ℝ) / S := by
    calc r ^ 12 = r ^ 8 * r ^ 4 := by ring
      _ ≤ _ := mul_le_mul h8 h4 (by positivity) (by positivity)
      _ ≤ _ := le_nmulUp R8 R4
  have h13 : r ^ 13 ≤ (R13 : ℝ) / S := by
    calc r ^ 13 = r ^ 8 * r ^ 5 := by ring
      _ ≤ _ := mul_le_mul h8 h5 (by positivity) (by positivity)
      _ ≤ _ := le_nmulUp R8 R5
  exact ⟨h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13⟩

theorem expConv_sound {C_ivs : Fin 8 → Iv} {C : ℕ → ℝ} {R rem : ℕ} {x h : ℝ → ℝ}
    (hR1 : R ≤ S)
    (hC : ∀ p : Fin 8, (C_ivs p).Has (C p.val))
    (hxR : ∀ s ∈ Ioo (0 : ℝ) 1, |x s| ≤ (R : ℝ) / S)
    (happrox : ∀ s ∈ Ioo (0 : ℝ) 1, |h s - ∑ p ∈ Finset.range 8, C p * (x s) ^ p| ≤ (rem : ℝ) / S) :
    ∃ D : ℕ → ℝ,
      (∀ p : Fin 8, (expConvCoeffs C_ivs p).Has (D p.val)) ∧
      (∀ s ∈ Ioo (0 : ℝ) 1,
        |Real.exp (-(x s) ^ 2 / 2) * h s - ∑ p ∈ Finset.range 8, D p * (x s) ^ p| ≤
          ((Nat.add rem (expConvRem C_ivs R) : ℕ) : ℝ) / S) := by
  let D : ℕ → ℝ := fun p =>
    match p with
    | 0 => C 0
    | 1 => C 1
    | 2 => C 2 - C 0 / 2
    | 3 => C 3 - C 1 / 2
    | 4 => C 4 - C 2 / 2 + C 0 / 8
    | 5 => C 5 - C 3 / 2 + C 1 / 8
    | 6 => C 6 - C 4 / 2 + C 2 / 8 - C 0 / 48
    | 7 => C 7 - C 5 / 2 + C 3 / 8 - C 1 / 48
    | _ => 0
  refine ⟨D, ?_, ?_⟩
  · intro p; rcases p with ⟨p, hp⟩
    match p with
    | 0 => exact hC 0
    | 1 => exact hC 1
    | 2 => exact (hC 2).sub ((hC 0).divNat (by norm_num))
    | 3 => exact (hC 3).sub ((hC 1).divNat (by norm_num))
    | 4 => exact ((hC 4).sub ((hC 2).divNat (by norm_num))).add ((hC 0).divNat (by norm_num))
    | 5 => exact ((hC 5).sub ((hC 3).divNat (by norm_num))).add ((hC 1).divNat (by norm_num))
    | 6 => exact (((hC 6).sub ((hC 4).divNat (by norm_num))).add ((hC 2).divNat (by norm_num))).sub ((hC 0).divNat (by norm_num))
    | 7 => exact (((hC 7).sub ((hC 5).divNat (by norm_num))).add ((hC 3).divNat (by norm_num))).sub ((hC 1).divNat (by norm_num))
    | n + 8 => omega
  · intro s hs
    have hxs := hxR s hs
    have hRle1 : (R : ℝ) / S ≤ 1 := (div_le_one S_pos).mpr (Nat.cast_le.mpr hR1)
    have hxs1 : |x s| ≤ 1 := hxs.trans hRle1
    let u := x s
    let P := ∑ p ∈ Finset.range 8, C p * u ^ p
    let Q := 1 - u ^ 2 / 2 + u ^ 4 / 8 - u ^ 6 / 48
    let Dsum := ∑ p ∈ Finset.range 8, D p * u ^ p
    have hex1 : Real.exp (-(u ^ 2) / 2) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [sq_nonneg u])
    have hQdiff : P * Q - Dsum =
        (-(C 6) / 2 * u ^ 8 - C 7 / 2 * u ^ 9) +
        (C 4 / 8 * u ^ 8 + C 5 / 8 * u ^ 9 + C 6 / 8 * u ^ 10 + C 7 / 8 * u ^ 11) +
        (-(C 2) / 48 * u ^ 8 - C 3 / 48 * u ^ 9 - C 4 / 48 * u ^ 10 -
         C 5 / 48 * u ^ 11 - C 6 / 48 * u ^ 12 - C 7 / 48 * u ^ 13) := by
      dsimp only [P, Q, Dsum]
      simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add, D]
      ring
    have hsplit : Real.exp (-(u ^ 2) / 2) * h s - Dsum =
        Real.exp (-(u ^ 2) / 2) * (h s - P) + (Real.exp (-(u ^ 2) / 2) - Q) * P + (P * Q - Dsum) := by ring
    have h1 : |Real.exp (-(u ^ 2) / 2) * (h s - P)| ≤ (rem : ℝ) / S := by
      rw [abs_mul, abs_of_pos (Real.exp_pos _)]
      calc Real.exp (-(u ^ 2) / 2) * |h s - P| ≤ 1 * ((rem : ℝ) / S) :=
            mul_le_mul hex1 (happrox s hs) (abs_nonneg _) zero_le_one
        _ = (rem : ℝ) / S := one_mul _
    obtain ⟨hR2, hR3, hR4, hR5, hR6, hR7, hR8, hR9, hR10, hR11, hR12, hR13⟩ := pow_le_rchain (R := R)
    have hCabs : ∀ p : Fin 8, |C p.val| ≤ ((C_ivs p).maxAbs : ℝ) / S := fun p => (hC p).abs_le_maxAbs
    have hterm : ∀ {c : ℝ} {cm Rm k : ℕ} {n : ℕ},
        0 < k → |c| ≤ (cm : ℝ) / S → ((R : ℝ) / S) ^ n ≤ (Rm : ℝ) / S →
        |c / (k : ℝ) * u ^ n| ≤ ((ndivUp (nmulUp cm Rm) k : ℕ) : ℝ) / S := by
      intro c cm Rm k n hk hc hRn
      rw [abs_mul, abs_div, abs_pow, abs_of_pos (Nat.cast_pos.mpr hk : (0 : ℝ) < k)]
      have hu_n : |u| ^ n ≤ (Rm : ℝ) / S := (pow_le_pow_left₀ (abs_nonneg u) hxs n).trans hRn
      have hprod : |c| * |u| ^ n ≤ ((nmulUp cm Rm : ℕ) : ℝ) / S :=
        (mul_le_mul hc hu_n (by positivity) (by positivity)).trans (le_nmulUp cm Rm)
      calc |c| / (k : ℝ) * |u| ^ n = (|c| * |u| ^ n) / (k : ℝ) := by ring
        _ ≤ (((nmulUp cm Rm : ℕ) : ℝ) / S) / (k : ℝ) := div_le_div_of_nonneg_right hprod (Nat.cast_nonneg k)
        _ ≤ _ := le_ndivUp (nmulUp cm Rm) hk
    have hP_bd : |P| ≤
        (((Nat.add (Nat.add (Nat.add (C_ivs 0).maxAbs (nmulUp (C_ivs 1).maxAbs R))
          (Nat.add (nmulUp (C_ivs 2).maxAbs (nmulUp R R)) (nmulUp (C_ivs 3).maxAbs (nmulUp (nmulUp R R) R))))
          (Nat.add (Nat.add (nmulUp (C_ivs 4).maxAbs (nmulUp (nmulUp R R) (nmulUp R R)))
            (nmulUp (C_ivs 5).maxAbs (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) R)))
          (Nat.add (nmulUp (C_ivs 6).maxAbs (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp R R)))
            (nmulUp (C_ivs 7).maxAbs (nmulUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp R R)) R)))) : ℕ) : ℝ) / S) := by
      have hp_t : ∀ {c : ℝ} {cm Rm n : ℕ}, |c| ≤ (cm : ℝ) / S → ((R : ℝ) / S) ^ n ≤ (Rm : ℝ) / S →
          |c * u ^ n| ≤ ((nmulUp cm Rm : ℕ) : ℝ) / S := fun hc hRn => by
        rw [abs_mul, abs_pow]
        exact (mul_le_mul hc ((pow_le_pow_left₀ (abs_nonneg u) hxs _).trans hRn) (by positivity) (by positivity)).trans
          (le_nmulUp _ _)
      dsimp only [P]
      simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add, pow_zero, mul_one,
        Nat.add_eq, Nat.cast_add, add_div]
      have h0 : |C 0| ≤ ((C_ivs 0).maxAbs : ℝ) / S := hCabs 0
      have h1' : |C 1 * u ^ 1| ≤ ((nmulUp (C_ivs 1).maxAbs R : ℕ) : ℝ) / S :=
        hp_t (hCabs 1) (by rw [pow_one])
      have h2' : |C 2 * u ^ 2| ≤ ((nmulUp (C_ivs 2).maxAbs (nmulUp R R) : ℕ) : ℝ) / S := hp_t (hCabs 2) hR2
      have h3' : |C 3 * u ^ 3| ≤ ((nmulUp (C_ivs 3).maxAbs (nmulUp (nmulUp R R) R) : ℕ) : ℝ) / S := hp_t (hCabs 3) hR3
      have h4' : |C 4 * u ^ 4| ≤ ((nmulUp (C_ivs 4).maxAbs (nmulUp (nmulUp R R) (nmulUp R R)) : ℕ) : ℝ) / S := hp_t (hCabs 4) hR4
      have h5' : |C 5 * u ^ 5| ≤ ((nmulUp (C_ivs 5).maxAbs (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) R) : ℕ) : ℝ) / S := hp_t (hCabs 5) hR5
      have h6' : |C 6 * u ^ 6| ≤ ((nmulUp (C_ivs 6).maxAbs (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp R R)) : ℕ) : ℝ) / S := hp_t (hCabs 6) hR6
      have h7' : |C 7 * u ^ 7| ≤ ((nmulUp (C_ivs 7).maxAbs (nmulUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp R R)) R) : ℕ) : ℝ) / S := hp_t (hCabs 7) hR7
      have habs7 := abs_add_le (C 0 + C 1 * u ^ 1 + C 2 * u ^ 2 + C 3 * u ^ 3 + C 4 * u ^ 4 + C 5 * u ^ 5 + C 6 * u ^ 6) (C 7 * u ^ 7)
      have habs6 := abs_add_le (C 0 + C 1 * u ^ 1 + C 2 * u ^ 2 + C 3 * u ^ 3 + C 4 * u ^ 4 + C 5 * u ^ 5) (C 6 * u ^ 6)
      have habs5 := abs_add_le (C 0 + C 1 * u ^ 1 + C 2 * u ^ 2 + C 3 * u ^ 3 + C 4 * u ^ 4) (C 5 * u ^ 5)
      have habs4 := abs_add_le (C 0 + C 1 * u ^ 1 + C 2 * u ^ 2 + C 3 * u ^ 3) (C 4 * u ^ 4)
      have habs3 := abs_add_le (C 0 + C 1 * u ^ 1 + C 2 * u ^ 2) (C 3 * u ^ 3)
      have habs2 := abs_add_le (C 0 + C 1 * u ^ 1) (C 2 * u ^ 2)
      have habs1 := abs_add_le (C 0) (C 1 * u ^ 1)
      linarith
    have h2 : |(Real.exp (-(u ^ 2) / 2) - Q) * P| ≤
        ((nmulUp (Nat.add (Nat.add (Nat.add (C_ivs 0).maxAbs (nmulUp (C_ivs 1).maxAbs R))
          (Nat.add (nmulUp (C_ivs 2).maxAbs (nmulUp R R)) (nmulUp (C_ivs 3).maxAbs (nmulUp (nmulUp R R) R))))
          (Nat.add (Nat.add (nmulUp (C_ivs 4).maxAbs (nmulUp (nmulUp R R) (nmulUp R R)))
            (nmulUp (C_ivs 5).maxAbs (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) R)))
          (Nat.add (nmulUp (C_ivs 6).maxAbs (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp R R)))
            (nmulUp (C_ivs 7).maxAbs (nmulUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp R R)) R)))))
          (ndivUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R))) 192) : ℕ) : ℝ) / S := by
      rw [abs_mul, mul_comm]
      have hQerr : |Real.exp (-(u ^ 2) / 2) - Q| ≤
          ((ndivUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R))) 192 : ℕ) : ℝ) / S := by
        refine (abs_exp_neg_half_sq_sub_Q hxs1).trans ?_
        have hu8 : |u| ^ 8 ≤ ((nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R)) : ℕ) : ℝ) / S :=
          (pow_le_pow_left₀ (abs_nonneg u) hxs 8).trans hR8
        exact (div_le_div_of_nonneg_right hu8 (by norm_num : (0 : ℝ) ≤ 192)).trans
          (by simpa using le_ndivUp _ (by norm_num : 0 < 192))
      exact (mul_le_mul hP_bd hQerr (abs_nonneg _) (by positivity)).trans (le_nmulUp _ _)
    have h3 : |P * Q - Dsum| ≤
        ((Nat.add (Nat.add (Nat.add (ndivUp (nmulUp (C_ivs 6).maxAbs (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R)))) 2)
            (ndivUp (nmulUp (C_ivs 7).maxAbs (nmulUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R))) R)) 2))
          (Nat.add (Nat.add (ndivUp (nmulUp (C_ivs 4).maxAbs (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R)))) 8)
            (ndivUp (nmulUp (C_ivs 5).maxAbs (nmulUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R))) R)) 8))
            (Nat.add (ndivUp (nmulUp (C_ivs 6).maxAbs (nmulUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R))) (nmulUp R R))) 8)
            (ndivUp (nmulUp (C_ivs 7).maxAbs (nmulUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R))) (nmulUp (nmulUp R R) R))) 8))))
          (Nat.add (Nat.add (Nat.add (ndivUp (nmulUp (C_ivs 2).maxAbs (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R)))) 48)
            (ndivUp (nmulUp (C_ivs 3).maxAbs (nmulUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R))) R)) 48))
            (ndivUp (nmulUp (C_ivs 4).maxAbs (nmulUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R))) (nmulUp R R))) 48))
          (Nat.add (Nat.add (ndivUp (nmulUp (C_ivs 5).maxAbs (nmulUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R))) (nmulUp (nmulUp R R) R))) 48)
            (ndivUp (nmulUp (C_ivs 6).maxAbs (nmulUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R))) (nmulUp (nmulUp R R) (nmulUp R R)))) 48))
            (ndivUp (nmulUp (C_ivs 7).maxAbs (nmulUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp (nmulUp R R) (nmulUp R R))) (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) R))) 48))) : ℕ) : ℝ) / S := by
      rw [hQdiff]
      have ha1 : |C 6 / 2 * u ^ 8| ≤ _ := hterm (k := 2) (by norm_num) (hCabs 6) hR8
      have ha2 : |C 7 / 2 * u ^ 9| ≤ _ := hterm (k := 2) (by norm_num) (hCabs 7) hR9
      have hb1 : |C 4 / 8 * u ^ 8| ≤ _ := hterm (k := 8) (by norm_num) (hCabs 4) hR8
      have hb2 : |C 5 / 8 * u ^ 9| ≤ _ := hterm (k := 8) (by norm_num) (hCabs 5) hR9
      have hb3 : |C 6 / 8 * u ^ 10| ≤ _ := hterm (k := 8) (by norm_num) (hCabs 6) hR10
      have hb4 : |C 7 / 8 * u ^ 11| ≤ _ := hterm (k := 8) (by norm_num) (hCabs 7) hR11
      have hc1 : |C 2 / 48 * u ^ 8| ≤ _ := hterm (k := 48) (by norm_num) (hCabs 2) hR8
      have hc2 : |C 3 / 48 * u ^ 9| ≤ _ := hterm (k := 48) (by norm_num) (hCabs 3) hR9
      have hc3 : |C 4 / 48 * u ^ 10| ≤ _ := hterm (k := 48) (by norm_num) (hCabs 4) hR10
      have hc4 : |C 5 / 48 * u ^ 11| ≤ _ := hterm (k := 48) (by norm_num) (hCabs 5) hR11
      have hc5 : |C 6 / 48 * u ^ 12| ≤ _ := hterm (k := 48) (by norm_num) (hCabs 6) hR12
      have hc6 : |C 7 / 48 * u ^ 13| ≤ _ := hterm (k := 48) (by norm_num) (hCabs 7) hR13
      simp only [Nat.add_eq, Nat.cast_add, add_div]
      have t1 := abs_add_le (-(C 6) / 2 * u ^ 8 - C 7 / 2 * u ^ 9 +
          (C 4 / 8 * u ^ 8 + C 5 / 8 * u ^ 9 + C 6 / 8 * u ^ 10 + C 7 / 8 * u ^ 11))
          (-(C 2) / 48 * u ^ 8 - C 3 / 48 * u ^ 9 - C 4 / 48 * u ^ 10 - C 5 / 48 * u ^ 11 - C 6 / 48 * u ^ 12 - C 7 / 48 * u ^ 13)
      have t2 := abs_add_le (-(C 6) / 2 * u ^ 8 - C 7 / 2 * u ^ 9)
          (C 4 / 8 * u ^ 8 + C 5 / 8 * u ^ 9 + C 6 / 8 * u ^ 10 + C 7 / 8 * u ^ 11)
      have t3 : |-(C 6) / 2 * u ^ 8 - C 7 / 2 * u ^ 9| ≤ |C 6 / 2 * u ^ 8| + |C 7 / 2 * u ^ 9| := by
        have heq : -(C 6) / 2 * u ^ 8 = -(C 6 / 2 * u ^ 8) := by ring
        rw [heq]
        have := abs_sub (-(C 6 / 2 * u ^ 8)) (C 7 / 2 * u ^ 9)
        rwa [abs_neg] at this
      have t4 : |C 4 / 8 * u ^ 8 + C 5 / 8 * u ^ 9 + C 6 / 8 * u ^ 10 + C 7 / 8 * u ^ 11| ≤
          |C 4 / 8 * u ^ 8| + |C 5 / 8 * u ^ 9| + |C 6 / 8 * u ^ 10| + |C 7 / 8 * u ^ 11| := by
        linarith [abs_add_le (C 4 / 8 * u ^ 8 + C 5 / 8 * u ^ 9 + C 6 / 8 * u ^ 10) (C 7 / 8 * u ^ 11),
                  abs_add_le (C 4 / 8 * u ^ 8 + C 5 / 8 * u ^ 9) (C 6 / 8 * u ^ 10),
                  abs_add_le (C 4 / 8 * u ^ 8) (C 5 / 8 * u ^ 9)]
      have t5 : |-(C 2) / 48 * u ^ 8 - C 3 / 48 * u ^ 9 - C 4 / 48 * u ^ 10 - C 5 / 48 * u ^ 11 - C 6 / 48 * u ^ 12 - C 7 / 48 * u ^ 13| ≤
          |C 2 / 48 * u ^ 8| + |C 3 / 48 * u ^ 9| + |C 4 / 48 * u ^ 10| + |C 5 / 48 * u ^ 11| + |C 6 / 48 * u ^ 12| + |C 7 / 48 * u ^ 13| := by
        have h1' : |-(C 2) / 48 * u ^ 8| = |C 2 / 48 * u ^ 8| := by
          have : -(C 2) / 48 * u ^ 8 = -(C 2 / 48 * u ^ 8) := by ring
          rw [this, abs_neg]
        linarith [abs_sub (-(C 2) / 48 * u ^ 8 - C 3 / 48 * u ^ 9 - C 4 / 48 * u ^ 10 - C 5 / 48 * u ^ 11 - C 6 / 48 * u ^ 12) (C 7 / 48 * u ^ 13),
                  abs_sub (-(C 2) / 48 * u ^ 8 - C 3 / 48 * u ^ 9 - C 4 / 48 * u ^ 10 - C 5 / 48 * u ^ 11) (C 6 / 48 * u ^ 12),
                  abs_sub (-(C 2) / 48 * u ^ 8 - C 3 / 48 * u ^ 9 - C 4 / 48 * u ^ 10) (C 5 / 48 * u ^ 11),
                  abs_sub (-(C 2) / 48 * u ^ 8 - C 3 / 48 * u ^ 9) (C 4 / 48 * u ^ 10),
                  abs_sub (-(C 2) / 48 * u ^ 8) (C 3 / 48 * u ^ 9)]
      linarith
    rw [hsplit]
    have htri : |Real.exp (-(u ^ 2) / 2) * (h s - P) + (Real.exp (-(u ^ 2) / 2) - Q) * P + (P * Q - Dsum)| ≤
        |Real.exp (-(u ^ 2) / 2) * (h s - P)| + |(Real.exp (-(u ^ 2) / 2) - Q) * P| + |P * Q - Dsum| :=
      (abs_add_le _ _).trans (add_le_add_right (abs_add_le _ _) _)
    refine htri.trans ?_
    unfold expConvRem
    simp only [Nat.add_eq, Nat.cast_add, add_div] at h2 h3 ⊢
    linarith

/-! ### Section 3: `UBinParams.Has`, `mkUBinParams`, `fusedEvalVal_sound`, `fusedEvalBox_sound` -/

/-- Exact validity predicate for `UBinParams` at `(M, u)`. -/
def UBinHas (P : UBinParams) (M u : ℝ) : Prop :=
  P.M.Has M ∧ 0 < M ∧
  P.u_iv.Has u ∧
  P.du_iv.Has (u - P.u_m.toReal) ∧
  P.one_p_u.Has (1 + u) ∧ 0 < 1 + u ∧
  P.inv1u.Has (1 / (1 + u)) ∧
  P.inv_one_p_um.Has (1 / (1 + P.u_m.toReal)) ∧ 0 < 1 + P.u_m.toReal ∧
  P.alpha_p_2c.Has (P.alpha.toReal + 0.4) ∧
  P.twoC_um.Has (0.4 * P.u_m.toReal) ∧
  P.c_q2_du2.Has (0.5 * (P.alpha.toReal ^ 2 - (P.alpha.toReal + 0.4) ^ 2) * (u - P.u_m.toReal) ^ 2) ∧
  P.u_m_div_M.Has ((1 + u) * Real.exp (-(u - P.u_m.toReal) / (1 + P.u_m.toReal)) / M) ∧
  P.M_div_u_m.Has (M / ((1 + u) * Real.exp (-(u - P.u_m.toReal) / (1 + P.u_m.toReal))))

/-- Pure computable constructor of `UBinParams` from `(M_iv, u_m, half_step, alpha)`. -/
def mkUBinParams (M_iv : Iv) (u_m : SN) (half_step : ℕ) (alpha : SN) : Bool × UBinParams :=
  let du_iv := Iv.symm half_step
  let u_iv := (Iv.pt u_m).add du_iv
  let one_p_u := Iv.one.add u_iv
  let one_p_um := Iv.one.add (Iv.pt u_m)
  let ok1 := posOkB M_iv && posOkB one_p_u && posOkB one_p_um
  let inv1u := Iv.one.divPos one_p_u
  let inv_one_p_um := Iv.one.divPos one_p_um
  let r_iv := du_iv.mul inv_one_p_um
  -- Bound (1+r)*exp(-r) using one_add_mul_exp_neg_bounds on [r_lo, r_hi] with r_lo ≤ 0 ≤ r_hi:
  let r_lo_iv := Iv.pt r_iv.lo
  let r_hi_iv := Iv.pt r_iv.hi
  let ok2 := r_iv.lo.neg && !r_iv.hi.neg && expOkB r_lo_iv.neg.hi && expOkB r_hi_iv.neg.hi
  let g_lo := ((Iv.one.add r_lo_iv).mul r_lo_iv.neg.exp).lo
  let g_hi := ((Iv.one.add r_hi_iv).mul r_hi_iv.neg.exp).lo
  let q_corr : Iv := ⟨SN.min g_lo g_hi, SN.one⟩
  let num_q := one_p_um.mul q_corr
  let ok3 := posOkB num_q
  let u_m_div_M := num_q.divPos M_iv
  let M_div_u_m := M_iv.divPos num_q
  let alpha_p_2c := (Iv.pt alpha).add twoC
  let twoC_um := twoC.mul (Iv.pt u_m)
  let c_q2_du2 := ((Iv.pt halfSN).mul ((Iv.pt alpha).sq.sub alpha_p_2c.sq)).mul du_iv.sq
  (ok1 && ok2 && ok3,
   ⟨u_m, du_iv, u_iv, one_p_u, inv1u, inv_one_p_um, q_corr, alpha, alpha_p_2c,
    twoC_um, c_q2_du2, u_m_div_M, M_div_u_m, M_iv⟩)

theorem mkUBinParams_sound {M_iv : Iv} {u_m alpha : SN} {half_step : ℕ} {M u : ℝ}
    (hM : M_iv.Has M) (hu : |u - u_m.toReal| ≤ (half_step : ℝ) / S)
    (hok : (mkUBinParams M_iv u_m half_step alpha).1 = true) :
    UBinHas (mkUBinParams M_iv u_m half_step alpha).2 M u := by
  unfold mkUBinParams at hok ⊢
  simp only [Bool.and_eq_true] at hok
  obtain ⟨⟨⟨⟨hM_pos, h1u_pos⟩, h1um_pos⟩, ⟨⟨⟨hrlo_neg, hrhi_nn⟩, hexp1⟩, hexp2⟩⟩, hnum_pos⟩ := hok
  have hdu : (Iv.symm half_step).Has (u - u_m.toReal) := by
    have h := abs_le.mp hu
    exact ⟨by simp [Iv.symm, SN.toReal_negOf]; linarith, by simp [Iv.symm, SN.toReal_pos]; linarith⟩
  have hu_iv : ((Iv.pt u_m).add (Iv.symm half_step)).Has u := by
    simpa only [add_sub_cancel] using (Iv.Has.pt (a := u_m)).add hdu
  have h1u : (Iv.one.add ((Iv.pt u_m).add (Iv.symm half_step))).Has (1 + u) := Iv.Has.one.add hu_iv
  have h1um : (Iv.one.add (Iv.pt u_m)).Has (1 + u_m.toReal) := Iv.Has.one.add Iv.Has.pt
  have hpos_of : ∀ {I : Iv} {x : ℝ}, posOkB I = true → I.Has x → 0 < x := fun {I x} hp hx => by
    unfold posOkB at hp; simp only [Bool.and_eq_true, Bool.not_eq_true', Nat.blt_eq] at hp
    have hlo : I.lo.toReal = (I.lo.mag : ℝ) / S := by simp [SN.toReal, hp.1.1.1]
    exact lt_of_lt_of_le (div_pos (Nat.cast_pos.mpr hp.1.1.2) S_pos) (hlo ▸ hx.1)
  have hM_gt : 0 < M := hpos_of hM_pos hM
  have h1u_gt : 0 < 1 + u := hpos_of h1u_pos h1u
  have h1um_gt : 0 < 1 + u_m.toReal := hpos_of h1um_pos h1um
  have hinv1u : (Iv.one.divPos (Iv.one.add ((Iv.pt u_m).add (Iv.symm half_step)))).Has (1 / (1 + u)) :=
    Iv.Has.one.divPos h1u h1u_pos
  have hinv1um : (Iv.one.divPos (Iv.one.add (Iv.pt u_m))).Has (1 / (1 + u_m.toReal)) :=
    Iv.Has.one.divPos h1um h1um_pos
  -- q_corr encloses (1+r)*exp(-r) where r = (u - u_m) / (1 + u_m):
  let r_iv := (Iv.symm half_step).mul (Iv.one.divPos (Iv.one.add (Iv.pt u_m)))
  have hr : r_iv.Has ((u - u_m.toReal) / (1 + u_m.toReal)) := by
    simpa [div_eq_mul_inv] using hdu.mul hinv1um
  have hrlo_le : r_iv.lo.toReal ≤ 0 := by
    dsimp only [r_iv]
    rw [SN.toReal, if_pos hrlo_neg]
    exact neg_nonpos.mpr (by positivity)
  have hrhi_ge : 0 ≤ r_iv.hi.toReal := by
    have : r_iv.hi.neg = false := Bool.eq_false_iff.mpr (by simpa using hrhi_nn)
    simp [SN.toReal, this]; positivity
  have hq_bds := one_add_mul_exp_neg_bounds hrlo_le hrhi_ge ⟨hr.1, hr.2⟩
  have hg_lo : ((Iv.one.add (Iv.pt r_iv.lo)).mul (Iv.pt r_iv.lo).neg.exp).Has
      ((1 + r_iv.lo.toReal) * Real.exp (-r_iv.lo.toReal)) :=
    (Iv.Has.one.add Iv.Has.pt).mul (Iv.Has.pt.neg.exp ((expOkB_iff _).mp hexp1))
  have hg_hi : ((Iv.one.add (Iv.pt r_iv.hi)).mul (Iv.pt r_iv.hi).neg.exp).Has
      ((1 + r_iv.hi.toReal) * Real.exp (-r_iv.hi.toReal)) :=
    (Iv.Has.one.add Iv.Has.pt).mul (Iv.Has.pt.neg.exp ((expOkB_iff _).mp hexp2))
  have hq_corr : (⟨SN.min ((Iv.one.add (Iv.pt r_iv.lo)).mul (Iv.pt r_iv.lo).neg.exp).lo
      ((Iv.one.add (Iv.pt r_iv.hi)).mul (Iv.pt r_iv.hi).neg.exp).lo, SN.one⟩ : Iv).Has
      ((1 + (u - u_m.toReal) / (1 + u_m.toReal)) * Real.exp (-((u - u_m.toReal) / (1 + u_m.toReal)))) :=
    ⟨by rw [SN.toReal_min]; exact (min_le_min hg_lo.1 hg_hi.1).trans hq_bds.1,
     by rw [SN.toReal_one]; exact hq_bds.2⟩
  have hnum_eq : (1 + u_m.toReal) * ((1 + (u - u_m.toReal) / (1 + u_m.toReal)) *
      Real.exp (-((u - u_m.toReal) / (1 + u_m.toReal)))) =
      (1 + u) * Real.exp (-(u - u_m.toReal) / (1 + u_m.toReal)) := by
    have h1 : (1 + u_m.toReal) * (1 + (u - u_m.toReal) / (1 + u_m.toReal)) = 1 + u := by
      field_simp [h1um_gt.ne']; ring
    have h2 : -((u - u_m.toReal) / (1 + u_m.toReal)) = -(u - u_m.toReal) / (1 + u_m.toReal) := by ring
    rw [← mul_assoc, h1, h2]
  have hnum := hnum_eq ▸ h1um.mul hq_corr
  have hap2c : ((Iv.pt alpha).add twoC).Has (alpha.toReal + 0.4) := Iv.Has.pt.add twoC_sound
  dsimp only
  refine ⟨hM, hM_gt, hu_iv, hdu, h1u, h1u_gt, hinv1u, hinv1um, h1um_gt, hap2c,
    twoC_sound.mul Iv.Has.pt, ?_, hnum.divPos hM hM_pos, hM.divPos hnum hnum_pos⟩
  have hhalf : (Iv.pt halfSN).Has (0.5 : ℝ) := by rw [← halfSN_eq]; exact Iv.Has.pt
  exact (hhalf.mul ((Iv.Has.pt (a := alpha)).sq.sub hap2c.sq)).mul hdu.sq

/-- Exact fused real integrands as functions of `yt : ℝ` (`yA = yt + α*(u-u_m)`, `yB = yA + 0.4*u`). -/
noncomputable def yAFn (α um u yt : ℝ) : ℝ := yt + α * (u - um)
noncomputable def yBFn (α um u yt : ℝ) : ℝ := yt + 0.4 * um + (α + 0.4) * (u - um)

theorem yBFn_eq (α um u yt : ℝ) : yBFn α um u yt = yAFn α um u yt + 2 * 0.2 * u := by
  unfold yBFn yAFn; ring

theorem yAFn_eq_yBFn_sub (α um u yt : ℝ) : yAFn α um u yt = yBFn α um u yt - 2 * 0.2 * u := by
  unfold yBFn yAFn; ring

/-- Exact `y`-shift `u`-cancellation identity for the log-ratio! -/
theorem fused_ratio_eq {a b : ℝ → ℝ} (c0A c0B M u um α yt : ℝ)
    (hM : 0 < M) (_h1um : 0 < 1 + um) (hZA : 0 < Z_fn a c0A (yAFn α um u yt)) :
    let yA := yAFn α um u yt
    let yB := yBFn α um u yt
    let dA0 := yt - c0A
    let dB0 := yt + 0.4 * um - c0B
    let du := u - um
    let P_val := (1 + u) * Real.exp (-du / (1 + um)) / M * (Z_fn b c0B yB / Z_fn a c0A yA)
    let Q_val := 0.5 * (dA0 ^ 2 - dB0 ^ 2) + (dA0 * α - dB0 * (α + 0.4) + 1 / (1 + um)) * du +
      0.5 * (α ^ 2 - (α + 0.4) ^ 2) * du ^ 2
    ((1 + u) * den b yB) / (M * den a yA) = P_val * Real.exp Q_val := by
  intro yA yB dA0 dB0 du P_val Q_val
  rw [den_eq_phi_mul_Z_fn c0A yA, den_eq_phi_mul_Z_fn c0B yB, phi_eq, phi_eq]
  have hpi : (√(2 * Real.pi))⁻¹ ≠ 0 := inv_ne_zero (Real.sqrt_pos.mpr (by positivity)).ne'
  have hZne : Z_fn a c0A yA ≠ 0 := hZA.ne'
  have hexp_eq : Real.exp (-((yB - c0B) ^ 2) / 2) / Real.exp (-((yA - c0A) ^ 2) / 2) =
      Real.exp (-du / (1 + um)) * Real.exp Q_val := by
    rw [← Real.exp_sub, ← Real.exp_add]
    congr 1
    dsimp only [yA, yB, yAFn, yBFn, dA0, dB0, du, Q_val]
    have h1 : 1 / (1 + um) * (u - um) = (u - um) / (1 + um) := by ring
    ring
  dsimp only [P_val]
  calc ((1 + u) * ((√(2 * Real.pi))⁻¹ * Real.exp (-((yB - c0B) ^ 2) / 2) * Z_fn b c0B yB)) /
        (M * ((√(2 * Real.pi))⁻¹ * Real.exp (-((yA - c0A) ^ 2) / 2) * Z_fn a c0A yA))
      = ((1 + u) / M) * (Z_fn b c0B yB / Z_fn a c0A yA) *
        (Real.exp (-((yB - c0B) ^ 2) / 2) / Real.exp (-((yA - c0A) ^ 2) / 2)) := by
        field_simp [hM.ne', hpi, hZne, (Real.exp_pos _).ne']
    _ = ((1 + u) / M) * (Z_fn b c0B yB / Z_fn a c0A yA) * (Real.exp (-du / (1 + um)) * Real.exp Q_val) := by
        rw [hexp_eq]
    _ = _ := by ring

/-- Exact fused real integrands (the 4 scalar integrands + 8 polynomial coefficients for A and B). -/
noncomputable def igNegDrB (M : ℝ) (a b : ℝ → ℝ) (u α um yt : ℝ) : ℝ :=
  (-2) * hBFn M 0.2 a b u (yBFn α um u yt) * (dhBFn M 0.2 a b u (yBFn α um u yt) * den b (yBFn α um u yt))

noncomputable def igAvgGB (M : ℝ) (a b : ℝ → ℝ) (u α um yt : ℝ) : ℝ :=
  0.5 * (hBFn M 0.2 a b u (yBFn α um u yt) ^ 2 * (yBFn α um u yt - solo b (yBFn α um u yt)) -
    2 * hBFn M 0.2 a b u (yBFn α um u yt) * (1 - varSolo b (yBFn α um u yt))) * den b (yBFn α um u yt)

noncomputable def igAvgDGA (M : ℝ) (a b : ℝ → ℝ) (u α um yt : ℝ) : ℝ :=
  M * dhAFn M 0.2 a b u (yAFn α um u yt) *
    (hAFn M 0.2 a b u (yAFn α um u yt) * (yAFn α um u yt - solo a (yAFn α um u yt)) -
      (1 - varSolo a (yAFn α um u yt))) * den a (yAFn α um u yt)

noncomputable def igAvgDGB (M : ℝ) (a b : ℝ → ℝ) (u α um yt : ℝ) : ℝ :=
  dhBFn M 0.2 a b u (yBFn α um u yt) *
    (hBFn M 0.2 a b u (yBFn α um u yt) * (yBFn α um u yt - solo b (yBFn α um u yt)) -
      (1 - varSolo b (yBFn α um u yt))) * den b (yBFn α um u yt)

noncomputable def polyCoeff (base A0 yc : ℝ) (p : Fin 8) : ℝ :=
  let b0 := A0 * yc - 1
  let b1 := -(A0 + yc)
  match p.val with
  | 0 => base * b0
  | 1 => base * (b1 + b0 * yc)
  | 2 => base * (1 + b1 * yc + b0 * yc ^ 2 / 2)
  | 3 => base * (yc + b1 * yc ^ 2 / 2 + b0 * yc ^ 3 / 6)
  | 4 => base * (yc ^ 2 / 2 + b1 * yc ^ 3 / 6 + b0 * yc ^ 4 / 24)
  | 5 => base * (yc ^ 3 / 6 + b1 * yc ^ 4 / 24 + b0 * yc ^ 5 / 120)
  | 6 => base * (yc ^ 4 / 24 + b1 * yc ^ 5 / 120)
  | _ => base * (yc ^ 5 / 120)

noncomputable def igCA (M : ℝ) (a b : ℝ → ℝ) (c0A u α um : ℝ) (p : Fin 8) (yt : ℝ) : ℝ :=
  let yA := yAFn α um u yt
  let base := M * dhAFn M 0.2 a b u yA * den a yA / Z_fn a c0A yA
  let A0 := hAFn M 0.2 a b u yA + solo a yA - c0A
  polyCoeff base A0 (yA - c0A) p

noncomputable def igCB (M : ℝ) (a b : ℝ → ℝ) (c0B u α um : ℝ) (p : Fin 8) (yt : ℝ) : ℝ :=
  let yB := yBFn α um u yt
  let base := dhBFn M 0.2 a b u yB * den b yB / Z_fn b c0B yB
  let B0 := hBFn M 0.2 a b u yB + solo b yB - c0B
  polyCoeff base B0 (yB - c0B) p

/-- Algebraic identity: `∑_{p<8} polyCoeff base A0 yc p * x^p = base * ((A0 - x)*(yc - x) - 1) * ∑_{j<6} (yc*x)^j / j!`. -/
theorem sum_polyCoeff_eq (base A0 yc x : ℝ) :
    ∑ p : Fin 8, polyCoeff base A0 yc p * x ^ p.val =
      base * ((A0 - x) * (yc - x) - 1) * ∑ j ∈ Finset.range 6, (yc * x) ^ j / (Nat.factorial j : ℝ) := by
  simp only [Fin.sum_univ_eight, Fin.val_zero, Fin.val_one, Fin.val_two, polyCoeff,
    Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add, Nat.factorial]
  norm_num
  ring

/-- Soundness of scalar-only midpoint evaluator `fusedEvalVal`! -/
theorem fusedEvalVal_sound {BA BB : BandData} {P : UBinParams} {a b : ℝ → ℝ} {M u yt : ℝ} {ytI : Iv}
    (hBA : BA.Has a) (hBB : BB.Has b) (hP : UBinHas P M u) (hyt : ytI.Has yt)
    (hok : (fusedEvalVal BA BB P ytI).ok = true) :
    let out := fusedEvalVal BA BB P ytI
    let α := P.alpha.toReal
    let um := P.u_m.toReal
    out.neg_drB.Has (igNegDrB M a b u α um yt) ∧
    out.avg_GB.Has (igAvgGB M a b u α um yt) ∧
    out.avg_dGA.Has (igAvgDGA M a b u α um yt) ∧
    out.avg_dGB.Has (igAvgDGB M a b u α um yt) ∧
    out.CA0.Has (igCA M a b BA.c0.toReal u α um 0 yt) ∧
    out.CA1.Has (igCA M a b BA.c0.toReal u α um 1 yt) ∧
    out.CA2.Has (igCA M a b BA.c0.toReal u α um 2 yt) ∧
    out.CA3.Has (igCA M a b BA.c0.toReal u α um 3 yt) ∧
    out.CA4.Has (igCA M a b BA.c0.toReal u α um 4 yt) ∧
    out.CB0.Has (igCB M a b BB.c0.toReal u α um 0 yt) ∧
    out.CB1.Has (igCB M a b BB.c0.toReal u α um 1 yt) ∧
    out.CB2.Has (igCB M a b BB.c0.toReal u α um 2 yt) ∧
    out.CB3.Has (igCB M a b BB.c0.toReal u α um 3 yt) ∧
    out.CB4.Has (igCB M a b BB.c0.toReal u α um 4 yt) := by
  obtain ⟨hM, hMpos, hu_iv, hdu, h1u, h1upos, hinv1u, hinv1um, h1umpos, hap2c, h2cum, hq2, humM, hMum⟩ := hP
  obtain ⟨la, ra, ha⟩ := hBA.1
  obtain ⟨lb, rb, hb⟩ := hBB.1
  let α := P.alpha.toReal; let um := P.u_m.toReal
  let yA := yAFn α um u yt; let yB := yBFn α um u yt
  have hyA_iv : (ytI.add ((Iv.pt P.alpha).mul P.du_iv)).Has yA := hyt.add (Iv.Has.pt.mul hdu)
  have hyB_iv : ((ytI.add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv)).Has yB :=
    (hyt.add h2cum).add (hap2c.mul hdu)
  unfold fusedEvalVal at hok ⊢
  dsimp only at hok ⊢
  simp only [Bool.and_eq_true, Nat.blt_eq] at hok
  obtain ⟨⟨⟨⟨hexpA, hexpB⟩, hZA_pos⟩, hZB_pos⟩, hsig_ok⟩ := hok
  obtain ⟨hZA, hsoloA, hvarA⟩ := soloVal_sound hBA hyA_iv hexpA hZA_pos
  obtain ⟨hZB, hsoloB, hvarB⟩ := soloVal_sound hBB hyB_iv hexpB hZB_pos
  have hycA : ((ytI.add ((Iv.pt P.alpha).mul P.du_iv)).sub (Iv.pt BA.c0)).Has (yA - BA.c0.toReal) :=
    hyA_iv.sub Iv.Has.pt
  have hycB : (((ytI.add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv)).sub (Iv.pt BB.c0)).Has (yB - BB.c0.toReal) :=
    hyB_iv.sub Iv.Has.pt
  have hnegHalf : (Iv.pt negHalfSN).Has (-0.5 : ℝ) := by rw [← negHalfSN_eq]; exact Iv.Has.pt
  have hHalf : (Iv.pt halfSN).Has (0.5 : ℝ) := by rw [← halfSN_eq]; exact Iv.Has.pt
  have hTwo : (Iv.pt twoSN).Has (2 : ℝ) := by rw [← twoSN_eq]; exact Iv.Has.pt
  have hNegTwo : (Iv.pt negTwoSN).Has (-2 : ℝ) := by rw [← negTwoSN_eq]; exact Iv.Has.pt
  -- Exponential of negative square: hi.neg = true automatically!
  have hsq_neg_ok : ∀ (I : Iv), (((Iv.pt negHalfSN).mul I.sq).hi.neg = true ∨
      0 < expNegDn (((Iv.pt negHalfSN).mul I.sq).hi.mag)) := fun I => by
    left
    have hsq_lo : I.sq.lo.neg = false := by unfold Iv.sq; dsimp only; split_ifs <;> rfl
    have hsq_hi : I.sq.hi.neg = false := by unfold Iv.sq; dsimp only; split_ifs <;> rfl
    unfold Iv.mul Iv.pt
    simp only [negHalfSN, SN.negOf, hsq_lo, hsq_hi, Bool.not_true, Bool.not_false,
      Bool.and_false, Bool.and_true, ↓reduceIte, SN.mulUp]
    simp
  have hdenA : ((((Iv.pt negHalfSN).mul ((ytI.add ((Iv.pt P.alpha).mul P.du_iv)).sub (Iv.pt BA.c0)).sq).exp.mul invS2Pi).mul
      (soloVal BA (ytI.add ((Iv.pt P.alpha).mul P.du_iv))).1).Has (den a yA) := by
    rw [den_eq_phi_mul_Z_fn BA.c0.toReal yA, phi_eq]
    have hex : -((yA - BA.c0.toReal) ^ 2) / 2 = -0.5 * (yA - BA.c0.toReal) ^ 2 := by ring
    rw [hex, mul_comm (√(2 * Real.pi))⁻¹]
    have hinv : (√(2 * Real.pi))⁻¹ = 1 / √(2 * Real.pi) := (one_div _).symm
    rw [hinv]
    exact (((hnegHalf.mul hycA.sq).exp (hsq_neg_ok _)).mul invS2Pi_sound).mul hZA
  have hdenB : ((((Iv.pt negHalfSN).mul (((ytI.add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv)).sub (Iv.pt BB.c0)).sq).exp.mul invS2Pi).mul
      (soloVal BB ((ytI.add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv))).1).Has (den b yB) := by
    rw [den_eq_phi_mul_Z_fn BB.c0.toReal yB, phi_eq]
    have hex : -((yB - BB.c0.toReal) ^ 2) / 2 = -0.5 * (yB - BB.c0.toReal) ^ 2 := by ring
    rw [hex, mul_comm (√(2 * Real.pi))⁻¹]
    have hinv : (√(2 * Real.pi))⁻¹ = 1 / √(2 * Real.pi) := (one_div _).symm
    rw [hinv]
    exact (((hnegHalf.mul hycB.sq).exp (hsq_neg_ok _)).mul invS2Pi_sound).mul hZB
  -- Sigmoid via fused_ratio_eq:
  have hdA0 : (ytI.sub (Iv.pt BA.c0)).Has (yt - BA.c0.toReal) := hyt.sub Iv.Has.pt
  have hdB0 : ((ytI.add P.twoC_um).sub (Iv.pt BB.c0)).Has (yt + 0.4 * um - BB.c0.toReal) :=
    (hyt.add h2cum).sub Iv.Has.pt
  have hclin := ((hdA0.mul (Iv.Has.pt (a := P.alpha))).sub (hdB0.mul hap2c)).add hinv1um
  have hquad := ((hHalf.mul (hdA0.sq.sub hdB0.sq)).add (hclin.mul hdu)).add hq2
  let P_val := (1 + u) * Real.exp (-(u - um) / (1 + um)) / M * (Z_fn b BB.c0.toReal yB / Z_fn a BA.c0.toReal yA)
  have hZA_gt := Z_fn_pos ha BA.c0.toReal yA
  have hZB_gt := Z_fn_pos hb BB.c0.toReal yB
  have hPval_pos : 0 < P_val := by positivity
  have hpref := humM.mul (hZB.divPos hZA hZA_pos)
  have hprefInv : (P.M_div_u_m.mul ((soloVal BA (ytI.add ((Iv.pt P.alpha).mul P.du_iv))).1.divPos
      (soloVal BB ((ytI.add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv))).1)).Has P_val⁻¹ := by
    have heq : P_val⁻¹ = M / ((1 + u) * Real.exp (-(u - um) / (1 + um))) *
        (Z_fn a BA.c0.toReal yA / Z_fn b BB.c0.toReal yB) := by
      dsimp only [P_val]; field_simp [hMpos.ne', h1upos.ne', (Real.exp_pos _).ne', hZA_gt.ne', hZB_gt.ne']
    rw [heq]; exact hMum.mul (hZA.divPos hZB hZB_pos)
  have hsig := sigmoidSafeVal_sound hpref hprefInv hPval_pos hquad hsig_ok
  have hratio := fused_ratio_eq (a := a) (b := b) BA.c0.toReal BB.c0.toReal M u um α yt hMpos h1umpos hZA_gt
  have hda_pos := den_pos ha yA
  have hdb_pos := den_pos hb yB
  have hden_tot : 0 < M * den a yA + (1 + u) * den b yB := add_pos (mul_pos hMpos hda_pos) (mul_pos h1upos hdb_pos)
  let Q_val := 0.5 * ((yt - BA.c0.toReal) ^ 2 - (yt + 0.4 * um - BB.c0.toReal) ^ 2) +
    ((yt - BA.c0.toReal) * α - (yt + 0.4 * um - BB.c0.toReal) * (α + 0.4) + 1 / (1 + um)) * (u - um) +
    0.5 * (α ^ 2 - (α + 0.4) ^ 2) * (u - um) ^ 2
  have hwB_eq : P_val * Real.exp Q_val / (1 + P_val * Real.exp Q_val) = wBA M 0.2 a b u yA := by
    rw [← hratio]
    unfold wBA; rw [← yBFn_eq α um u yt]
    dsimp only [yA, yB]
    have hda' : den a (yAFn α um u yt) ≠ 0 := hda_pos.ne'
    have htot' : M * den a (yAFn α um u yt) + (1 + u) * den b (yBFn α um u yt) ≠ 0 := hden_tot.ne'
    field_simp [hMpos.ne', hda', htot']
  have hwA_eq : 1 - P_val * Real.exp Q_val / (1 + P_val * Real.exp Q_val) = wAA M 0.2 a b u yA := by
    rw [hwB_eq]; unfold wAA wBA
    rw [← yBFn_eq α um u yt]
    dsimp only [yA, yB]
    have htot' : M * den a (yAFn α um u yt) + (1 + u) * den b (yBFn α um u yt) ≠ 0 := hden_tot.ne'
    field_simp [htot']; ring
  have hwA_has := hwA_eq ▸ hsig.1
  have hwB_has := hwB_eq ▸ hsig.2
  have hwAB_eq : wAB M 0.2 a b u yB = wAA M 0.2 a b u yA := by
    unfold wAB wAA; rw [← yAFn_eq_yBFn_sub α um u yt, ← yBFn_eq α um u yt]
  have hwBB_eq : wBB M 0.2 a b u yB = wBA M 0.2 a b u yA := by
    unfold wBB wBA; rw [← yAFn_eq_yBFn_sub α um u yt, ← yBFn_eq α um u yt]
  -- Tight intersection: M * wBA * denA = (1 + u) * wAA * denB!
  have hMwB_eq : (1 + u) * wAA M 0.2 a b u yA * den b yB = M * wBA M 0.2 a b u yA * den a yA := by
    unfold wAA wBA; rw [← yBFn_eq α um u yt]; ring
  have hMwB_denA := ((hM.mul hwB_has).mul hdenA).inter (hMwB_eq ▸ ((h1u.mul hwA_has).mul hdenB))
  have hwA_denB_eq : M * wBA M 0.2 a b u yA * den a yA * (1 / (1 + u)) = wAB M 0.2 a b u yB * den b yB := by
    rw [hwAB_eq, ← hMwB_eq]; field_simp [h1upos.ne']
  have hwA_denB := hwA_denB_eq ▸ hMwB_denA.mul hinv1u
  -- gap, hA, hB, dhA, dhB:
  let gap_v := (solo b yB - 0.4 * u) - solo a yA
  have hgap := (hsoloB.sub (twoC_sound.mul hu_iv)).sub hsoloA
  have hhA_eq : wBA M 0.2 a b u yA * gap_v = hAFn M 0.2 a b u yA := by
    unfold hAFn; rw [← yBFn_eq α um u yt]; dsimp only [gap_v]; ring
  have hhB_eq : -(wAA M 0.2 a b u yA) * gap_v = hBFn M 0.2 a b u yB := by
    unfold hBFn; rw [hwAB_eq, ← yAFn_eq_yBFn_sub α um u yt]; dsimp only [gap_v]; ring
  have hhA := hhA_eq ▸ hwB_has.mul hgap
  have hhB := hhB_eq ▸ hwA_has.neg.mul hgap
  have h1mvB := Iv.Has.one.sub hvarB
  have h1mvA := Iv.Has.one.sub hvarA
  have hyBsB := hyB_iv.sub hsoloB
  have hyAsA := hyA_iv.sub hsoloA
  have hdhA_fac := (negTwoC_sound.mul h1mvB).add ((hwA_has.mul hgap).mul (hinv1u.sub (twoC_sound.mul hyBsB)))
  have hdhB_fac := (twoC_sound.mul h1mvA).add ((hwB_has.mul hgap).mul (hinv1u.sub (twoC_sound.mul hyAsA)))
  have hMdhA_eq : M * wBA M 0.2 a b u yA * den a yA *
      (-0.4 * (1 - varSolo b yB) + wAA M 0.2 a b u yA * gap_v * (1 / (1 + u) - 0.4 * (yB - solo b yB))) =
      M * dhAFn M 0.2 a b u yA * den a yA := by
    unfold dhAFn; rw [← yBFn_eq α um u yt]; dsimp only [gap_v, one_div]; ring
  have hdhB_eq : wAB M 0.2 a b u yB * den b yB *
      (0.4 * (1 - varSolo a yA) + wBA M 0.2 a b u yA * gap_v * (1 / (1 + u) - 0.4 * (yA - solo a yA))) =
      dhBFn M 0.2 a b u yB * den b yB := by
    unfold dhBFn; rw [hwBB_eq, ← yAFn_eq_yBFn_sub α um u yt]; dsimp only [gap_v, one_div]; ring
  have hMdhA := hMdhA_eq ▸ hMwB_denA.mul hdhA_fac
  have hdhB := hdhB_eq ▸ hwA_denB.mul hdhB_fac
  -- The 4 scalar integrands:
  have h_neg_drB := (hNegTwo.mul hhB).mul hdhB
  have h_avg_GB := by
    have heq : 0.5 * (-(wAB M 0.2 a b u yB * den b yB) * gap_v) *
        (hBFn M 0.2 a b u yB * (yB - solo b yB) - 2 * (1 - varSolo b yB)) = igAvgGB M a b u α um yt := by
      unfold igAvgGB; change _ = 0.5 * (hBFn M 0.2 a b u yB ^ 2 * (yB - solo b yB) -
        2 * hBFn M 0.2 a b u yB * (1 - varSolo b yB)) * den b yB
      have hhB' : hBFn M 0.2 a b u yB = -wAB M 0.2 a b u yB * gap_v := by rw [hwAB_eq, hhB_eq]
      rw [hhB']; ring
    exact heq ▸ (hHalf.mul (hwA_denB.neg.mul hgap)).mul ((hhB.mul hyBsB).sub (hTwo.mul h1mvB))
  have h_avg_dGA := by
    have heq : M * dhAFn M 0.2 a b u yA * den a yA *
        (hAFn M 0.2 a b u yA * (yA - solo a yA) - (1 - varSolo a yA)) = igAvgDGA M a b u α um yt := by
      unfold igAvgDGA; change _ = M * dhAFn M 0.2 a b u yA * (hAFn M 0.2 a b u yA * (yA - solo a yA) - (1 - varSolo a yA)) * den a yA; ring
    exact heq ▸ hMdhA.mul ((hhA.mul hyAsA).sub h1mvA)
  have h_avg_dGB := by
    have heq : dhBFn M 0.2 a b u yB * den b yB *
        (hBFn M 0.2 a b u yB * (yB - solo b yB) - (1 - varSolo b yB)) = igAvgDGB M a b u α um yt := by
      unfold igAvgDGB; change _ = dhBFn M 0.2 a b u yB * (hBFn M 0.2 a b u yB * (yB - solo b yB) - (1 - varSolo b yB)) * den b yB; ring
    exact heq ▸ hdhB.mul ((hhB.mul hyBsB).sub h1mvB)
  -- CA[0..4] and CB[0..4]:
  have hbaseA := hMdhA.divPos hZA hZA_pos
  have hA0 := (hhA.add hsoloA).sub (Iv.Has.pt (a := BA.c0))
  have hb0A := (hA0.mul hycA).sub Iv.Has.one
  have hb1A := (hA0.add hycA).neg
  have hycA2 := hycA.sq
  have hycA3 := (show (yA - BA.c0.toReal) ^ 2 * (yA - BA.c0.toReal) = (yA - BA.c0.toReal) ^ 3 by ring) ▸ hycA2.mul hycA
  have hycA4 := (show ((yA - BA.c0.toReal) ^ 2) ^ 2 = (yA - BA.c0.toReal) ^ 4 by ring) ▸ hycA2.sq
  have hbaseB := hdhB.divPos hZB hZB_pos
  have hB0 := (hhB.add hsoloB).sub (Iv.Has.pt (a := BB.c0))
  have hb0B := (hB0.mul hycB).sub Iv.Has.one
  have hb1B := (hB0.add hycB).neg
  have hycB2 := hycB.sq
  have hycB3 := (show (yB - BB.c0.toReal) ^ 2 * (yB - BB.c0.toReal) = (yB - BB.c0.toReal) ^ 3 by ring) ▸ hycB2.mul hycB
  have hycB4 := (show ((yB - BB.c0.toReal) ^ 2) ^ 2 = (yB - BB.c0.toReal) ^ 4 by ring) ▸ hycB2.sq
  have has_eq : ∀ {I : Iv} {x y : ℝ}, I.Has x → x = y → I.Has y := fun h e => e ▸ h
  refine ⟨h_neg_drB, h_avg_GB, h_avg_dGA, h_avg_dGB, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact has_eq (hbaseA.mul hb0A) (by unfold igCA polyCoeff; dsimp only [yA])
  · exact has_eq (hbaseA.mul (hb1A.add (hb0A.mul hycA))) (by unfold igCA polyCoeff; dsimp only [yA])
  · exact has_eq (hbaseA.mul ((Iv.Has.one.add (hb1A.mul hycA)).add ((hb0A.mul hycA2).divNat (by norm_num : 0 < 2))))
      (by unfold igCA polyCoeff; dsimp only [yA]; norm_num; ring)
  · exact has_eq (hbaseA.mul ((hycA.add ((hb1A.mul hycA2).divNat (by norm_num : 0 < 2))).add ((hb0A.mul hycA3).divNat (by norm_num : 0 < 6))))
      (by unfold igCA polyCoeff; dsimp only [yA]; norm_num; ring)
  · exact has_eq (hbaseA.mul (((hycA2.divNat (by norm_num : 0 < 2)).add ((hb1A.mul hycA3).divNat (by norm_num : 0 < 6))).add ((hb0A.mul hycA4).divNat (by norm_num : 0 < 24))))
      (by unfold igCA polyCoeff; dsimp only [yA]; norm_num; ring)
  · exact has_eq (hbaseB.mul hb0B) (by unfold igCB polyCoeff; dsimp only [yB])
  · exact has_eq (hbaseB.mul (hb1B.add (hb0B.mul hycB))) (by unfold igCB polyCoeff; dsimp only [yB])
  · exact has_eq (hbaseB.mul ((Iv.Has.one.add (hb1B.mul hycB)).add ((hb0B.mul hycB2).divNat (by norm_num : 0 < 2))))
      (by unfold igCB polyCoeff; dsimp only [yB]; norm_num; ring)
  · exact has_eq (hbaseB.mul ((hycB.add ((hb1B.mul hycB2).divNat (by norm_num : 0 < 2))).add ((hb0B.mul hycB3).divNat (by norm_num : 0 < 6))))
      (by unfold igCB polyCoeff; dsimp only [yB]; norm_num; ring)
  · exact has_eq (hbaseB.mul (((hycB2.divNat (by norm_num : 0 < 2)).add ((hb1B.mul hycB3).divNat (by norm_num : 0 < 6))).add ((hb0B.mul hycB4).divNat (by norm_num : 0 < 24))))
      (by unfold igCB polyCoeff; dsimp only [yB]; norm_num; ring)

/-! ### Section 3b: `Jet2` Helpers & `fusedEvalBox_sound` -/

/-- Twice-differentiable + 2nd-derivative enclosure on `[y0, y1]`. -/
def D2Has (d2I : Iv) (f : ℝ → ℝ) (y0 y1 : ℝ) : Prop :=
  (∀ y : ℝ, DifferentiableAt ℝ f y) ∧
  (∀ y : ℝ, DifferentiableAt ℝ (deriv f) y) ∧
  (∀ y ∈ Icc y0 y1, d2I.Has (deriv (deriv f) y))

theorem jet2_toD2 {J : Jet2} {f : ℝ → ℝ} {y0 y1 : ℝ} (h : J.Has f y0 y1) :
    D2Has J.d2 f y0 y1 := ⟨h.1, h.2.1, h.2.2.2.2⟩

theorem jet2_comp_add {J : Jet2} {f : ℝ → ℝ} {y0 y1 shift : ℝ}
    (h : J.Has f (y0 + shift) (y1 + shift)) :
    J.Has (fun y => f (y + shift)) y0 y1 := by
  obtain ⟨hf1, hf2, hfv, hfd1, hfd2⟩ := h
  have hd1 : deriv (fun y => f (y + shift)) = fun y => deriv f (y + shift) := funext fun y => by
    have h1 : HasDerivAt (fun t => t + shift) 1 y := (hasDerivAt_id y).add_const shift
    simpa using ((hf1 (y + shift)).hasDerivAt.comp y h1).deriv
  have hd2 : deriv (deriv (fun y => f (y + shift))) = fun y => deriv (deriv f) (y + shift) := by
    rw [hd1]; ext y
    have h1 : HasDerivAt (fun t => t + shift) 1 y := (hasDerivAt_id y).add_const shift
    simpa using ((hf2 (y + shift)).hasDerivAt.comp y h1).deriv
  refine ⟨fun y => (hf1 (y + shift)).comp y ((differentiableAt_id).add (differentiableAt_const shift)),
    by rw [hd1]; exact fun y => (hf2 (y + shift)).comp y ((differentiableAt_id).add (differentiableAt_const shift)),
    fun y hy => hfv (y + shift) ⟨by linarith [hy.1], by linarith [hy.2]⟩,
    fun y hy => by rw [hd1]; exact hfd1 (y + shift) ⟨by linarith [hy.1], by linarith [hy.2]⟩,
    fun y hy => by rw [hd2]; exact hfd2 (y + shift) ⟨by linarith [hy.1], by linarith [hy.2]⟩⟩

theorem jet2_divNat {J : Jet2} {f : ℝ → ℝ} {y0 y1 : ℝ} {k : ℕ} (hk : 0 < k)
    (h : J.Has f y0 y1) :
    (Jet2.mk (J.v.divNat k) (J.d1.divNat k) (J.d2.divNat k)).Has (fun y => f y / (k : ℝ)) y0 y1 := by
  obtain ⟨hf1, hf2, hfv, hfd1, hfd2⟩ := h
  have hd1 : deriv (fun y => f y / (k : ℝ)) = fun y => deriv f y / (k : ℝ) :=
    funext fun y => ((hf1 y).hasDerivAt.div_const (k : ℝ)).deriv
  have hd2 : deriv (deriv (fun y => f y / (k : ℝ))) = fun y => deriv (deriv f) y / (k : ℝ) := by
    rw [hd1]; exact funext fun y => ((hf2 y).hasDerivAt.div_const (k : ℝ)).deriv
  exact ⟨fun y => (hf1 y).div_const (k : ℝ),
    by rw [hd1]; exact fun y => (hf2 y).div_const (k : ℝ),
    fun y hy => (hfv y hy).divNat hk,
    fun y hy => by rw [hd1]; exact (hfd1 y hy).divNat hk,
    fun y hy => by rw [hd2]; exact (hfd2 y hy).divNat hk⟩

theorem jet2_var_add {I : Iv} {y0 y1 shift : ℝ}
    (hI : ∀ y ∈ Icc y0 y1, I.Has (y + shift)) :
    (Jet2.var I).Has (fun y => y + shift) y0 y1 := by
  have hd1 : deriv (fun y : ℝ => y + shift) = fun _ => 1 := funext fun y =>
    ((hasDerivAt_id y).add_const shift).deriv
  have hd2 : deriv (deriv (fun y : ℝ => y + shift)) = fun _ => 0 := by
    rw [hd1]; exact funext fun y => deriv_const y 1
  exact ⟨fun y => differentiableAt_id.add (differentiableAt_const shift),
    by rw [hd1]; exact fun _ => differentiableAt_const 1,
    hI, fun _ _ => by rw [hd1]; exact Iv.Has.one, fun _ _ => by rw [hd2]; exact Iv.Has.zero⟩

/-- Remainder of degree-6 Taylor expansion of `exp(yc * x)` inside `dGA`/`dGB` integrand. -/
theorem poly_trunc_bound {base A0 yc x : ℝ} {baseM brM Y R : ℕ}
    (hbase : |base| ≤ (baseM : ℝ) / S)
    (hbr : |(A0 - x) * (yc - x) - 1| ≤ (brM : ℝ) / S)
    (hY : |yc| ≤ (Y : ℝ) / S) (hR : |x| ≤ (R : ℝ) / S)
    (hexp : 0 < expNegDn (nmulUp Y R)) :
    |base * ((A0 - x) * (yc - x) - 1) * Real.exp (yc * x) -
      ∑ p : Fin 8, polyCoeff base A0 yc p * x ^ p.val| ≤
      ((nmulUp (nmulUp baseM brM)
        (nmulUp (ndivUp (nmulUp (nmulUp (nmulUp (nmulUp Y Y) (nmulUp Y Y)) (nmulUp Y Y))
          (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp R R))) 720)
          (Iv.expUpSN (SN.pos (nmulUp Y R))).mag) : ℕ) : ℝ) / S := by
  rw [sum_polyCoeff_eq, ← mul_sub]
  have htail := abs_exp_sub_sum_le (yc * x) 6
  have hfact : (Nat.factorial 6 : ℝ) = 720 := by norm_num [Nat.factorial]
  rw [hfact] at htail
  have hYR_nn : (0 : ℝ) ≤ (Y : ℝ) / S * ((R : ℝ) / S) := by positivity
  have hxy : |yc * x| ≤ (Y : ℝ) / S * ((R : ℝ) / S) := by
    rw [abs_mul]; exact mul_le_mul hY hR (abs_nonneg x) (by positivity)
  have hYR_nat : (Y : ℝ) / S * ((R : ℝ) / S) ≤ ((nmulUp Y R : ℕ) : ℝ) / S := le_nmulUp Y R
  have heYR : Real.exp |yc * x| ≤ ((Iv.expUpSN (SN.pos (nmulUp Y R))).mag : ℝ) / S := by
    have h1 := (Real.exp_le_exp.mpr (hxy.trans hYR_nat)).trans
      (Iv.le_expUpSN (SN.pos (nmulUp Y R)) (Or.inr hexp))
    have hneg : (Iv.expUpSN (SN.pos (nmulUp Y R))).neg = false := by
      simp [Iv.expUpSN, SN.pos, Nat.blt_eq.mpr hexp, SN.divPosUp, SN.one]
    simpa [SN.toReal, hneg] using h1
  have hpow6 : ∀ (n : ℕ), ((n : ℝ) / S) ^ 6 ≤
      ((nmulUp (nmulUp (nmulUp n n) (nmulUp n n)) (nmulUp n n) : ℕ) : ℝ) / S := fun n => by
    have h2 : ((n : ℝ) / S) ^ 2 ≤ ((nmulUp n n : ℕ) : ℝ) / S := by rw [sq]; exact le_nmulUp n n
    have h4 : ((n : ℝ) / S) ^ 4 ≤ ((nmulUp (nmulUp n n) (nmulUp n n) : ℕ) : ℝ) / S := by
      calc ((n : ℝ) / S) ^ 4 = ((n : ℝ) / S) ^ 2 * ((n : ℝ) / S) ^ 2 := by ring
        _ ≤ _ := mul_le_mul h2 h2 (by positivity) (by positivity)
        _ ≤ _ := le_nmulUp _ _
    calc ((n : ℝ) / S) ^ 6 = ((n : ℝ) / S) ^ 4 * ((n : ℝ) / S) ^ 2 := by ring
      _ ≤ _ := mul_le_mul h4 h2 (by positivity) (by positivity)
      _ ≤ _ := le_nmulUp _ _
  have hxy6 : |yc * x| ^ 6 ≤
      ((nmulUp (nmulUp (nmulUp (nmulUp Y Y) (nmulUp Y Y)) (nmulUp Y Y))
        (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp R R)) : ℕ) : ℝ) / S := by
    have h1 : |yc * x| ^ 6 ≤ ((Y : ℝ) / S) ^ 6 * ((R : ℝ) / S) ^ 6 := by
      rw [← mul_pow]; exact pow_le_pow_left₀ (abs_nonneg _) hxy 6
    exact h1.trans ((mul_le_mul (hpow6 Y) (hpow6 R) (by positivity) (by positivity)).trans (le_nmulUp _ _))
  have hdiv : |yc * x| ^ 6 / 720 ≤
      ((ndivUp (nmulUp (nmulUp (nmulUp (nmulUp Y Y) (nmulUp Y Y)) (nmulUp Y Y))
        (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp R R))) 720 : ℕ) : ℝ) / S :=
    (div_le_div_of_nonneg_right hxy6 (by norm_num : (0 : ℝ) ≤ 720)).trans
      (by simpa using le_ndivUp _ (by norm_num : 0 < 720))
  have hrem_fac : |Real.exp (yc * x) - ∑ j ∈ Finset.range 6, (yc * x) ^ j / (Nat.factorial j : ℝ)| ≤
      ((nmulUp (ndivUp (nmulUp (nmulUp (nmulUp (nmulUp Y Y) (nmulUp Y Y)) (nmulUp Y Y))
        (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp R R))) 720)
        (Iv.expUpSN (SN.pos (nmulUp Y R))).mag : ℕ) : ℝ) / S :=
    htail.trans ((mul_le_mul hdiv heYR (Real.exp_pos _).le (by positivity)).trans (le_nmulUp _ _))
  have hpre : |base * ((A0 - x) * (yc - x) - 1)| ≤ ((nmulUp baseM brM : ℕ) : ℝ) / S := by
    rw [abs_mul]; exact (mul_le_mul hbase hbr (abs_nonneg _) (by positivity)).trans (le_nmulUp _ _)
  rw [abs_mul]
  exact (mul_le_mul hpre hrem_fac (abs_nonneg _) (by positivity)).trans (le_nmulUp _ _)

set_option maxHeartbeats 600000 in
/-- Soundness of `Jet2` box evaluator `fusedEvalBox` on `yt ∈ [y0, y1]`! -/
theorem fusedEvalBox_sound {BA BB : BandData} {P : UBinParams} {a b : ℝ → ℝ} {M u y0 y1 : ℝ} {ytI : Iv}
    (hBA : BA.Has a) (hBB : BB.Has b) (hP : UBinHas P M u)
    (hyt : ∀ yt ∈ Icc y0 y1, ytI.Has yt)
    (hok : (fusedEvalBox BA BB P ytI).ok = true) :
    let out := fusedEvalBox BA BB P ytI
    let α := P.alpha.toReal
    let um := P.u_m.toReal
    D2Has out.neg_drB_d2 (igNegDrB M a b u α um) y0 y1 ∧
    D2Has out.avg_GB_d2 (igAvgGB M a b u α um) y0 y1 ∧
    D2Has out.avg_dGA_d2 (igAvgDGA M a b u α um) y0 y1 ∧
    D2Has out.avg_dGB_d2 (igAvgDGB M a b u α um) y0 y1 ∧
    (∀ p : Fin 5, D2Has (out.CA_d2 p) (igCA M a b BA.c0.toReal u α um ⟨p.val, by omega⟩) y0 y1) ∧
    (∀ yt ∈ Icc y0 y1, out.CA_hi5.Has (igCA M a b BA.c0.toReal u α um 5 yt)) ∧
    (∀ yt ∈ Icc y0 y1, out.CA_hi6.Has (igCA M a b BA.c0.toReal u α um 6 yt)) ∧
    (∀ yt ∈ Icc y0 y1, out.CA_hi7.Has (igCA M a b BA.c0.toReal u α um 7 yt)) ∧
    (∀ yt ∈ Icc y0 y1, ∀ s ∈ Ioo (0 : ℝ) 1,
      let yA := yAFn α um u yt
      let xA := a s - BA.c0.toReal
      |M * dhAFn M 0.2 a b u yA * den a yA / Z_fn a BA.c0.toReal yA *
        ((hAFn M 0.2 a b u yA + solo a yA - a s) * (yA - a s) - 1) * Real.exp ((yA - BA.c0.toReal) * xA) -
        ∑ p : Fin 8, igCA M a b BA.c0.toReal u α um p yt * xA ^ p.val| ≤ (out.remA : ℝ) / S) ∧
    (∀ p : Fin 5, D2Has (out.CB_d2 p) (igCB M a b BB.c0.toReal u α um ⟨p.val, by omega⟩) y0 y1) ∧
    (∀ yt ∈ Icc y0 y1, out.CB_hi5.Has (igCB M a b BB.c0.toReal u α um 5 yt)) ∧
    (∀ yt ∈ Icc y0 y1, out.CB_hi6.Has (igCB M a b BB.c0.toReal u α um 6 yt)) ∧
    (∀ yt ∈ Icc y0 y1, out.CB_hi7.Has (igCB M a b BB.c0.toReal u α um 7 yt)) ∧
    (∀ yt ∈ Icc y0 y1, ∀ s ∈ Ioo (0 : ℝ) 1,
      let yB := yBFn α um u yt
      let xB := b s - BB.c0.toReal
      |dhBFn M 0.2 a b u yB * den b yB / Z_fn b BB.c0.toReal yB *
        ((hBFn M 0.2 a b u yB + solo b yB - b s) * (yB - b s) - 1) * Real.exp ((yB - BB.c0.toReal) * xB) -
        ∑ p : Fin 8, igCB M a b BB.c0.toReal u α um p yt * xB ^ p.val| ≤ (out.remB : ℝ) / S) := by
  obtain ⟨hM, hMpos, hu_iv, hdu, h1u, h1upos, hinv1u, hinv1um, h1umpos, hap2c, h2cum, hq2, humM, hMum⟩ := hP
  obtain ⟨la, ra, ha⟩ := hBA.1
  obtain ⟨lb, rb, hb⟩ := hBB.1
  let α := P.alpha.toReal; let um := P.u_m.toReal
  let shA := α * (u - um)
  let shB := 0.4 * um + (α + 0.4) * (u - um)
  have hyA_eq : ∀ yt, yAFn α um u yt = yt + shA := fun _ => rfl
  have hyB_eq : ∀ yt, yBFn α um u yt = yt + shB := fun yt => by unfold yBFn; dsimp only [shB]; ring
  have hyA_iv : ∀ y ∈ Icc (y0 + shA) (y1 + shA), (ytI.add ((Iv.pt P.alpha).mul P.du_iv)).Has y := fun y hy => by
    have h1 := hyt (y - shA) ⟨by linarith [hy.1], by linarith [hy.2]⟩
    have h2 : y - shA + P.alpha.toReal * (u - P.u_m.toReal) = y := by dsimp only [shA, α, um]; ring
    exact h2 ▸ h1.add ((Iv.Has.pt (a := P.alpha)).mul hdu)
  have hyB_iv : ∀ y ∈ Icc (y0 + shB) (y1 + shB), ((ytI.add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv)).Has y := fun y hy => by
    have h1 := hyt (y - shB) ⟨by linarith [hy.1], by linarith [hy.2]⟩
    have h2 : (y - shB) + 0.4 * um + (α + 0.4) * (u - um) = y := by dsimp only [shB]; ring
    exact h2 ▸ (h1.add h2cum).add (hap2c.mul hdu)
  unfold fusedEvalBox at hok ⊢
  dsimp only at hok ⊢
  simp only [Bool.and_eq_true, Nat.blt_eq] at hok
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨hexpA, hexpB⟩, hZA_pos⟩, hZB_pos⟩, hZA2_pos⟩, hZB2_pos⟩, hsig_ok⟩, hrA_ok⟩, hrB_ok⟩ := hok
  obtain ⟨hZA0, hsoloA0, hvarA0⟩ := soloJet2_sound hBA hyA_iv hexpA hZA_pos
  obtain ⟨hZB0, hsoloB0, hvarB0⟩ := soloJet2_sound hBB hyB_iv hexpB hZB_pos
  have hZA : (soloJet2 BA _).1.Has (fun yt => Z_fn a BA.c0.toReal (yAFn α um u yt)) y0 y1 := jet2_comp_add hZA0
  have hsoloA : (soloJet2 BA _).2.1.Has (fun yt => solo a (yAFn α um u yt)) y0 y1 := jet2_comp_add hsoloA0
  have hvarA : (soloJet2 BA _).2.2.Has (fun yt => varSolo a (yAFn α um u yt)) y0 y1 := jet2_comp_add hvarA0
  have hZB : (soloJet2 BB ((ytI.add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv))).1.Has (fun yt => Z_fn b BB.c0.toReal (yBFn α um u yt)) y0 y1 := by
    simpa only [← hyB_eq] using jet2_comp_add hZB0
  have hsoloB : (soloJet2 BB ((ytI.add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv))).2.1.Has (fun yt => solo b (yBFn α um u yt)) y0 y1 := by
    simpa only [← hyB_eq] using jet2_comp_add hsoloB0
  have hvarB : (soloJet2 BB ((ytI.add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv))).2.2.Has (fun yt => varSolo b (yBFn α um u yt)) y0 y1 := by
    simpa only [← hyB_eq] using jet2_comp_add hvarB0
  have hyA_j : (Jet2.var (ytI.add ((Iv.pt P.alpha).mul P.du_iv))).Has (yAFn α um u) y0 y1 :=
    jet2_var_add fun yt hyt' => hyA_iv (yt + shA) ⟨by linarith [hyt'.1], by linarith [hyt'.2]⟩
  have hyB_j : (Jet2.var ((ytI.add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv))).Has (yBFn α um u) y0 y1 := by
    simpa only [← hyB_eq] using
      jet2_var_add (I := (ytI.add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv)) (y0 := y0) (y1 := y1) (shift := shB)
        fun yt hyt' => hyB_iv (yt + shB) ⟨by linarith [hyt'.1], by linarith [hyt'.2]⟩
  have hycA_j := hyA_j.sub (Jet2.Has.const (Iv.Has.pt (a := BA.c0)))
  have hycB_j := hyB_j.sub (Jet2.Has.const (Iv.Has.pt (a := BB.c0)))
  have hnegHalf : (Iv.pt negHalfSN).Has (-0.5 : ℝ) := by rw [← negHalfSN_eq]; exact Iv.Has.pt
  have hHalf : (Iv.pt halfSN).Has (0.5 : ℝ) := by rw [← halfSN_eq]; exact Iv.Has.pt
  have hTwo : (Iv.pt twoSN).Has (2 : ℝ) := by rw [← twoSN_eq]; exact Iv.Has.pt
  have hNegTwo : (Iv.pt negTwoSN).Has (-2 : ℝ) := by rw [← negTwoSN_eq]; exact Iv.Has.pt
  have hsq_neg_ok : ∀ (I : Iv), (((Iv.pt negHalfSN).mul I.sq).hi.neg = true ∨
      0 < expNegDn (((Iv.pt negHalfSN).mul I.sq).hi.mag)) := fun I => by
    left
    have hsq_lo : I.sq.lo.neg = false := by unfold Iv.sq; dsimp only; split_ifs <;> rfl
    have hsq_hi : I.sq.hi.neg = false := by unfold Iv.sq; dsimp only; split_ifs <;> rfl
    unfold Iv.mul Iv.pt
    simp only [negHalfSN, SN.negOf, hsq_lo, hsq_hi, Bool.not_true, Bool.not_false,
      Bool.and_false, Bool.and_true, ↓reduceIte, SN.mulUp]
    simp
  have hdenA1 := (((Jet2.Has.const hnegHalf).mul hycA_j.sq).exp (hsq_neg_ok _)).mul ((Jet2.Has.const invS2Pi_sound).mul hZA)
  have hdenA_eq : (fun yt => Real.exp (-0.5 * (yAFn α um u yt - BA.c0.toReal) ^ 2) *
      (1 / √(2 * Real.pi) * Z_fn a BA.c0.toReal (yAFn α um u yt))) = fun yt => den a (yAFn α um u yt) := by
    ext yt
    rw [den_eq_phi_mul_Z_fn BA.c0.toReal (yAFn α um u yt), phi_eq]
    have hex : -((yAFn α um u yt - BA.c0.toReal) ^ 2) / 2 = -0.5 * (yAFn α um u yt - BA.c0.toReal) ^ 2 := by ring
    rw [hex, one_div]; ring
  have hdenA := hdenA_eq ▸ hdenA1
  have hdenB1 := (((Jet2.Has.const hnegHalf).mul hycB_j.sq).exp (hsq_neg_ok _)).mul ((Jet2.Has.const invS2Pi_sound).mul hZB)
  have hdenB_eq : (fun yt => Real.exp (-0.5 * (yBFn α um u yt - BB.c0.toReal) ^ 2) *
      (1 / √(2 * Real.pi) * Z_fn b BB.c0.toReal (yBFn α um u yt))) = fun yt => den b (yBFn α um u yt) := by
    ext yt
    rw [den_eq_phi_mul_Z_fn BB.c0.toReal (yBFn α um u yt), phi_eq]
    have hex : -((yBFn α um u yt - BB.c0.toReal) ^ 2) / 2 = -0.5 * (yBFn α um u yt - BB.c0.toReal) ^ 2 := by ring
    rw [hex, one_div]; ring
  have hdenB := hdenB_eq ▸ hdenB1
  -- gap Jet2 and log-ratio L(yt):
  have hgap_j := (hsoloB.sub (Jet2.Has.const (twoC_sound.mul hu_iv))).sub hsoloA
  let P_fn : ℝ → ℝ := fun yt =>
    (1 + u) * Real.exp (-(u - um) / (1 + um)) / M * (Z_fn b BB.c0.toReal (yBFn α um u yt) / Z_fn a BA.c0.toReal (yAFn α um u yt))
  let Q_fn : ℝ → ℝ := fun yt =>
    0.5 * ((yt - BA.c0.toReal) ^ 2 - (yt + 0.4 * um - BB.c0.toReal) ^ 2) +
      ((yt - BA.c0.toReal) * α - (yt + 0.4 * um - BB.c0.toReal) * (α + 0.4) + 1 / (1 + um)) * (u - um) +
      0.5 * (α ^ 2 - (α + 0.4) ^ 2) * (u - um) ^ 2
  have hP_pos : ∀ yt, 0 < P_fn yt := fun yt => by
    have := Z_fn_pos ha BA.c0.toReal (yAFn α um u yt)
    have := Z_fn_pos hb BB.c0.toReal (yBFn α um u yt)
    dsimp only [P_fn]; positivity
  have hL_eq : (fun yt => Real.log (P_fn yt) + Q_fn yt) =
      fun yt => Real.log ((1 + u) * den b (yBFn α um u yt) / (M * den a (yAFn α um u yt))) := by
    ext yt
    rw [fused_ratio_eq BA.c0.toReal BB.c0.toReal M u um α yt hMpos h1umpos (Z_fn_pos ha BA.c0.toReal _),
        Real.log_mul (hP_pos yt).ne' (Real.exp_pos _).ne', Real.log_exp]
  have hL_deriv : ∀ yt, HasDerivAt (fun t => Real.log (P_fn t) + Q_fn t)
      (solo b (yBFn α um u yt) - 0.4 * u - solo a (yAFn α um u yt)) yt := fun yt => by
    rw [hL_eq]
    have hda := den_pos ha (yAFn α um u yt)
    have hdb := den_pos hb (yBFn α um u yt)
    have hdA : HasDerivAt (fun t => den a (yAFn α um u t))
        (-(yAFn α um u yt - solo a (yAFn α um u yt)) * den a (yAFn α um u yt)) yt := by
      have h1 : HasDerivAt (fun t => t + shA) 1 yt := (hasDerivAt_id yt).add_const shA
      simpa [hyA_eq] using (hasDerivAt_den ha (yAFn α um u yt)).comp yt h1
    have hdB : HasDerivAt (fun t => den b (yBFn α um u t))
        (-(yBFn α um u yt - solo b (yBFn α um u yt)) * den b (yBFn α um u yt)) yt := by
      have h1 : HasDerivAt (yBFn α um u) 1 yt :=
        (funext fun t => (hyB_eq t).symm) ▸ ((hasDerivAt_id yt).add_const shB)
      simpa using (hasDerivAt_den hb (yBFn α um u yt)).comp yt h1
    have hlogB := (hdB.const_mul (1 + u)).log (mul_pos h1upos hdb).ne'
    have hlogA := (hdA.const_mul M).log (mul_pos hMpos hda).ne'
    have hlog_eq : (fun t => Real.log ((1 + u) * den b (yBFn α um u t) / (M * den a (yAFn α um u t)))) =
        fun t => Real.log ((1 + u) * den b (yBFn α um u t)) - Real.log (M * den a (yAFn α um u t)) := by
      ext t; exact Real.log_div (mul_pos h1upos (den_pos hb _)).ne' (mul_pos hMpos (den_pos ha _)).ne'
    rw [hlog_eq]
    refine (hlogB.sub hlogA).congr_deriv ?_
    have hsub : yBFn α um u yt - yAFn α um u yt = 0.4 * u := by rw [yBFn_eq]; ring
    field_simp [hMpos.ne', h1upos.ne', hda.ne', hdb.ne']; linarith
  have hL_d1 : deriv (fun t => Real.log (P_fn t) + Q_fn t) =
      fun yt => solo b (yBFn α um u yt) - 0.4 * u - solo a (yAFn α um u yt) :=
    funext fun yt => (hL_deriv yt).deriv
  have hL_d2_at : ∀ yt, HasDerivAt (deriv (fun t => Real.log (P_fn t) + Q_fn t))
      (varSolo b (yBFn α um u yt) - varSolo a (yAFn α um u yt)) yt := fun yt => by
    rw [hL_d1]
    have hsA : HasDerivAt (fun t => solo a (yAFn α um u t)) (varSolo a (yAFn α um u yt)) yt := by
      have h1 : HasDerivAt (fun t => t + shA) 1 yt := (hasDerivAt_id yt).add_const shA
      simpa [hyA_eq] using (hasDerivAt_solo ha (yAFn α um u yt)).comp yt h1
    have hsB : HasDerivAt (fun t => solo b (yBFn α um u t)) (varSolo b (yBFn α um u yt)) yt := by
      have h1 : HasDerivAt (yBFn α um u) 1 yt :=
        (funext fun t => (hyB_eq t).symm) ▸ ((hasDerivAt_id yt).add_const shB)
      simpa using (hasDerivAt_solo hb (yBFn α um u yt)).comp yt h1
    exact (hsB.sub_const (0.4 * u)).sub hsA
  have hL_d2 : deriv (deriv (fun t => Real.log (P_fn t) + Q_fn t)) =
      fun yt => varSolo b (yBFn α um u yt) - varSolo a (yAFn α um u yt) :=
    funext fun yt => (hL_d2_at yt).deriv
  have hP_has : ∀ yt ∈ Icc y0 y1, (P.u_m_div_M.mul ((soloJet2 BB _).1.v.divPos (soloJet2 BA _).1.v)).Has (P_fn yt) :=
    fun yt hyt' => humM.mul ((hZB.2.2.1 yt hyt').divPos (hZA.2.2.1 yt hyt') hZA_pos)
  have hPinv_has : ∀ yt ∈ Icc y0 y1, (P.M_div_u_m.mul ((soloJet2 BA _).1.v.divPos (soloJet2 BB _).1.v)).Has (P_fn yt)⁻¹ :=
    fun yt hyt' => by
      have heq : (P_fn yt)⁻¹ = M / ((1 + u) * Real.exp (-(u - um) / (1 + um))) *
          (Z_fn a BA.c0.toReal (yAFn α um u yt) / Z_fn b BB.c0.toReal (yBFn α um u yt)) := by
        dsimp only [P_fn]
        field_simp [hMpos.ne', h1upos.ne', (Real.exp_pos _).ne', (Z_fn_pos ha BA.c0.toReal _).ne', (Z_fn_pos hb BB.c0.toReal _).ne']
      rw [heq]; exact hMum.mul ((hZA.2.2.1 yt hyt').divPos (hZB.2.2.1 yt hyt') hZB_pos)
  have hQ_has : ∀ yt ∈ Icc y0 y1, _ := fun yt hyt' => by
    have hdA0 := (hyt yt hyt').sub (Iv.Has.pt (a := BA.c0))
    have hdB0 := ((hyt yt hyt').add h2cum).sub (Iv.Has.pt (a := BB.c0))
    have hclin := ((hdA0.mul (Iv.Has.pt (a := P.alpha))).sub (hdB0.mul hap2c)).add hinv1um
    exact ((hHalf.mul (hdA0.sq.sub hdB0.sq)).add (hclin.mul hdu)).add hq2
  have hsig_j := sigmoidSafeJet2_sound hP_pos (fun yt => (hL_deriv yt).differentiableAt)
    (fun yt => (hL_d2_at yt).differentiableAt) hP_has hPinv_has hQ_has
    (fun yt hyt' => by rw [hL_d1]; exact hgap_j.2.2.1 yt hyt')
    (fun yt hyt' => by rw [hL_d2]; exact (hvarB.2.2.1 yt hyt').sub (hvarA.2.2.1 yt hyt'))
    hsig_ok
  have hwB_eq : (fun yt => P_fn yt * Real.exp (Q_fn yt) / (1 + P_fn yt * Real.exp (Q_fn yt))) =
      fun yt => wBA M 0.2 a b u (yAFn α um u yt) := by
    ext yt
    have hr := fused_ratio_eq (a := a) (b := b) BA.c0.toReal BB.c0.toReal M u um α yt hMpos h1umpos (Z_fn_pos ha BA.c0.toReal _)
    dsimp only [P_fn, Q_fn]; rw [← hr]; unfold wBA; rw [← yBFn_eq α um u yt]
    have hda := den_pos ha (yAFn α um u yt); have hdb := den_pos hb (yBFn α um u yt)
    field_simp [(mul_pos hMpos hda).ne', (add_pos (mul_pos hMpos hda) (mul_pos h1upos hdb)).ne']
  have hwA_eq : (fun yt => 1 - P_fn yt * Real.exp (Q_fn yt) / (1 + P_fn yt * Real.exp (Q_fn yt))) =
      fun yt => wAA M 0.2 a b u (yAFn α um u yt) := by
    ext yt
    rw [congrFun hwB_eq yt]
    unfold wAA wBA; rw [← yBFn_eq α um u yt]
    have hda := den_pos ha (yAFn α um u yt); have hdb := den_pos hb (yBFn α um u yt)
    field_simp [(add_pos (mul_pos hMpos hda) (mul_pos h1upos hdb)).ne']; ring
  have hwA_j : (sigmoidSafeJet2 _ _ _ _ _).2.1.Has (fun yt => wAA M 0.2 a b u (yAFn α um u yt)) y0 y1 := hwA_eq ▸ hsig_j.1
  have hwB_j : (sigmoidSafeJet2 _ _ _ _ _).2.2.Has (fun yt => wBA M 0.2 a b u (yAFn α um u yt)) y0 y1 := hwB_eq ▸ hsig_j.2
  have hwAB_eq : ∀ yt, wAB M 0.2 a b u (yBFn α um u yt) = wAA M 0.2 a b u (yAFn α um u yt) := fun yt => by
    unfold wAB wAA; rw [← yAFn_eq_yBFn_sub α um u yt, ← yBFn_eq α um u yt]
  have hwBB_eq : ∀ yt, wBB M 0.2 a b u (yBFn α um u yt) = wBA M 0.2 a b u (yAFn α um u yt) := fun yt => by
    unfold wBB wBA; rw [← yAFn_eq_yBFn_sub α um u yt, ← yBFn_eq α um u yt]
  have hMwB_eq : (fun yt => (1 + u) * wAA M 0.2 a b u (yAFn α um u yt) * den b (yBFn α um u yt)) =
      fun yt => M * wBA M 0.2 a b u (yAFn α um u yt) * den a (yAFn α um u yt) := by
    ext yt; unfold wAA wBA; rw [← yBFn_eq α um u yt]; ring
  have hMwB_denA_j := (((Jet2.Has.const hM).mul hwB_j).mul hdenA).inter
    (hMwB_eq ▸ (((Jet2.Has.const h1u).mul hwA_j).mul hdenB))
  have hwA_denB_eq : (fun yt => M * wBA M 0.2 a b u (yAFn α um u yt) * den a (yAFn α um u yt) * (1 / (1 + u))) =
      fun yt => wAB M 0.2 a b u (yBFn α um u yt) * den b (yBFn α um u yt) := by
    ext yt; rw [hwAB_eq yt, ← congrFun hMwB_eq yt]; field_simp [h1upos.ne']
  have hwA_denB_j := hwA_denB_eq ▸ hMwB_denA_j.mul (Jet2.Has.const hinv1u)
  have hhA_eq : (fun yt => wBA M 0.2 a b u (yAFn α um u yt) * (solo b (yBFn α um u yt) - 0.4 * u - solo a (yAFn α um u yt))) =
      fun yt => hAFn M 0.2 a b u (yAFn α um u yt) := by
    ext yt; unfold hAFn; rw [← yBFn_eq α um u yt]; ring
  have hhB_eq : (fun yt => -(wAA M 0.2 a b u (yAFn α um u yt)) * (solo b (yBFn α um u yt) - 0.4 * u - solo a (yAFn α um u yt))) =
      fun yt => hBFn M 0.2 a b u (yBFn α um u yt) := by
    ext yt; unfold hBFn; rw [hwAB_eq yt, ← yAFn_eq_yBFn_sub α um u yt]; ring
  have hhA_j := hhA_eq ▸ hwB_j.mul hgap_j
  have hhB_j := hhB_eq ▸ hwA_j.neg.mul hgap_j
  have h1mvB_j := (Jet2.Has.const Iv.Has.one).sub hvarB
  have h1mvA_j := (Jet2.Has.const Iv.Has.one).sub hvarA
  have hyBsB_j := hyB_j.sub hsoloB
  have hyAsA_j := hyA_j.sub hsoloA
  have hdhA_fac_j := ((Jet2.Has.const negTwoC_sound).mul h1mvB_j).add
    ((hwA_j.mul hgap_j).mul ((Jet2.Has.const hinv1u).sub ((Jet2.Has.const twoC_sound).mul hyBsB_j)))
  have hdhB_fac_j := ((Jet2.Has.const twoC_sound).mul h1mvA_j).add
    ((hwB_j.mul hgap_j).mul ((Jet2.Has.const hinv1u).sub ((Jet2.Has.const twoC_sound).mul hyAsA_j)))
  have hMdhA_eq : (fun yt => M * wBA M 0.2 a b u (yAFn α um u yt) * den a (yAFn α um u yt) *
      (-0.4 * (1 - varSolo b (yBFn α um u yt)) + wAA M 0.2 a b u (yAFn α um u yt) *
        (solo b (yBFn α um u yt) - 0.4 * u - solo a (yAFn α um u yt)) *
        (1 / (1 + u) - 0.4 * (yBFn α um u yt - solo b (yBFn α um u yt))))) =
      fun yt => M * dhAFn M 0.2 a b u (yAFn α um u yt) * den a (yAFn α um u yt) := by
    ext yt; unfold dhAFn; rw [← yBFn_eq α um u yt]; simp only [one_div]; ring
  have hdhB_eq : (fun yt => wAB M 0.2 a b u (yBFn α um u yt) * den b (yBFn α um u yt) *
      (0.4 * (1 - varSolo a (yAFn α um u yt)) + wBA M 0.2 a b u (yAFn α um u yt) *
        (solo b (yBFn α um u yt) - 0.4 * u - solo a (yAFn α um u yt)) *
        (1 / (1 + u) - 0.4 * (yAFn α um u yt - solo a (yAFn α um u yt))))) =
      fun yt => dhBFn M 0.2 a b u (yBFn α um u yt) * den b (yBFn α um u yt) := by
    ext yt; unfold dhBFn; rw [hwBB_eq yt, ← yAFn_eq_yBFn_sub α um u yt]; simp only [one_div]; ring
  have hMdhA_j := hMdhA_eq ▸ hMwB_denA_j.mul hdhA_fac_j
  have hdhB_j := hdhB_eq ▸ hwA_denB_j.mul hdhB_fac_j
  have h_neg_drB_j := ((Jet2.Has.const hNegTwo).mul hhB_j).mul hdhB_j
  have h_avg_GB_eq : (fun yt => 0.5 * (-(wAB M 0.2 a b u (yBFn α um u yt) * den b (yBFn α um u yt)) *
      (solo b (yBFn α um u yt) - 0.4 * u - solo a (yAFn α um u yt))) *
      (hBFn M 0.2 a b u (yBFn α um u yt) * (yBFn α um u yt - solo b (yBFn α um u yt)) -
        2 * (1 - varSolo b (yBFn α um u yt)))) = igAvgGB M a b u α um := by
    ext yt; unfold igAvgGB
    have hhB' : hBFn M 0.2 a b u (yBFn α um u yt) =
        -wAB M 0.2 a b u (yBFn α um u yt) * (solo b (yBFn α um u yt) - 0.4 * u - solo a (yAFn α um u yt)) := by
      rw [hwAB_eq yt, ← congrFun hhB_eq yt]
    rw [hhB']; ring
  have h_avg_GB_j := h_avg_GB_eq ▸ (((Jet2.Has.const hHalf).mul (hwA_denB_j.neg.mul hgap_j)).mul
    ((hhB_j.mul hyBsB_j).sub ((Jet2.Has.const hTwo).mul h1mvB_j)))
  have h_avg_dGA_eq : (fun yt => M * dhAFn M 0.2 a b u (yAFn α um u yt) * den a (yAFn α um u yt) *
      (hAFn M 0.2 a b u (yAFn α um u yt) * (yAFn α um u yt - solo a (yAFn α um u yt)) -
        (1 - varSolo a (yAFn α um u yt)))) = igAvgDGA M a b u α um := by
    ext yt; unfold igAvgDGA; ring
  have h_avg_dGA_j := h_avg_dGA_eq ▸ (hMdhA_j.mul ((hhA_j.mul hyAsA_j).sub h1mvA_j))
  have h_avg_dGB_eq : (fun yt => dhBFn M 0.2 a b u (yBFn α um u yt) * den b (yBFn α um u yt) *
      (hBFn M 0.2 a b u (yBFn α um u yt) * (yBFn α um u yt - solo b (yBFn α um u yt)) -
        (1 - varSolo b (yBFn α um u yt)))) = igAvgDGB M a b u α um := by
    ext yt; unfold igAvgDGB; ring
  have h_avg_dGB_j := h_avg_dGB_eq ▸ (hdhB_j.mul ((hhB_j.mul hyBsB_j).sub h1mvB_j))
  -- CA[0..4] as Jet2, CA[5..7] as Iv, remA:
  have hbaseA_j := hMdhA_j.divPos hZA (fun yt => (Z_fn_pos ha BA.c0.toReal _).ne') hZA_pos hZA2_pos
  have hA0_j := (hhA_j.add hsoloA).sub (Jet2.Has.const (Iv.Has.pt (a := BA.c0)))
  have hb0A_j := (hA0_j.mul hycA_j).sub (Jet2.Has.const Iv.Has.one)
  have hb1A_j := (hA0_j.add hycA_j).neg
  have hycA2_j := hycA_j.sq
  have hycA3_j := (show (fun yt => (yAFn α um u yt - BA.c0.toReal) ^ 2 * (yAFn α um u yt - BA.c0.toReal)) =
      fun yt => (yAFn α um u yt - BA.c0.toReal) ^ 3 from funext fun _ => by ring) ▸ hycA2_j.mul hycA_j
  have hycA4_j := (show (fun yt => ((yAFn α um u yt - BA.c0.toReal) ^ 2) ^ 2) =
      fun yt => (yAFn α um u yt - BA.c0.toReal) ^ 4 from funext fun _ => by ring) ▸ hycA2_j.sq
  have hCA0_j := hbaseA_j.mul hb0A_j
  have hCA1_j := hbaseA_j.mul (hb1A_j.add (hb0A_j.mul hycA_j))
  have hCA2_j := hbaseA_j.mul (((Jet2.Has.const Iv.Has.one).add (hb1A_j.mul hycA_j)).add (jet2_divNat (by norm_num : 0 < 2) (hb0A_j.mul hycA2_j)))
  have hCA3_j := hbaseA_j.mul ((hycA_j.add (jet2_divNat (by norm_num : 0 < 2) (hb1A_j.mul hycA2_j))).add (jet2_divNat (by norm_num : 0 < 6) (hb0A_j.mul hycA3_j)))
  have hCA4_j := hbaseA_j.mul (((jet2_divNat (by norm_num : 0 < 2) hycA2_j).add (jet2_divNat (by norm_num : 0 < 6) (hb1A_j.mul hycA3_j))).add (jet2_divNat (by norm_num : 0 < 24) (hb0A_j.mul hycA4_j)))
  -- CB[0..4] as Jet2, CB[5..7] as Iv, remB:
  have hbaseB_j := hdhB_j.divPos hZB (fun yt => (Z_fn_pos hb BB.c0.toReal _).ne') hZB_pos hZB2_pos
  have hB0_j := (hhB_j.add hsoloB).sub (Jet2.Has.const (Iv.Has.pt (a := BB.c0)))
  have hb0B_j := (hB0_j.mul hycB_j).sub (Jet2.Has.const Iv.Has.one)
  have hb1B_j := (hB0_j.add hycB_j).neg
  have hycB2_j := hycB_j.sq
  have hycB3_j := (show (fun yt => (yBFn α um u yt - BB.c0.toReal) ^ 2 * (yBFn α um u yt - BB.c0.toReal)) =
      fun yt => (yBFn α um u yt - BB.c0.toReal) ^ 3 from funext fun _ => by ring) ▸ hycB2_j.mul hycB_j
  have hycB4_j := (show (fun yt => ((yBFn α um u yt - BB.c0.toReal) ^ 2) ^ 2) =
      fun yt => (yBFn α um u yt - BB.c0.toReal) ^ 4 from funext fun _ => by ring) ▸ hycB2_j.sq
  have hCB0_j := hbaseB_j.mul hb0B_j
  have hCB1_j := hbaseB_j.mul (hb1B_j.add (hb0B_j.mul hycB_j))
  have hCB2_j := hbaseB_j.mul (((Jet2.Has.const Iv.Has.one).add (hb1B_j.mul hycB_j)).add (jet2_divNat (by norm_num : 0 < 2) (hb0B_j.mul hycB2_j)))
  have hCB3_j := hbaseB_j.mul ((hycB_j.add (jet2_divNat (by norm_num : 0 < 2) (hb1B_j.mul hycB2_j))).add (jet2_divNat (by norm_num : 0 < 6) (hb0B_j.mul hycB3_j)))
  have hCB4_j := hbaseB_j.mul (((jet2_divNat (by norm_num : 0 < 2) hycB2_j).add (jet2_divNat (by norm_num : 0 < 6) (hb1B_j.mul hycB3_j))).add (jet2_divNat (by norm_num : 0 < 24) (hb0B_j.mul hycB4_j)))
  have d2_eq : ∀ {I : Iv} {f g : ℝ → ℝ}, D2Has I f y0 y1 → f = g → D2Has I g y0 y1 := fun h e => e ▸ h
  have has_eq : ∀ {I : Iv} {x y : ℝ}, I.Has x → x = y → I.Has y := fun h e => e ▸ h
  have symm_has : ∀ {R : ℕ} {x : ℝ}, |x| ≤ (R : ℝ) / S → (Iv.symm R).Has x := fun h => by
    have h1 := abs_le.mp h
    exact ⟨by simp only [Iv.symm, SN.toReal_negOf]; linarith, by simp only [Iv.symm, SN.toReal_pos]; linarith⟩
  have hpow5 : ∀ {I : Iv} {x : ℝ}, I.Has (x ^ 4 * x) → I.Has (x ^ 5) := fun h => has_eq h (by ring)
  refine ⟨jet2_toD2 h_neg_drB_j, jet2_toD2 h_avg_GB_j, jet2_toD2 h_avg_dGA_j, jet2_toD2 h_avg_dGB_j, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro p; rcases p with ⟨p, hp⟩
    match p with
    | 0 => exact d2_eq (jet2_toD2 hCA0_j) (funext fun _ => by unfold igCA polyCoeff; rfl)
    | 1 => exact d2_eq (jet2_toD2 hCA1_j) (funext fun _ => by unfold igCA polyCoeff; rfl)
    | 2 => exact d2_eq (jet2_toD2 hCA2_j) (funext fun _ => by unfold igCA polyCoeff; norm_num; ring)
    | 3 => exact d2_eq (jet2_toD2 hCA3_j) (funext fun _ => by unfold igCA polyCoeff; norm_num; ring)
    | 4 => exact d2_eq (jet2_toD2 hCA4_j) (funext fun _ => by unfold igCA polyCoeff; norm_num; ring)
    | n + 5 => omega
  · intro yt hyt'
    have h5 := hpow5 ((hycA4_j.2.2.1 yt hyt').mul (hycA_j.2.2.1 yt hyt'))
    exact has_eq ((hbaseA_j.2.2.1 yt hyt').mul
      ((((hycA3_j.2.2.1 yt hyt').divNat (by norm_num : 0 < 6)).add (((hb1A_j.2.2.1 yt hyt').mul (hycA4_j.2.2.1 yt hyt')).divNat (by norm_num : 0 < 24))).add
        (((hb0A_j.2.2.1 yt hyt').mul h5).divNat (by norm_num : 0 < 120)))) (by unfold igCA polyCoeff; norm_num; ring)
  · intro yt hyt'
    have h5 := hpow5 ((hycA4_j.2.2.1 yt hyt').mul (hycA_j.2.2.1 yt hyt'))
    exact has_eq ((hbaseA_j.2.2.1 yt hyt').mul
      (((hycA4_j.2.2.1 yt hyt').divNat (by norm_num : 0 < 24)).add (((hb1A_j.2.2.1 yt hyt').mul h5).divNat (by norm_num : 0 < 120))))
      (by unfold igCA polyCoeff; norm_num; ring)
  · intro yt hyt'
    have h5 := hpow5 ((hycA4_j.2.2.1 yt hyt').mul (hycA_j.2.2.1 yt hyt'))
    exact has_eq ((hbaseA_j.2.2.1 yt hyt').mul (h5.divNat (by norm_num : 0 < 120))) (by unfold igCA polyCoeff; norm_num; ring)
  · intro yt hyt' s hs
    have hxA := hBA.2.1 s hs
    have hxA_iv := symm_has hxA
    have hbr_iv := (((hA0_j.2.2.1 yt hyt').sub hxA_iv).mul ((hycA_j.2.2.1 yt hyt').sub hxA_iv)).sub Iv.Has.one
    have hpt := poly_trunc_bound (hbaseA_j.2.2.1 yt hyt').abs_le_maxAbs hbr_iv.abs_le_maxAbs
      (hycA_j.2.2.1 yt hyt').abs_le_maxAbs hxA hrA_ok
    have heq : M * dhAFn M 0.2 a b u (yAFn α um u yt) * den a (yAFn α um u yt) / Z_fn a BA.c0.toReal (yAFn α um u yt) *
        ((hAFn M 0.2 a b u (yAFn α um u yt) + solo a (yAFn α um u yt) - BA.c0.toReal - (a s - BA.c0.toReal)) *
          (yAFn α um u yt - BA.c0.toReal - (a s - BA.c0.toReal)) - 1) =
        M * dhAFn M 0.2 a b u (yAFn α um u yt) * den a (yAFn α um u yt) / Z_fn a BA.c0.toReal (yAFn α um u yt) *
        ((hAFn M 0.2 a b u (yAFn α um u yt) + solo a (yAFn α um u yt) - a s) * (yAFn α um u yt - a s) - 1) := by ring
    dsimp only at hpt ⊢; rw [← heq]; exact hpt
  · intro p; rcases p with ⟨p, hp⟩
    match p with
    | 0 => exact d2_eq (jet2_toD2 hCB0_j) (funext fun _ => by unfold igCB polyCoeff; rfl)
    | 1 => exact d2_eq (jet2_toD2 hCB1_j) (funext fun _ => by unfold igCB polyCoeff; rfl)
    | 2 => exact d2_eq (jet2_toD2 hCB2_j) (funext fun _ => by unfold igCB polyCoeff; norm_num; ring)
    | 3 => exact d2_eq (jet2_toD2 hCB3_j) (funext fun _ => by unfold igCB polyCoeff; norm_num; ring)
    | 4 => exact d2_eq (jet2_toD2 hCB4_j) (funext fun _ => by unfold igCB polyCoeff; norm_num; ring)
    | n + 5 => omega
  · intro yt hyt'
    have h5 := hpow5 ((hycB4_j.2.2.1 yt hyt').mul (hycB_j.2.2.1 yt hyt'))
    exact has_eq ((hbaseB_j.2.2.1 yt hyt').mul
      ((((hycB3_j.2.2.1 yt hyt').divNat (by norm_num : 0 < 6)).add (((hb1B_j.2.2.1 yt hyt').mul (hycB4_j.2.2.1 yt hyt')).divNat (by norm_num : 0 < 24))).add
        (((hb0B_j.2.2.1 yt hyt').mul h5).divNat (by norm_num : 0 < 120)))) (by unfold igCB polyCoeff; norm_num; ring)
  · intro yt hyt'
    have h5 := hpow5 ((hycB4_j.2.2.1 yt hyt').mul (hycB_j.2.2.1 yt hyt'))
    exact has_eq ((hbaseB_j.2.2.1 yt hyt').mul
      (((hycB4_j.2.2.1 yt hyt').divNat (by norm_num : 0 < 24)).add (((hb1B_j.2.2.1 yt hyt').mul h5).divNat (by norm_num : 0 < 120))))
      (by unfold igCB polyCoeff; norm_num; ring)
  · intro yt hyt'
    have h5 := hpow5 ((hycB4_j.2.2.1 yt hyt').mul (hycB_j.2.2.1 yt hyt'))
    exact has_eq ((hbaseB_j.2.2.1 yt hyt').mul (h5.divNat (by norm_num : 0 < 120))) (by unfold igCB polyCoeff; norm_num; ring)
  · intro yt hyt' s hs
    have hxB := hBB.2.1 s hs
    have hxB_iv := symm_has hxB
    have hbr_iv := (((hB0_j.2.2.1 yt hyt').sub hxB_iv).mul ((hycB_j.2.2.1 yt hyt').sub hxB_iv)).sub Iv.Has.one
    have hpt := poly_trunc_bound (hbaseB_j.2.2.1 yt hyt').abs_le_maxAbs hbr_iv.abs_le_maxAbs
      (hycB_j.2.2.1 yt hyt').abs_le_maxAbs hxB hrB_ok
    have heq : dhBFn M 0.2 a b u (yBFn α um u yt) * den b (yBFn α um u yt) / Z_fn b BB.c0.toReal (yBFn α um u yt) *
        ((hBFn M 0.2 a b u (yBFn α um u yt) + solo b (yBFn α um u yt) - BB.c0.toReal - (b s - BB.c0.toReal)) *
          (yBFn α um u yt - BB.c0.toReal - (b s - BB.c0.toReal)) - 1) =
        dhBFn M 0.2 a b u (yBFn α um u yt) * den b (yBFn α um u yt) / Z_fn b BB.c0.toReal (yBFn α um u yt) *
        ((hBFn M 0.2 a b u (yBFn α um u yt) + solo b (yBFn α um u yt) - b s) * (yBFn α um u yt - b s) - 1) := by ring
    dsimp only at hpt ⊢; rw [← heq]; exact hpt

end Witsenhausen.Anchor.Discharge.CalLinksEval

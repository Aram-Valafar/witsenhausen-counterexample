import Discharge.CalLinksDriver

/-! Exact reflection parity for `Nine`, `Eleven`, and `finalFrame`,
interval evaluators for phase Chebyshev polynomials (with algebraic `O(z)` drift cancellation),
and `Jet2` midpoint certification of `BandData.Has (shift C.signal (-δ))` and `M_iv.Has (CA.m / CB.m)`. -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalLinksBands

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver

/-! ### Section 1: Exact Chebyshev Parity & Reflection Reduction for All 3 Frames -/

lemma mode_neg (x : ℝ) (n : ℕ) : Reference.mode (-x) n = (-1 : ℝ) ^ n * Reference.mode x n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [Reference.mode]
  | one => simp [Reference.mode]
  | more n ih0 ih1 =>
    simp only [Reference.mode, ih0, ih1]
    have h1 : (-1 : ℝ) ^ (n + 2) = (-1 : ℝ) ^ n := by ring
    have h2 : (-1 : ℝ) ^ (n + 1) = -((-1 : ℝ) ^ n) := by ring
    rw [h1, h2]; ring

lemma phasePoly_eq_sum (c : Fin 6 → ℤ) (z : ℝ) :
    Reference.phasePoly c z = (∑ k : Fin 6, (c k : ℝ) * Reference.mode z k) / 10 ^ 15 := by
  unfold Reference.phasePoly
  rw [Fin.sum_univ_six]
  change (((c 0 : ℝ) + (c 1 : ℝ) * z + (c 2 : ℝ) * (2 * z ^ 2 - 1) +
    (c 3 : ℝ) * (4 * z ^ 3 - 3 * z) + (c 4 : ℝ) * (8 * z ^ 4 - 8 * z ^ 2 + 1) +
    (c 5 : ℝ) * (16 * z ^ 5 - 20 * z ^ 3 + 5 * z)) / 10 ^ 15) = _
  simp only [Reference.mode]; ring

lemma phasePoly_neg_odd {c : Fin 6 → ℤ} (h : c 0 = 0 ∧ c 2 = 0 ∧ c 4 = 0) (z : ℝ) :
    Reference.phasePoly c (-z) = -Reference.phasePoly c z := by
  rw [phasePoly_eq_sum, phasePoly_eq_sum, ← neg_div, ← Finset.sum_neg_distrib]
  congr 1; refine Finset.sum_congr rfl fun k _ => ?_
  rw [mode_neg]
  fin_cases k
  · simp [h.1]
  · norm_num
  · simp [h.2.1]
  · norm_num
  · simp [h.2.2]
  · norm_num

lemma phasePoly_neg_even {c : Fin 6 → ℤ} (h : c 1 = 0 ∧ c 3 = 0 ∧ c 5 = 0) (z : ℝ) :
    Reference.phasePoly c (-z) = Reference.phasePoly c z := by
  rw [phasePoly_eq_sum, phasePoly_eq_sum]
  congr 1; refine Finset.sum_congr rfl fun k _ => ?_
  rw [mode_neg]
  fin_cases k
  · norm_num
  · simp [h.1]
  · norm_num
  · simp [h.2.1]
  · norm_num
  · simp [h.2.2]

lemma nineEval_neg_odd {c : Fin 10 → ℤ} (h : ∀ k : Fin 10, k.val % 2 = 0 → c k = 0) (z : ℝ) :
    Nine.eval c (-z) = -Nine.eval c z := by
  unfold Nine.eval
  rw [← neg_div, ← Finset.sum_neg_distrib]
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [mode_neg]
  by_cases hp : k.val % 2 = 0
  · simp [h k hp]
  · have hodd : Odd k.val := Nat.odd_iff.mpr (by omega)
    rw [hodd.neg_one_pow]; ring

lemma nineEval_neg_even {c : Fin 10 → ℤ} (h : ∀ k : Fin 10, k.val % 2 = 1 → c k = 0) (z : ℝ) :
    Nine.eval c (-z) = Nine.eval c z := by
  unfold Nine.eval
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [mode_neg]
  by_cases hp : k.val % 2 = 1
  · simp [h k hp]
  · have heven : Even k.val := Nat.even_iff.mpr (by omega)
    rw [heven.neg_one_pow]; ring

/-- Every `F.left i` is `Reflected` to `F.row true i` via `Frame.reflect_value`. -/
lemma reflected_left {n : ℕ} (F : Frame n) (i : Fin (n + 1)) (h : F.prev true i < F.edge true i) :
    Reflected (F.left i) (F.row true i) :=
  ⟨rfl, rfl, F.reflect_value i h⟩

private lemma reflected_row0_of_parity {n : ℕ} (F : Frame n) (h : F.prev true 0 < F.edge true 0)
    (hpar : ∀ j : Fin 16, F.coeff false 0 j = (-1 : ℝ) ^ (j.val + 1) * F.coeff true 0 j) :
    Reflected (F.row false 0) (F.row true 0) := by
  refine ⟨by simp [Frame.row, Frame.prev], by simp [Frame.row, Frame.prev], fun x => ?_⟩
  have hup : (F.row false 0).up (-x) = -(F.row true 0).up x := by
    simp only [Curve.up, Frame.row, Frame.prev, ↓reduceIte, Bool.not_false, Bool.not_true]
    have hpos : 0 < F.edge true 0 - -F.edge false 0 := by simpa [Frame.prev] using sub_pos.mpr h
    have hpos' : F.edge false 0 - -F.edge true 0 = F.edge true 0 - -F.edge false 0 := by ring
    rw [hpos']; field_simp [hpos.ne']; ring
  simp only [Curve.physical]
  rw [hup]; simp only [Frame.row, Bool.false_eq_true, ↓reduceIte]
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [hpar j, mode_neg]
  have hsign : (-1 : ℝ) ^ (j.val + 1) * (-1 : ℝ) ^ j.val = -1 := by
    rw [← pow_add]
    have hodd : Odd (j.val + 1 + j.val) := ⟨j.val, by omega⟩
    exact hodd.neg_one_pow
  calc (-1 : ℝ) ^ (j.val + 1) * F.coeff true 0 j * ((-1 : ℝ) ^ j.val * Reference.mode ((F.row true 0).up x) j)
      = ((-1 : ℝ) ^ (j.val + 1) * (-1 : ℝ) ^ j.val) * (F.coeff true 0 j * Reference.mode ((F.row true 0).up x) j) := by ring
    _ = -(F.coeff true 0 j * Reference.mode ((F.row true 0).up x) j) := by rw [hsign]; ring

lemma reflected_nine_zero (θ : ℝ) (h : (Nine.atPhase θ).prev true 0 < (Nine.atPhase θ).edge true 0) :
    Reflected ((Nine.atPhase θ).row false 0) ((Nine.atPhase θ).row true 0) := by
  refine reflected_row0_of_parity (Nine.atPhase θ) h fun j => ?_
  simp only [Nine.atPhase, outward, Bool.false_eq_true, ↓reduceIte]
  have hz : 16 * (-θ) / 3 = -(16 * θ / 3) := by ring
  rw [hz]
  fin_cases j
  all_goals first
    | (rw [nineEval_neg_odd (by decide)]; norm_num; done)
    | (rw [nineEval_neg_even (by decide)]; norm_num)

lemma reflected_eleven_zero (θ : ℝ) (h : (Eleven.atPhase θ).prev true 0 < (Eleven.atPhase θ).edge true 0) :
    Reflected ((Eleven.atPhase θ).row false 0) ((Eleven.atPhase θ).row true 0) := by
  refine reflected_row0_of_parity (Eleven.atPhase θ) h fun j => ?_
  simp only [Eleven.atPhase, outward, Bool.false_eq_true, ↓reduceIte]
  have hz : 200 * (-θ) = -(200 * θ) := by ring
  rw [hz]
  fin_cases j
  all_goals first
    | (rw [phasePoly_neg_odd (by decide)]; norm_num; done)
    | (rw [phasePoly_neg_even (by decide)]; norm_num)

lemma reflected_final_zero (θ : ℝ) (h : (finalFrame θ).prev true 0 < (finalFrame θ).edge true 0) :
    Reflected ((finalFrame θ).row false 0) ((finalFrame θ).row true 0) := by
  refine reflected_row0_of_parity (finalFrame θ) h fun j => ?_
  simp only [finalFrame, outward, Bool.false_eq_true, ↓reduceIte]
  have hz : 200 * (-θ) = -(200 * θ) := by ring
  rw [hz]
  fin_cases j
  all_goals first
    | (rw [phasePoly_neg_odd (by decide)]; norm_num; done)
    | (rw [phasePoly_neg_even (by decide)]; norm_num)

lemma nine_row_true (θ : ℝ) (i : Fin 5) :
    (Nine.atPhase θ).row true i = (Nine.atPhase (-θ)).row false i := by
  simp only [Frame.row, Frame.prev, Nine.atPhase, outward, Bool.not_true, Bool.not_false,
    Bool.false_eq_true, ↓reduceIte, neg_neg]

lemma eleven_row_true (θ : ℝ) (i : Fin 6) :
    (Eleven.atPhase θ).row true i = (Eleven.atPhase (-θ)).row false i := by
  simp only [Frame.row, Frame.prev, Eleven.atPhase, outward, Bool.not_true, Bool.not_false,
    Bool.false_eq_true, ↓reduceIte, neg_neg]

lemma final_row_true (θ : ℝ) (i : Fin 6) :
    (finalFrame θ).row true i = (finalFrame (-θ)).row false i := by
  simp only [Frame.row, Frame.prev, finalFrame, outward, Bool.not_true, Bool.not_false,
    Bool.false_eq_true, ↓reduceIte, neg_neg]

/-! ### Section 2: Computable Phase & Chebyshev Interval / `Jet2` Evaluators -/

/-- Exact `2^40` enclosure of `(n : ℝ) / 10^15`. -/
def intDiv15Iv (n : ℤ) : Iv :=
  let a := n.natAbs
  let lo := (a * S) / 1000000000000000
  let hi := (a * S + 999999999999999) / 1000000000000000
  if n < 0 then ⟨SN.negOf hi, SN.negOf lo⟩ else ⟨SN.pos lo, SN.pos hi⟩

/-- Exact `2^40` enclosure of `(n : ℝ) / 10^14`. -/
def intDiv14Iv (n : ℤ) : Iv :=
  let a := n.natAbs
  let lo := (a * S) / 100000000000000
  let hi := (a * S + 99999999999999) / 100000000000000
  if n < 0 then ⟨SN.negOf hi, SN.negOf lo⟩ else ⟨SN.pos lo, SN.pos hi⟩

private lemma intDivPow_sound (n : ℤ) {D : ℕ} (hD : 0 < D) :
    (if n < 0 then (⟨SN.negOf ((n.natAbs * S + (D - 1)) / D), SN.negOf ((n.natAbs * S) / D)⟩ : Iv)
     else ⟨SN.pos ((n.natAbs * S) / D), SN.pos ((n.natAbs * S + (D - 1)) / D)⟩).Has ((n : ℝ) / (D : ℝ)) := by
  have hDR : (0 : ℝ) < D := Nat.cast_pos.mpr hD
  have hS : (0 : ℝ) < S := S_pos
  have hlo_nat : D * ((n.natAbs * S) / D) ≤ n.natAbs * S := Nat.mul_div_le _ _
  have hhi_nat : n.natAbs * S ≤ D * ((n.natAbs * S + (D - 1)) / D) := by
    have h1 := Nat.div_add_mod (n.natAbs * S + (D - 1)) D
    have h2 := Nat.mod_lt (n.natAbs * S + (D - 1)) hD
    omega
  have hloR : (((n.natAbs * S) / D : ℕ) : ℝ) / S ≤ (n.natAbs : ℝ) / D := by
    rw [div_le_div_iff₀ hS hDR]
    have : (D : ℝ) * (((n.natAbs * S) / D : ℕ) : ℝ) ≤ (n.natAbs : ℝ) * (S : ℝ) := by exact_mod_cast hlo_nat
    linarith
  have hhiR : (n.natAbs : ℝ) / D ≤ (((n.natAbs * S + (D - 1)) / D : ℕ) : ℝ) / S := by
    rw [div_le_div_iff₀ hDR hS]
    have : (n.natAbs : ℝ) * (S : ℝ) ≤ (D : ℝ) * (((n.natAbs * S + (D - 1)) / D : ℕ) : ℝ) := by exact_mod_cast hhi_nat
    linarith
  split_ifs with hn
  · have hcast : (n : ℝ) = -(n.natAbs : ℝ) := by
      have : n = -(n.natAbs : ℤ) := by omega
      exact_mod_cast this
    rw [hcast, neg_div]
    exact ⟨by simp only [SN.toReal_negOf]; linarith, by simp only [SN.toReal_negOf]; linarith⟩
  · have hcast : (n : ℝ) = (n.natAbs : ℝ) := by
      rw [← Int.cast_natCast]
      exact congrArg Int.cast (Int.natAbs_of_nonneg (not_lt.mp hn)).symm
    rw [hcast]
    exact ⟨by simp only [SN.toReal_pos]; linarith, by simp only [SN.toReal_pos]; linarith⟩

theorem intDiv15Iv_sound (n : ℤ) : (intDiv15Iv n).Has ((n : ℝ) / 10 ^ 15) := by
  have h := intDivPow_sound n (D := 1000000000000000) (by norm_num)
  have hD : ((1000000000000000 : ℕ) : ℝ) = (10 : ℝ) ^ 15 := by norm_num
  rw [hD] at h; exact h

theorem intDiv14Iv_sound (n : ℤ) : (intDiv14Iv n).Has ((n : ℝ) / 10 ^ 14) := by
  have h := intDivPow_sound n (D := 100000000000000) (by norm_num)
  have hD : ((100000000000000 : ℕ) : ℝ) = (10 : ℝ) ^ 14 := by norm_num
  rw [hD] at h; exact h

/-- Evaluates `∑_{k<n} c_k * T_k(x)` via Chebyshev recurrence in `Iv`. -/
def chebEvalIvAux (xIv : Iv) : ℕ → Iv → Iv → (ℕ → Iv) → Iv → Iv
  | 0, _, _, _, acc => acc
  | k + 1, tPrev, tCur, c, acc =>
    let tNext := ((Iv.pt twoSN).mul (xIv.mul tCur)).sub tPrev
    chebEvalIvAux xIv k tCur tNext c (acc.add ((c (k + 1)).mul tCur))

/-- Evaluates `∑_{k<N} c_k * T_k(x)` in `Iv` (for `N ≥ 2`). -/
def chebEvalIv (N : ℕ) (c : Fin N → Iv) (xIv : Iv) : Iv :=
  let rec go : ℕ → Iv → Iv → Iv → Iv
    | 0, _, _, acc => acc
    | rem + 1, tPrev, tCur, acc =>
      let idx := N - (rem + 1)
      let term := if h : idx < N then (c ⟨idx, h⟩).mul tCur else Iv.zero
      let tNext := ((Iv.pt twoSN).mul (xIv.mul tCur)).sub tPrev
      go rem tCur tNext (acc.add term)
  if h0 : 0 < N then
    go (N - 1) Iv.one xIv (c ⟨0, h0⟩)
  else Iv.zero

def jet2Zero : Jet2 := Jet2.const Iv.zero

/-- Evaluates `∑_{k<N} c_k * T_k(s)` as a `Jet2` in `s` (for `s ∈ [s0, s1]`). -/
def chebEvalJet2 (N : ℕ) (c : Fin N → Iv) (sJ : Jet2) : Jet2 :=
  let twoJ := Jet2.const (Iv.pt twoSN)
  let rec go : ℕ → Jet2 → Jet2 → Jet2 → Jet2
    | 0, _, _, acc => acc
    | rem + 1, tPrev, tCur, acc =>
      let idx := N - (rem + 1)
      let term := if h : idx < N then (Jet2.const (c ⟨idx, h⟩)).mul tCur else jet2Zero
      let tNext := (twoJ.mul (sJ.mul tCur)).sub tPrev
      go rem tCur tNext (acc.add term)
  if h0 : 0 < N then
    go (N - 1) (Jet2.const Iv.one) sJ (Jet2.const (c ⟨0, h0⟩))
  else jet2Zero

theorem chebEvalIv_sound {N : ℕ} (hN : 0 < N) {cIv : Fin N → Iv} {c : Fin N → ℝ} {xIv : Iv} {x : ℝ}
    (hc : ∀ k : Fin N, (cIv k).Has (c k)) (hx : xIv.Has x) :
    (chebEvalIv N cIv xIv).Has (∑ k : Fin N, c k * Reference.mode x k.val) := by
  unfold chebEvalIv; simp only [hN, ↓reduceDIte]
  have hgo : ∀ (rem : ℕ) (hrem : rem < N) (tPrev tCur acc : Iv) (accV : ℝ),
      tPrev.Has (Reference.mode x (N - 1 - rem)) →
      tCur.Has (Reference.mode x (N - rem)) →
      acc.Has accV →
      (chebEvalIv.go N cIv xIv rem tPrev tCur acc).Has
        (accV + ∑ j ∈ Finset.Ico (N - rem) N, if hj : j < N then c ⟨j, hj⟩ * Reference.mode x j else 0) := by
    intro rem; induction rem with
    | zero =>
      intro _ _ _ _ _ _ _ hacc
      simp only [chebEvalIv.go, Nat.sub_zero, Finset.Ico_self, Finset.sum_empty, add_zero]; exact hacc
    | succ rem ih =>
      intro hrem tPrev tCur acc accV hPrev hCur hacc
      unfold chebEvalIv.go
      have hidx : N - (rem + 1) < N := by omega
      have hstep : N - (rem + 1) + 1 = N - rem := by omega
      have hPrev' : N - 1 - rem = N - (rem + 1) := by omega
      have hTnext : (((Iv.pt twoSN).mul (xIv.mul tCur)).sub tPrev).Has (Reference.mode x (N - rem)) := by
        have hm : Reference.mode x (N - rem) =
            2 * (x * Reference.mode x (N - (rem + 1))) - Reference.mode x (N - 1 - (rem + 1)) := by
          have hk : N - rem = (N - 1 - (rem + 1)) + 2 := by omega
          have hk1 : (N - 1 - (rem + 1)) + 1 = N - (rem + 1) := by omega
          rw [hk, Reference.mode, hk1]; ring
        rw [hm]
        exact (((twoSN_eq ▸ Iv.Has.pt).mul (hx.mul hCur)).sub hPrev)
      have hterm : (if h : N - (rem + 1) < N then (cIv ⟨N - (rem + 1), h⟩).mul tCur else Iv.zero).Has
          (c ⟨N - (rem + 1), hidx⟩ * Reference.mode x (N - (rem + 1))) := by
        simp only [hidx, ↓reduceDIte]; exact (hc ⟨N - (rem + 1), hidx⟩).mul hCur
      have hres := ih (by omega) tCur _ (acc.add _) (accV + c ⟨N - (rem + 1), hidx⟩ * Reference.mode x (N - (rem + 1)))
        (hPrev' ▸ hCur) hTnext (hacc.add hterm)
      have hsum_split : ∑ j ∈ Finset.Ico (N - (rem + 1)) N, (if hj : j < N then c ⟨j, hj⟩ * Reference.mode x j else 0) =
          c ⟨N - (rem + 1), hidx⟩ * Reference.mode x (N - (rem + 1)) +
          ∑ j ∈ Finset.Ico (N - rem) N, (if hj : j < N then c ⟨j, hj⟩ * Reference.mode x j else 0) := by
        rw [Finset.sum_eq_sum_Ico_succ_bot hidx, hstep]; simp only [hidx, ↓reduceDIte]
      rw [hsum_split, ← add_assoc]; exact hres
  have hstart : (cIv ⟨0, hN⟩).Has (c ⟨0, hN⟩ * Reference.mode x 0) := by
    simp only [Reference.mode, mul_one]; exact hc ⟨0, hN⟩
  have hmain := hgo (N - 1) (Nat.sub_lt hN zero_lt_one) Iv.one xIv (cIv ⟨0, hN⟩) (c ⟨0, hN⟩ * Reference.mode x 0)
    (by have : N - 1 - (N - 1) = 0 := by omega
        rw [this, Reference.mode]; exact Iv.Has.one)
    (by have : N - (N - 1) = 1 := by omega
        rw [this, Reference.mode]; exact hx)
    hstart
  have hsum_all : ∑ k : Fin N, c k * Reference.mode x k.val =
      c ⟨0, hN⟩ * Reference.mode x 0 +
      ∑ j ∈ Finset.Ico (N - (N - 1)) N, (if hj : j < N then c ⟨j, hj⟩ * Reference.mode x j else 0) := by
    have h1 : N - (N - 1) = 1 := by omega
    rw [h1]
    have hbij : ∑ k : Fin N, c k * Reference.mode x k.val =
        ∑ j ∈ Finset.Ico 0 N, (if hj : j < N then c ⟨j, hj⟩ * Reference.mode x j else 0) := by
      rw [Nat.Ico_zero_eq_range, ← Fin.sum_univ_eq_sum_range]
      refine Finset.sum_congr rfl fun k _ => by simp [k.isLt]
    rw [hbij, Finset.sum_eq_sum_Ico_succ_bot hN]; simp only [hN, ↓reduceDIte]
  exact hsum_all ▸ hmain

theorem chebEvalJet2_sound {N : ℕ} (hN : 0 < N) {cIv : Fin N → Iv} {c : Fin N → ℝ}
    {sIv : Iv} {s0 s1 : ℝ}
    (hc : ∀ k : Fin N, (cIv k).Has (c k)) (hs : ∀ s ∈ Icc s0 s1, sIv.Has s) :
    (chebEvalJet2 N cIv (Jet2.var sIv)).Has (fun s => ∑ k : Fin N, c k * Reference.mode s k.val) s0 s1 := by
  unfold chebEvalJet2; simp only [hN, ↓reduceDIte]
  have hsJ : (Jet2.var sIv).Has (fun s => s) s0 s1 := by
    simpa only [add_zero] using jet2_var_add (shift := 0) (fun s hs' => by simpa only [add_zero] using hs s hs')
  have hgo : ∀ (rem : ℕ) (hrem : rem < N) (tPrev tCur acc : Jet2) (accF : ℝ → ℝ),
      tPrev.Has (fun s => Reference.mode s (N - 1 - rem)) s0 s1 →
      tCur.Has (fun s => Reference.mode s (N - rem)) s0 s1 →
      acc.Has accF s0 s1 →
      (chebEvalJet2.go N cIv (Jet2.var sIv) (Jet2.const (Iv.pt twoSN)) rem tPrev tCur acc).Has
        (fun s => accF s + ∑ j ∈ Finset.Ico (N - rem) N, if hj : j < N then c ⟨j, hj⟩ * Reference.mode s j else 0) s0 s1 := by
    intro rem; induction rem with
    | zero =>
      intro _ _ _ _ _ _ _ hacc
      simpa only [chebEvalJet2.go, Nat.sub_zero, Finset.Ico_self, Finset.sum_empty, add_zero] using hacc
    | succ rem ih =>
      intro hrem tPrev tCur acc accF hPrev hCur hacc
      unfold chebEvalJet2.go
      have hidx : N - (rem + 1) < N := by omega
      have hstep : N - (rem + 1) + 1 = N - rem := by omega
      have hPrev' : N - 1 - rem = N - (rem + 1) := by omega
      have hTnext : (((Jet2.const (Iv.pt twoSN)).mul ((Jet2.var sIv).mul tCur)).sub tPrev).Has
          (fun s => Reference.mode s (N - rem)) s0 s1 := by
        have hm : (fun s => Reference.mode s (N - rem)) =
            fun s => 2 * (s * Reference.mode s (N - (rem + 1))) - Reference.mode s (N - 1 - (rem + 1)) := funext fun s => by
          have hk : N - rem = (N - 1 - (rem + 1)) + 2 := by omega
          have hk1 : (N - 1 - (rem + 1)) + 1 = N - (rem + 1) := by omega
          rw [hk, Reference.mode, hk1]; ring
        rw [hm]
        exact (((Jet2.Has.const (twoSN_eq ▸ Iv.Has.pt)).mul (hsJ.mul hCur)).sub hPrev)
      have hterm : (if h : N - (rem + 1) < N then (Jet2.const (cIv ⟨N - (rem + 1), h⟩)).mul tCur else jet2Zero).Has
          (fun s => c ⟨N - (rem + 1), hidx⟩ * Reference.mode s (N - (rem + 1))) s0 s1 := by
        simp only [hidx, ↓reduceDIte]; exact (Jet2.Has.const (hc ⟨N - (rem + 1), hidx⟩)).mul hCur
      have hres := ih (by omega) tCur _ (acc.add _)
        (fun s => accF s + c ⟨N - (rem + 1), hidx⟩ * Reference.mode s (N - (rem + 1)))
        (hPrev' ▸ hCur) hTnext (hacc.add hterm)
      have hsum_split : (fun s => accF s + ∑ j ∈ Finset.Ico (N - (rem + 1)) N,
            (if hj : j < N then c ⟨j, hj⟩ * Reference.mode s j else 0)) =
          fun s => (accF s + c ⟨N - (rem + 1), hidx⟩ * Reference.mode s (N - (rem + 1))) +
            ∑ j ∈ Finset.Ico (N - rem) N, (if hj : j < N then c ⟨j, hj⟩ * Reference.mode s j else 0) := funext fun s => by
        rw [Finset.sum_eq_sum_Ico_succ_bot hidx, hstep]; simp only [hidx, ↓reduceDIte]; ring
      exact hsum_split ▸ hres
  have hstart : (Jet2.const (cIv ⟨0, hN⟩)).Has (fun s => c ⟨0, hN⟩ * Reference.mode s 0) s0 s1 := by
    simpa only [Reference.mode, mul_one] using Jet2.Has.const (hc ⟨0, hN⟩)
  have hmain := hgo (N - 1) (Nat.sub_lt hN zero_lt_one) (Jet2.const Iv.one) (Jet2.var sIv)
    (Jet2.const (cIv ⟨0, hN⟩)) (fun s => c ⟨0, hN⟩ * Reference.mode s 0)
    (by have : N - 1 - (N - 1) = 0 := by omega
        simpa only [this, Reference.mode] using Jet2.Has.const Iv.Has.one)
    (by have : N - (N - 1) = 1 := by omega
        simpa only [this, Reference.mode] using hsJ)
    hstart
  have hsum_all : (fun s => ∑ k : Fin N, c k * Reference.mode s k.val) =
      fun s => c ⟨0, hN⟩ * Reference.mode s 0 +
        ∑ j ∈ Finset.Ico (N - (N - 1)) N, (if hj : j < N then c ⟨j, hj⟩ * Reference.mode s j else 0) := funext fun s => by
    have h1 : N - (N - 1) = 1 := by omega
    rw [h1]
    have hbij : ∑ k : Fin N, c k * Reference.mode s k.val =
        ∑ j ∈ Finset.Ico 0 N, (if hj : j < N then c ⟨j, hj⟩ * Reference.mode s j else 0) := by
      rw [Nat.Ico_zero_eq_range, ← Fin.sum_univ_eq_sum_range]
      refine Finset.sum_congr rfl fun k _ => by simp [k.isLt]
    rw [hbij, Finset.sum_eq_sum_Ico_succ_bot hN]; simp only [hN, ↓reduceDIte]
  exact hsum_all ▸ hmain

/-- Interval evaluator for `Reference.phasePoly c z` with optional linear shift `-(d0 + d1*z)` canceled BEFORE interval arithmetic! -/
def phasePolyShiftIv (c : Fin 6 → ℤ) (d0 d1 : SN) (zIv : Iv) : Iv :=
  let coeffs : Fin 6 → Iv := fun k =>
    match k.val with
    | 0 => (intDiv15Iv (c 0)).sub (Iv.pt d0)
    | 1 => (intDiv15Iv (c 1)).sub (Iv.pt d1)
    | _ => intDiv15Iv (c k)
  chebEvalIv 6 coeffs zIv

def phasePolyIv (c : Fin 6 → ℤ) (zIv : Iv) : Iv :=
  phasePolyShiftIv c SN.zero SN.zero zIv

theorem phasePolyShiftIv_sound (c : Fin 6 → ℤ) (d0 d1 : SN) {zIv : Iv} {z : ℝ} (hz : zIv.Has z) :
    (phasePolyShiftIv c d0 d1 zIv).Has (Reference.phasePoly c z - (d0.toReal + d1.toReal * z)) := by
  let cR : Fin 6 → ℝ := fun k =>
    match k.val with
    | 0 => (c 0 : ℝ) / 10 ^ 15 - d0.toReal
    | 1 => (c 1 : ℝ) / 10 ^ 15 - d1.toReal
    | _ => (c k : ℝ) / 10 ^ 15
  have hc : ∀ k : Fin 6, (match k.val with
      | 0 => (intDiv15Iv (c 0)).sub (Iv.pt d0)
      | 1 => (intDiv15Iv (c 1)).sub (Iv.pt d1)
      | _ => intDiv15Iv (c k)).Has (cR k) := fun k => by
    rcases k with ⟨k, hk⟩
    match k with
    | 0 => exact (intDiv15Iv_sound (c 0)).sub Iv.Has.pt
    | 1 => exact (intDiv15Iv_sound (c 1)).sub Iv.Has.pt
    | 2 | 3 | 4 | 5 => exact intDiv15Iv_sound _
    | n + 6 => omega
  have h := chebEvalIv_sound (by norm_num : 0 < 6) hc hz
  have heq : ∑ k : Fin 6, cR k * Reference.mode z k.val =
      Reference.phasePoly c z - (d0.toReal + d1.toReal * z) := by
    rw [phasePoly_eq_sum]
    simp only [Fin.sum_univ_six, cR, Reference.mode]
    ring
  exact heq ▸ h

theorem phasePolyIv_sound (c : Fin 6 → ℤ) {zIv : Iv} {z : ℝ} (hz : zIv.Has z) :
    (phasePolyIv c zIv).Has (Reference.phasePoly c z) := by
  have h := phasePolyShiftIv_sound c SN.zero SN.zero hz
  simpa [SN.toReal_zero] using h

/-- Interval evaluator for `Nine.eval c z` with optional linear shift `-(d0 + d1*z)` canceled BEFORE interval arithmetic! -/
def nineEvalShiftIv (c : Fin 10 → ℤ) (d0 d1 : SN) (zIv : Iv) : Iv :=
  let coeffs : Fin 10 → Iv := fun k =>
    match k.val with
    | 0 => (intDiv14Iv (c 0)).sub (Iv.pt d0)
    | 1 => (intDiv14Iv (c 1)).sub (Iv.pt d1)
    | _ => intDiv14Iv (c k)
  chebEvalIv 10 coeffs zIv

def nineEvalIv (c : Fin 10 → ℤ) (zIv : Iv) : Iv :=
  nineEvalShiftIv c SN.zero SN.zero zIv

theorem nineEvalShiftIv_sound (c : Fin 10 → ℤ) (d0 d1 : SN) {zIv : Iv} {z : ℝ} (hz : zIv.Has z) :
    (nineEvalShiftIv c d0 d1 zIv).Has (Nine.eval c z - (d0.toReal + d1.toReal * z)) := by
  let cR : Fin 10 → ℝ := fun k =>
    match k.val with
    | 0 => (c 0 : ℝ) / 10 ^ 14 - d0.toReal
    | 1 => (c 1 : ℝ) / 10 ^ 14 - d1.toReal
    | _ => (c k : ℝ) / 10 ^ 14
  have hc : ∀ k : Fin 10, (match k.val with
      | 0 => (intDiv14Iv (c 0)).sub (Iv.pt d0)
      | 1 => (intDiv14Iv (c 1)).sub (Iv.pt d1)
      | _ => intDiv14Iv (c k)).Has (cR k) := fun k => by
    rcases k with ⟨k, hk⟩
    match k with
    | 0 => exact (intDiv14Iv_sound (c 0)).sub Iv.Has.pt
    | 1 => exact (intDiv14Iv_sound (c 1)).sub Iv.Has.pt
    | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 => exact intDiv14Iv_sound _
    | n + 10 => omega
  have h := chebEvalIv_sound (by norm_num : 0 < 10) hc hz
  have heq : ∑ k : Fin 10, cR k * Reference.mode z k.val =
      Nine.eval c z - (d0.toReal + d1.toReal * z) := by
    unfold Nine.eval
    rw [Finset.sum_div]
    have hsplit : ∑ k : Fin 10, cR k * Reference.mode z k.val =
        (∑ k : Fin 10, (c k : ℝ) * Reference.mode z k.val / 10 ^ 14) - (d0.toReal + d1.toReal * z) := by
      have h1 : ∀ k : Fin 10, cR k * Reference.mode z k.val =
          (c k : ℝ) * Reference.mode z k.val / 10 ^ 14 -
          (if k = 0 then d0.toReal else if k = 1 then d1.toReal * z else 0) := fun k => by
        rcases k with ⟨k, hk⟩
        match k with
        | 0 => simp [cR, Reference.mode]
        | 1 => simp [cR, Reference.mode]; ring
        | n + 2 =>
          have hne0 : (⟨n + 2, hk⟩ : Fin 10) ≠ 0 := by intro h; cases h
          have hne1 : (⟨n + 2, hk⟩ : Fin 10) ≠ 1 := by intro h; cases h
          simp [cR, hne0, hne1]; ring
      simp_rw [h1, Finset.sum_sub_distrib]
      congr 1
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (0 : Fin 10))]
      have h1mem : (1 : Fin 10) ∈ Finset.univ.erase (0 : Fin 10) := by decide
      rw [← Finset.add_sum_erase _ _ h1mem]
      have hrest : ∑ k ∈ (Finset.univ.erase (0 : Fin 10)).erase (1 : Fin 10),
          (if k = 0 then d0.toReal else if k = 1 then d1.toReal * z else 0) = 0 := by
        refine Finset.sum_eq_zero fun k hk => ?_
        have hne1 : k ≠ 1 := (Finset.mem_erase.mp hk).1
        have hne0 : k ≠ 0 := (Finset.mem_erase.mp (Finset.mem_erase.mp hk).2).1
        simp [hne0, hne1]
      rw [hrest]; simp
    exact hsplit
  exact heq ▸ h

theorem nineEvalIv_sound (c : Fin 10 → ℤ) {zIv : Iv} {z : ℝ} (hz : zIv.Has z) :
    (nineEvalIv c zIv).Has (Nine.eval c z) := by
  have h := nineEvalShiftIv_sound c SN.zero SN.zero hz
  simpa [SN.toReal_zero] using h

/-! ### Section 3: Change-of-Variables `x = mid + half * s` on `s ∈ [-1, 1]` -/

lemma sourcePDF_eq_scaled (x x_ref : ℝ) :
    sourcePDF x = (√(50 * Real.pi))⁻¹ * Real.exp (-(x_ref ^ 2) / 50) *
      Real.exp (-((x - x_ref) * (x + x_ref)) / 50) := by
  unfold sourcePDF gaussianPDFReal
  have h50 : (2 * (25 : ℝ)) = 50 := by norm_num
  have hnn : ((25 : NNReal) : ℝ) = 25 := rfl
  rw [hnn]
  have h1 : 2 * Real.pi * 25 = 50 * Real.pi := by ring
  rw [h1, sub_zero, mul_assoc, ← Real.exp_add]
  congr 2; ring

/-- Exact `s ∈ [-1, 1]` integral representation of `mass a b` with reference shift `x_ref`. -/
theorem mass_eq_scaled_integral {a b : ℝ} (hab : a < b) (x_ref : ℝ) :
    let mid := (a + b) / 2
    let half := (b - a) / 2
    mass a b = half * (√(50 * Real.pi))⁻¹ * Real.exp (-(x_ref ^ 2) / 50) *
      ∫ s in (-1 : ℝ)..1, Real.exp (-(((mid + half * s) - x_ref) * ((mid + half * s) + x_ref)) / 50) := by
  dsimp only
  have hhalf : 0 < (b - a) / 2 := by linarith
  have hmass : mass a b = ∫ x in Ioo a b, (1 : ℝ) ∂source := by
    rw [MeasureTheory.setIntegral_const, smul_eq_mul, mul_one]; rfl
  rw [hmass, source_integral measurableSet_Ioo]
  simp only [mul_one]
  rw [MeasureTheory.integral_Ioc_eq_integral_Ioo.symm, ← intervalIntegral.integral_of_le hab.le]
  have hsub := intervalIntegral.integral_comp_mul_add (f := sourcePDF) (a := (-1 : ℝ)) (b := 1)
    (c := (b - a) / 2) hhalf.ne' ((a + b) / 2)
  have ha_eq : (b - a) / 2 * (-1 : ℝ) + (a + b) / 2 = a := by ring
  have hb_eq : (b - a) / 2 * (1 : ℝ) + (a + b) / 2 = b := by ring
  rw [ha_eq, hb_eq, smul_eq_mul] at hsub
  have hmul : ∫ x in a..b, sourcePDF x =
      (b - a) / 2 * ∫ s in (-1 : ℝ)..1, sourcePDF ((a + b) / 2 + (b - a) / 2 * s) := by
    have h1 := congrArg (fun v => (b - a) / 2 * v) hsub
    dsimp only at h1
    rw [← mul_assoc, mul_inv_cancel₀ hhalf.ne', one_mul] at h1
    rw [← h1]; congr 1; apply intervalIntegral.integral_congr; intro s _; dsimp only; rw [add_comm]
  rw [hmul]
  have hfac : (fun s => sourcePDF ((a + b) / 2 + (b - a) / 2 * s)) =
      fun s => ((√(50 * Real.pi))⁻¹ * Real.exp (-(x_ref ^ 2) / 50)) *
        Real.exp (-((((a + b) / 2 + (b - a) / 2 * s) - x_ref) * (((a + b) / 2 + (b - a) / 2 * s) + x_ref)) / 50) :=
    funext fun s => sourcePDF_eq_scaled _ x_ref
  rw [hfac, intervalIntegral.integral_const_mul]; ring

/-- Exact `s ∈ [-1, 1]` ratio formula for `CA.m / CB.m` with SEPARATE band-centered refs `x_refA, x_refB`! -/
theorem mass_ratio_eq_scaled {aA bA aB bB : ℝ} (hA : aA < bA) (hB : aB < bB) (xA xB : ℝ) :
    let midA := (aA + bA) / 2; let halfA := (bA - aA) / 2
    let midB := (aB + bB) / 2; let halfB := (bB - aB) / 2
    mass aA bA / mass aB bB =
      Real.exp (-((xA - xB) * (xA + xB)) / 50) *
      ((halfA * ∫ s in (-1 : ℝ)..1, Real.exp (-(((midA + halfA * s) - xA) * ((midA + halfA * s) + xA)) / 50)) /
       (halfB * ∫ s in (-1 : ℝ)..1, Real.exp (-(((midB + halfB * s) - xB) * ((midB + halfB * s) + xB)) / 50))) := by
  dsimp only
  rw [mass_eq_scaled_integral hA xA, mass_eq_scaled_integral hB xB]
  have hpi : (√(50 * Real.pi))⁻¹ ≠ 0 := inv_ne_zero (Real.sqrt_pos.mpr (by positivity)).ne'
  have hexp_ratio : Real.exp (-(xA ^ 2) / 50) / Real.exp (-(xB ^ 2) / 50) =
      Real.exp (-((xA - xB) * (xA + xB)) / 50) := by
    rw [← Real.exp_sub]; congr 1; ring
  rw [← hexp_ratio]
  have hBne : Real.exp (-(xB ^ 2) / 50) ≠ 0 := (Real.exp_pos _).ne'
  field_simp [hpi, hBne]

/-- Exact `s ∈ [-1, 1]` ratio formula for `avg (fun t => g (Q a b t))` for any continuous `g`! -/
theorem avg_Q_eq_scaled_ratio {a b : ℝ} (hab : a < b) (x_ref : ℝ) {g : ℝ → ℝ} (hg : Continuous g) :
    let mid := (a + b) / 2
    let half := (b - a) / 2
    avg (fun t => g (Shape.Q a b t)) =
      (∫ s in (-1 : ℝ)..1, g (mid + half * s) *
        Real.exp (-(((mid + half * s) - x_ref) * ((mid + half * s) + x_ref)) / 50)) /
      (∫ s in (-1 : ℝ)..1,
        Real.exp (-(((mid + half * s) - x_ref) * ((mid + half * s) + x_ref)) / 50)) := by
  dsimp only
  have hhalf : 0 < (b - a) / 2 := by linarith
  have hpush := Shape.Q_push hab hg.measurable
  have hm_pos : 0 < mass a b := by
    rw [mass_eq_scaled_integral hab 0]
    exact mul_pos (mul_pos (mul_pos hhalf (inv_pos.mpr (Real.sqrt_pos.mpr (by positivity)))) (Real.exp_pos _))
      (intervalIntegral.integral_pos (by norm_num) (Real.continuous_exp.comp (by fun_prop)).continuousOn
        (fun _ _ => (Real.exp_pos _).le) ⟨0, by norm_num, Real.exp_pos _⟩)
  have havg : avg (fun t => g (Shape.Q a b t)) = (∫ x in Ioo a b, g x ∂source) / mass a b := by
    unfold avg; rw [hpush, mul_div_cancel_left₀ _ hm_pos.ne']
  rw [havg, source_integral measurableSet_Ioo, MeasureTheory.integral_Ioc_eq_integral_Ioo.symm,
      ← intervalIntegral.integral_of_le hab.le]
  have hsub := intervalIntegral.integral_comp_mul_add (f := fun x => sourcePDF x * g x)
    (a := (-1 : ℝ)) (b := 1) (c := (b - a) / 2) hhalf.ne' ((a + b) / 2)
  have ha_eq : (b - a) / 2 * (-1 : ℝ) + (a + b) / 2 = a := by ring
  have hb_eq : (b - a) / 2 * (1 : ℝ) + (a + b) / 2 = b := by ring
  rw [ha_eq, hb_eq, smul_eq_mul] at hsub
  have hnum : ∫ x in a..b, sourcePDF x * g x =
      (b - a) / 2 * ((√(50 * Real.pi))⁻¹ * Real.exp (-(x_ref ^ 2) / 50)) *
        ∫ s in (-1 : ℝ)..1, g ((a + b) / 2 + (b - a) / 2 * s) *
          Real.exp (-((((a + b) / 2 + (b - a) / 2 * s) - x_ref) * (((a + b) / 2 + (b - a) / 2 * s) + x_ref)) / 50) := by
    have h1 := congrArg (fun v => (b - a) / 2 * v) hsub
    dsimp only at h1
    rw [← mul_assoc, mul_inv_cancel₀ hhalf.ne', one_mul] at h1
    rw [← h1, mul_assoc]
    congr 1
    rw [← intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_congr; intro s _; dsimp only
    rw [add_comm ((b - a) / 2 * s), sourcePDF_eq_scaled _ x_ref]; ring
  rw [hnum, mass_eq_scaled_integral hab x_ref]
  have hc : (b - a) / 2 * ((√(50 * Real.pi))⁻¹ * Real.exp (-(x_ref ^ 2) / 50)) ≠ 0 :=
    mul_ne_zero hhalf.ne' (mul_ne_zero (inv_ne_zero (Real.sqrt_pos.mpr (by positivity)).ne') (Real.exp_pos _).ne')
  have hden_rew : (b - a) / 2 * (√(50 * Real.pi))⁻¹ * Real.exp (-(x_ref ^ 2) / 50) *
      ∫ s in (-1 : ℝ)..1, Real.exp (-((((a + b) / 2 + (b - a) / 2 * s) - x_ref) * (((a + b) / 2 + (b - a) / 2 * s) + x_ref)) / 50) =
      ((b - a) / 2 * ((√(50 * Real.pi))⁻¹ * Real.exp (-(x_ref ^ 2) / 50))) *
      ∫ s in (-1 : ℝ)..1, Real.exp (-((((a + b) / 2 + (b - a) / 2 * s) - x_ref) * (((a + b) / 2 + (b - a) / 2 * s) + x_ref)) / 50) := by ring
  rw [hden_rew, mul_div_mul_left _ _ hc]

/-! ### Section 4: `Jet2` Midpoint Certification of `BandData.Has` and `M_iv.Has (CA.m / CB.m)` -/

/-- Uniform `2*nHalf`-panel grid on `[-1, 1]` (exact in `SN` for any power-of-2 `nHalf ≤ 2^40`). -/
def mkSGrid (nHalf : ℕ) : List SN :=
  let ds := S / nHalf
  ((List.range nHalf).map fun j => SN.negOf ((nHalf - j) * ds)) ++
  ((List.range (nHalf + 1)).map fun j => SN.pos (j * ds))

/-- Check that an `s`-grid starts at `-1` and ends at `+1`. -/
def sGridEndsOk : List SN → Bool
  | s0 :: rest => (s0 == SN.negOf S) && (listLast s0 rest == SN.one)
  | [] => false

/-- Enclosure of `-1/50` in `2^40` (`-21990232556 / 2^40 ≤ -1/50 ≤ -21990232555 / 2^40`). -/
def negInv50 : Iv := ⟨SN.negOf 21990232556, SN.negOf 21990232555⟩

theorem negInv50_sound : negInv50.Has (-(1 / 50 : ℝ)) := by
  constructor <;> norm_num [negInv50, SN.toReal_negOf, S]

/-- Accumulator for `s ∈ [-1, 1]` band-moment midpoint quadrature (`zw`, 12 `mus`, 15 `raws`). -/
structure BandAcc where
  ok : Bool
  zw : Iv
  mu : List Iv
  raw : List Iv
  deriving Repr, DecidableEq

def BandAcc.zero : BandAcc :=
  ⟨true, Iv.zero, List.replicate 12 Iv.zero, List.replicate 15 Iv.zero⟩

/-- Powers `[1, x, x^2, ..., x^(n-1)]` for `Iv` and `Jet2`. -/
def ivPows (x : Iv) : ℕ → List Iv
  | 0 => []
  | 1 => [Iv.one]
  | k + 1 =>
    let rec go : ℕ → Iv → List Iv
      | 0, _ => []
      | m + 1, cur => cur :: go m (cur.mul x)
    go (k + 1) Iv.one

def jet2Pows (x : Jet2) : ℕ → List Jet2
  | 0 => []
  | 1 => [Jet2.const Iv.one]
  | k + 1 =>
    let rec go : ℕ → Jet2 → List Jet2
      | 0, _ => []
      | m + 1, cur => cur :: go m (cur.mul x)
    go (k + 1) (Jet2.const Iv.one)

private lemma ivPows_getD_sound {xIv : Iv} {x : ℝ} (hx : xIv.Has x) (n k : ℕ) (hk : k < n) :
    ((ivPows xIv n).getD k Iv.zero).Has (x ^ k) := by
  have hgo : ∀ (m : ℕ) (cur : Iv) (curV : ℝ) (j : ℕ), j < m → cur.Has curV →
      ((ivPows.go xIv m cur).getD j Iv.zero).Has (curV * x ^ j) := by
    intro m; induction m with
    | zero => intro _ _ _ hj; omega
    | succ m ih =>
      intro cur curV j hj hcur
      cases j with
      | zero => simpa [ivPows.go] using hcur
      | succ j =>
        simp only [ivPows.go, List.getD_eq_getElem?_getD, List.getElem?_cons_succ]
        have h1 := ih (cur.mul xIv) (curV * x) j (by omega) (hcur.mul hx)
        simpa [List.getD_eq_getElem?_getD, pow_succ, mul_assoc, mul_comm x] using h1
  cases n with
  | zero => omega
  | succ n =>
    cases n with
    | zero =>
      have hk0 : k = 0 := by omega
      subst hk0; simpa [ivPows] using Iv.Has.one
    | succ n =>
      simpa [ivPows] using hgo (n + 2) Iv.one 1 k hk Iv.Has.one

private lemma ivPows_length (x : Iv) (n : ℕ) : (ivPows x n).length = n := by
  have hgo : ∀ m cur, (ivPows.go x m cur).length = m := by
    intro m; induction m with
    | zero => intro _; rfl
    | succ m ih => intro cur; simp [ivPows.go, ih]
  cases n with
  | zero => rfl
  | succ n => cases n with | zero => rfl | succ n => exact hgo (n + 2) Iv.one

private lemma jet2Pows_getD_sound {xJ : Jet2} {f : ℝ → ℝ} {s0 s1 : ℝ}
    (hx : xJ.Has f s0 s1) (n k : ℕ) (hk : k < n) :
    ((jet2Pows xJ n).getD k jet2Zero).Has (fun s => (f s) ^ k) s0 s1 := by
  have hgo : ∀ (m : ℕ) (cur : Jet2) (curF : ℝ → ℝ) (j : ℕ), j < m → cur.Has curF s0 s1 →
      ((jet2Pows.go xJ m cur).getD j jet2Zero).Has (fun s => curF s * (f s) ^ j) s0 s1 := by
    intro m; induction m with
    | zero => intro _ _ _ hj; omega
    | succ m ih =>
      intro cur curF j hj hcur
      cases j with
      | zero => simpa [jet2Pows.go] using hcur
      | succ j =>
        simp only [jet2Pows.go, List.getD_eq_getElem?_getD, List.getElem?_cons_succ]
        have h1 := ih (cur.mul xJ) (fun s => curF s * f s) j (by omega) (hcur.mul hx)
        have heq : (fun s => curF s * f s * f s ^ j) = fun s => curF s * f s ^ (j + 1) := funext fun s => by ring
        simpa [List.getD_eq_getElem?_getD, heq] using h1
  cases n with
  | zero => omega
  | succ n =>
    cases n with
    | zero =>
      have hk0 : k = 0 := by omega
      subst hk0; simpa [jet2Pows] using Jet2.Has.const Iv.Has.one
    | succ n =>
      simpa [jet2Pows] using hgo (n + 2) (Jet2.const Iv.one) (fun _ => 1) k hk (Jet2.Has.const Iv.Has.one)

private lemma jet2Pows_length (x : Jet2) (n : ℕ) : (jet2Pows x n).length = n := by
  have hgo : ∀ m cur, (jet2Pows.go x m cur).length = m := by
    intro m; induction m with
    | zero => intro _; rfl
    | succ m ih => intro cur; simp [jet2Pows.go, ih]
  cases n with
  | zero => rfl
  | succ n => cases n with | zero => rfl | succ n => exact hgo (n + 2) (Jet2.const Iv.one)

/-- Midpoint accumulation of a list of `Iv` values + `Jet2` second-derivative bounds. -/
def zipMidAdd (ds : ℕ) : List Iv → List Iv → List Jet2 → List Iv
  | a :: as, m :: ms, b :: bs => midAdd a m b.d2 ds :: zipMidAdd ds as ms bs
  | _, _, _ => []

private lemma zipMidAdd_length (ds : ℕ) : ∀ (as ms : List Iv) (bs : List Jet2),
    as.length = ms.length → ms.length = bs.length → (zipMidAdd ds as ms bs).length = as.length
  | [], [], [], _, _ => rfl
  | _ :: as, _ :: ms, _ :: bs, h1, h2 => by
    simp only [zipMidAdd, List.length_cons] at h1 h2 ⊢
    exact congrArg Nat.succ (zipMidAdd_length ds as ms bs (by omega) (by omega))
  | [], _ :: _, _, h1, _ => by simp at h1
  | _ :: _, [], _, h1, _ => by simp at h1
  | _ :: _, _ :: _, [], _, h2 => by simp at h2

private lemma zipMidAdd_getD (ds : ℕ) : ∀ (as ms : List Iv) (bs : List Jet2) (k : ℕ),
    k < as.length → as.length = ms.length → ms.length = bs.length →
    (zipMidAdd ds as ms bs).getD k Iv.zero =
      midAdd (as.getD k Iv.zero) (ms.getD k Iv.zero) (bs.getD k jet2Zero).d2 ds
  | _ :: as, _ :: ms, _ :: bs, 0, _, _, _ => rfl
  | _ :: as, _ :: ms, _ :: bs, k + 1, hk, h1, h2 => by
    simp only [zipMidAdd, List.length_cons, List.getD_eq_getElem?_getD, List.getElem?_cons_succ] at hk h1 h2 ⊢
    simpa [List.getD_eq_getElem?_getD] using zipMidAdd_getD ds as ms bs k (by omega) (by omega) (by omega)
  | [], _, _, _, hk, _, _ => by simp at hk
  | _ :: _, [], _, _, _, h1, _ => by simp at h1
  | _ :: _, _ :: _, [], _, _, _, h2 => by simp at h2

/-- Structural `s`-grid midpoint quadrature for `BandData` certification! -/
def evalBandSPts (midIv halfIv : Iv) (cIvs : Fin 16 → Iv) (x_ref c0 : SN) (R : ℕ) :
    BandAcc → List SN → BandAcc
  | acc, s0 :: s1 :: rest =>
    if !acc.ok then acc
    else if !s0.leB s1 then { acc with ok := false }
    else
      let ds := (s1.sub s0).mag
      let smIv := ((Iv.pt s0).add (Iv.pt s1)).divNat 2
      let sIv : Iv := ⟨s0, s1⟩
      -- Midpoint evaluation:
      let pm := (chebEvalIv 16 cIvs smIv).sub (Iv.pt c0)
      let xm := midIv.add (halfIv.mul smIv)
      let wmArg := negInv50.mul ((xm.sub (Iv.pt x_ref)).mul (xm.add (Iv.pt x_ref)))
      let wm := wmArg.exp
      let emArg := (Iv.pt negHalfSN).mul pm.sq
      let wem := wm.mul emArg.exp
      let pmPows := ivPows pm 15
      let midRaw := pmPows.map (fun p => p.mul wm)
      let midMu := (pmPows.take 12).map (fun p => p.mul wem)
      -- Box `Jet2` evaluation:
      let sJ := Jet2.var sIv
      let pJ := (chebEvalJet2 16 cIvs sJ).sub (Jet2.const (Iv.pt c0))
      let xJ := (Jet2.const midIv).add ((Jet2.const halfIv).mul sJ)
      let wJArg := (Jet2.const negInv50).mul ((xJ.sub (Jet2.const (Iv.pt x_ref))).mul (xJ.add (Jet2.const (Iv.pt x_ref))))
      let wJ := wJArg.exp
      let eJArg := (Jet2.const (Iv.pt negHalfSN)).mul pJ.sq
      let weJ := wJ.mul eJArg.exp
      let pJPows := jet2Pows pJ 15
      let boxRaw := pJPows.map (fun p => p.mul wJ)
      let boxMu := (pJPows.take 12).map (fun p => p.mul weJ)
      let okStep := Nat.ble pJ.v.maxAbs R && expOkB wmArg.hi && expOkB wJArg.v.hi &&
                    expOkB emArg.hi && expOkB eJArg.v.hi
      if !okStep then { acc with ok := false }
      else
        let acc' : BandAcc := {
          ok := true
          zw := midAdd acc.zw wm wJ.d2 ds
          mu := zipMidAdd ds acc.mu midMu boxMu
          raw := zipMidAdd ds acc.raw midRaw boxRaw
        }
        evalBandSPts midIv halfIv cIvs x_ref c0 R acc' (s1 :: rest)
  | acc, _ => acc

/-- Check containment of every `Fin n` interval from `accList` divided by `zw` inside `target`. -/
def checkListCont (n : ℕ) (zw : Iv) (accList : List Iv) (target : Fin n → Iv) : Bool :=
  (List.finRange n).all fun k =>
    let q := (accList.getD k.val Iv.zero).divPos zw
    SN.leB (target k).lo q.lo && SN.leB q.hi (target k).hi

/-- Final check of `certBandOk` given a pre-verified literal `acc : BandAcc`
(evaluates `checkListCont` ONCE on literals instead of re-evaluating `evalBandSPts` 27 times!). -/
def certBandFinalOk (sPts : List SN) (aIv bIv : Iv) (acc : BandAcc) (B : BandData) : Bool :=
  let halfIv := (bIv.sub aIv).divNat 2
  sGridEndsOk sPts && posOkB halfIv && acc.ok && posOkB acc.zw &&
    checkListCont 12 acc.zw acc.mu B.mus &&
    checkListCont 15 acc.zw acc.raw B.raws

/-- Complete pure `Bool` certifier for `B.Has (shift C.signal (-δ))` on `s ∈ [-1, 1]`! -/
def certBandOk (sPts : List SN) (aIv bIv : Iv) (cIvs : Fin 16 → Iv) (x_ref : SN) (B : BandData) : Bool :=
  let midIv := (aIv.add bIv).divNat 2
  let halfIv := (bIv.sub aIv).divNat 2
  let okOrd := posOkB halfIv
  let acc := evalBandSPts midIv halfIv cIvs x_ref B.c0 B.R BandAcc.zero sPts
  sGridEndsOk sPts && okOrd && acc.ok && posOkB acc.zw &&
    checkListCont 12 acc.zw acc.mu B.mus &&
    checkListCont 15 acc.zw acc.raw B.raws

/-- Scalar `s`-grid midpoint quadrature for `Z_w = ∫_{-1}^1 exp(-((mid + half*s)^2 - x_ref^2)/50) ds`. -/
def evalZwSPts (midIv halfIv : Iv) (x_ref : SN) : Bool × Iv → List SN → Bool × Iv
  | st, s0 :: s1 :: rest =>
    if !st.1 then st
    else if !s0.leB s1 then (false, st.2)
    else
      let ds := (s1.sub s0).mag
      let smIv := ((Iv.pt s0).add (Iv.pt s1)).divNat 2
      let sIv : Iv := ⟨s0, s1⟩
      let xm := midIv.add (halfIv.mul smIv)
      let wmArg := negInv50.mul ((xm.sub (Iv.pt x_ref)).mul (xm.add (Iv.pt x_ref)))
      let wm := wmArg.exp
      let sJ := Jet2.var sIv
      let xJ := (Jet2.const midIv).add ((Jet2.const halfIv).mul sJ)
      let wJArg := (Jet2.const negInv50).mul ((xJ.sub (Jet2.const (Iv.pt x_ref))).mul (xJ.add (Jet2.const (Iv.pt x_ref))))
      let wJ := wJArg.exp
      if !(expOkB wmArg.hi && expOkB wJArg.v.hi) then (false, st.2)
      else evalZwSPts midIv halfIv x_ref (true, midAdd st.2 wm wJ.d2 ds) (s1 :: rest)
  | st, _ => st

/-- Complete pure `Bool` certifier for `M_iv.Has (CA.m / CB.m)` using separate band-centered `xA, xB`! -/
def certRatioOk (sPts : List SN) (aA bA aB bB : Iv) (xA xB : SN) (M_iv : Iv) : Bool :=
  let midA := (aA.add bA).divNat 2; let halfA := (bA.sub aA).divNat 2
  let midB := (aB.add bB).divNat 2; let halfB := (bB.sub aB).divNat 2
  let (okA, zwA) := evalZwSPts midA halfA xA (true, Iv.zero) sPts
  let (okB, zwB) := evalZwSPts midB halfB xB (true, Iv.zero) sPts
  let expArg := negInv50.mul (((Iv.pt xA).sub (Iv.pt xB)).mul ((Iv.pt xA).add (Iv.pt xB)))
  let numA := halfA.mul zwA
  let denB := halfB.mul zwB
  let q := expArg.exp.mul (numA.divPos denB)
  sGridEndsOk sPts && posOkB halfA && posOkB halfB && okA && okB && posOkB denB && expOkB expArg.hi &&
    SN.leB M_iv.lo q.lo && SN.leB q.hi M_iv.hi

private lemma sGridEndsOk_sound {pts : List SN} (h : sGridEndsOk pts = true) :
    ∃ rest, pts = SN.negOf S :: rest ∧ listLast (SN.negOf S) rest = SN.one := by
  cases pts with
  | nil => exact absurd h (by decide)
  | cons s0 rest =>
    simp only [sGridEndsOk, Bool.and_eq_true, beq_iff_eq] at h
    rcases h with ⟨rfl, hlast⟩
    exact ⟨rest, rfl, hlast⟩

private lemma evalBandSPts_ok_false (midIv halfIv : Iv) (cIvs : Fin 16 → Iv) (x_ref c0 : SN) (R : ℕ)
    (acc : BandAcc) (pts : List SN) (h : acc.ok = false) :
    (evalBandSPts midIv halfIv cIvs x_ref c0 R acc pts).ok = false := by
  cases pts with
  | nil => simpa [evalBandSPts] using h
  | cons s0 rest =>
    cases rest with
    | nil => simpa [evalBandSPts] using h
    | cons s1 rest' => simp [evalBandSPts, h]

private lemma evalZwSPts_ok_false (midIv halfIv : Iv) (x_ref : SN) (st : Bool × Iv) (pts : List SN)
    (h : st.1 = false) : (evalZwSPts midIv halfIv x_ref st pts).1 = false := by
  cases pts with
  | nil => simpa [evalZwSPts] using h
  | cons s0 rest =>
    cases rest with
    | nil => simpa [evalZwSPts] using h
    | cons s1 rest' => simp [evalZwSPts, h]

private lemma evalZwSPts_sound {midIv halfIv : Iv} {x_ref : SN} {mid half sStart : ℝ}
    (hmid : midIv.Has mid) (hhalf : halfIv.Has half) :
    ∀ (pts : List SN) (s0 : SN) (st : Bool × Iv),
      st.2.Has (∫ s in sStart..s0.toReal, Real.exp (-(((mid + half * s) - x_ref.toReal) * ((mid + half * s) + x_ref.toReal)) / 50)) →
      (evalZwSPts midIv halfIv x_ref st (s0 :: pts)).1 = true →
      (evalZwSPts midIv halfIv x_ref st (s0 :: pts)).2.Has
        (∫ s in sStart..(listLast s0 pts).toReal, Real.exp (-(((mid + half * s) - x_ref.toReal) * ((mid + half * s) + x_ref.toReal)) / 50)) := by
  intro pts; induction pts with
  | nil => intro s0 st hst _; simpa [evalZwSPts, listLast] using hst
  | cons s1 rest ih =>
    intro s0 st hst hok
    have hst1 : st.1 = true := by
      cases hc : st.1
      · rw [evalZwSPts_ok_false _ _ _ _ _ hc] at hok; exact absurd hok (by decide)
      · rfl
    unfold evalZwSPts at hok ⊢
    simp only [hst1, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hok ⊢
    have hleB : s0.leB s1 = true := by
      cases hc : s0.leB s1
      · simp only [hc, Bool.not_false, ↓reduceIte] at hok; exact absurd hok (by decide)
      · rfl
    simp only [hleB, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hok ⊢
    have hs01 : s0.toReal ≤ s1.toReal := (SN.leB_iff s0 s1).mp hleB
    have hds : s1.toReal - s0.toReal = ((s1.sub s0).mag : ℝ) / S := by
      have hsub := SN.toReal_sub s1 s0
      have hnn : 0 ≤ (s1.sub s0).toReal := by linarith only [hsub, hs01]
      rw [← hsub]; unfold SN.toReal at hnn ⊢; split_ifs at hnn ⊢
      · have hp : (0 : ℝ) ≤ ((s1.sub s0).mag : ℝ) / S := by positivity
        linarith only [hnn, hp]
      · rfl
    set smIv := ((Iv.pt s0).add (Iv.pt s1)).divNat 2
    set sIv : Iv := ⟨s0, s1⟩
    set xm := midIv.add (halfIv.mul smIv)
    set wmArg := negInv50.mul ((xm.sub (Iv.pt x_ref)).mul (xm.add (Iv.pt x_ref)))
    set sJ := Jet2.var sIv
    set xJ := (Jet2.const midIv).add ((Jet2.const halfIv).mul sJ)
    set wJArg := (Jet2.const negInv50).mul ((xJ.sub (Jet2.const (Iv.pt x_ref))).mul (xJ.add (Jet2.const (Iv.pt x_ref))))
    have hstep_ok : (expOkB wmArg.hi && expOkB wJArg.v.hi) = true := by
      cases hc : (expOkB wmArg.hi && expOkB wJArg.v.hi)
      · simp only [hc, Bool.not_false, ↓reduceIte] at hok; exact absurd hok (by decide)
      · rfl
    simp only [hstep_ok, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hok ⊢
    simp only [Bool.and_eq_true] at hstep_ok
    have hsm : smIv.Has ((s0.toReal + s1.toReal) / 2) := by
      simpa using ((Iv.Has.pt (a := s0)).add (Iv.Has.pt (a := s1))).divNat (by norm_num : 0 < 2)
    have hxm : xm.Has (mid + half * ((s0.toReal + s1.toReal) / 2)) := hmid.add (hhalf.mul hsm)
    have harg_rew : ∀ u : ℝ, -(1 / 50 : ℝ) * ((u - x_ref.toReal) * (u + x_ref.toReal)) =
        -((u - x_ref.toReal) * (u + x_ref.toReal)) / 50 := fun u => by ring
    have hwmArg : wmArg.Has (-(((mid + half * ((s0.toReal + s1.toReal) / 2)) - x_ref.toReal) *
        ((mid + half * ((s0.toReal + s1.toReal) / 2)) + x_ref.toReal)) / 50) :=
      harg_rew _ ▸ negInv50_sound.mul ((hxm.sub Iv.Has.pt).mul (hxm.add Iv.Has.pt))
    have hwm := hwmArg.exp ((expOkB_iff _).mp hstep_ok.1)
    have hsJ : sJ.Has (fun s => s) s0.toReal s1.toReal := by
      simpa only [add_zero] using jet2_var_add (shift := 0) (fun s hs => by simpa only [add_zero] using hs)
    have hxJ := (Jet2.Has.const hmid).add ((Jet2.Has.const hhalf).mul hsJ)
    have hwJArg : wJArg.Has (fun s => -(((mid + half * s) - x_ref.toReal) * ((mid + half * s) + x_ref.toReal)) / 50) s0.toReal s1.toReal :=
      (funext fun s => harg_rew (mid + half * s)) ▸
        (Jet2.Has.const negInv50_sound).mul ((hxJ.sub (Jet2.Has.const Iv.Has.pt)).mul (hxJ.add (Jet2.Has.const Iv.Has.pt)))
    have hwJ := hwJArg.exp ((expOkB_iff _).mp hstep_ok.2)
    have hd2 := jet2_toD2 hwJ
    have hcW : Continuous (fun s => Real.exp (-(((mid + half * s) - x_ref.toReal) * ((mid + half * s) + x_ref.toReal)) / 50)) :=
      continuous_iff_continuousAt.mpr fun x => (hd2.1 x).continuousAt
    have hadd := intervalIntegral.integral_add_adjacent_intervals
      (hcW.intervalIntegrable (μ := volume) sStart s0.toReal)
      (hcW.intervalIntegrable (μ := volume) s0.toReal s1.toReal)
    exact ih s1 _ (hadd ▸ midAdd_sound hst hwm hd2 hs01 hds) hok

/-- Soundness of `certRatioOk`: certifies `M_iv.Has (CA.m / CB.m)`! -/
theorem certRatioOk_sound {sPts : List SN} {aA bA aB bB M_iv : Iv} {xA xB : SN} {CA CB : Curve}
    (haA : aA.Has CA.a) (hbA : bA.Has CA.b) (haB : aB.Has CB.a) (hbB : bB.Has CB.b)
    (hok : certRatioOk sPts aA bA aB bB xA xB M_iv = true) :
    CA.a < CA.b ∧ CB.a < CB.b ∧ M_iv.Has (CA.m / CB.m) := by
  unfold certRatioOk at hok
  dsimp only at hok
  simp only [Bool.and_eq_true] at hok
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨hgrid_ok, hhA_pos⟩, hhB_pos⟩, hokA⟩, hokB⟩, hden_pos⟩, hexp_ok⟩, hlo⟩, hhi⟩ := hok
  have hmidA := (haA.add hbA).divNat (by norm_num : 0 < 2)
  have hhalfA := (hbA.sub haA).divNat (by norm_num : 0 < 2)
  have hmidB := (haB.add hbB).divNat (by norm_num : 0 < 2)
  have hhalfB := (hbB.sub haB).divNat (by norm_num : 0 < 2)
  norm_num at hmidA hhalfA hmidB hhalfB
  have hpos_of : ∀ {I : Iv} {x : ℝ}, posOkB I = true → I.Has x → 0 < x := fun {I x} hp hx => by
    unfold posOkB at hp; simp only [Bool.and_eq_true, Bool.not_eq_true', Nat.blt_eq] at hp
    have h1 : I.lo.toReal = (I.lo.mag : ℝ) / S := by simp [SN.toReal, hp.1.1.1]
    exact lt_of_lt_of_le (div_pos (Nat.cast_pos.mpr hp.1.1.2) S_pos) (h1 ▸ hx.1)
  have hA_lt : CA.a < CA.b := by have := hpos_of hhA_pos hhalfA; linarith
  have hB_lt : CB.a < CB.b := by have := hpos_of hhB_pos hhalfB; linarith
  obtain ⟨rest, hgrid, hlast⟩ := sGridEndsOk_sound hgrid_ok
  rw [hgrid] at hokA hokB hden_pos hlo hhi
  have hzwA := evalZwSPts_sound (sStart := (SN.negOf S).toReal) hmidA hhalfA rest (SN.negOf S) (true, Iv.zero)
    (by simp only [intervalIntegral.integral_same]; exact Iv.Has.zero) hokA
  have hzwB := evalZwSPts_sound (sStart := (SN.negOf S).toReal) hmidB hhalfB rest (SN.negOf S) (true, Iv.zero)
    (by simp only [intervalIntegral.integral_same]; exact Iv.Has.zero) hokB
  have hneg1 : (SN.negOf S).toReal = -1 := by rw [SN.toReal_negOf, div_self S_pos.ne']
  rw [hlast, hneg1, SN.toReal_one] at hzwA hzwB
  have harg : (negInv50.mul (((Iv.pt xA).sub (Iv.pt xB)).mul ((Iv.pt xA).add (Iv.pt xB)))).Has
      (-((xA.toReal - xB.toReal) * (xA.toReal + xB.toReal)) / 50) := by
    have h1 := negInv50_sound.mul ((Iv.Has.pt (a := xA) |>.sub (Iv.Has.pt (a := xB))).mul
      (Iv.Has.pt (a := xA) |>.add (Iv.Has.pt (a := xB))))
    have heq : -(1 / 50 : ℝ) * ((xA.toReal - xB.toReal) * (xA.toReal + xB.toReal)) =
        -((xA.toReal - xB.toReal) * (xA.toReal + xB.toReal)) / 50 := by ring
    exact heq ▸ h1
  have hq := (harg.exp ((expOkB_iff _).mp hexp_ok)).mul ((hhalfA.mul hzwA).divPos (hhalfB.mul hzwB) hden_pos)
  have hrat := mass_ratio_eq_scaled hA_lt hB_lt xA.toReal xB.toReal
  dsimp only at hrat
  rw [← hrat] at hq
  exact ⟨hA_lt, hB_lt, ((SN.leB_iff _ _).mp hlo).trans hq.1, hq.2.trans ((SN.leB_iff _ _).mp hhi)⟩

private def BandAccHas (mid half : ℝ) (c : Fin 16 → ℝ) (x_ref c0 : ℝ) (R : ℕ)
    (acc : BandAcc) (sStart sCur : ℝ) : Prop :=
  let P : ℝ → ℝ := fun s => (∑ k : Fin 16, c k * Reference.mode s k.val) - c0
  let W : ℝ → ℝ := fun s => Real.exp (-(((mid + half * s) - x_ref) * ((mid + half * s) + x_ref)) / 50)
  sStart ≤ sCur ∧
  acc.mu.length = 12 ∧ acc.raw.length = 15 ∧
  (sStart < sCur → ∀ s ∈ Icc sStart sCur, |P s| ≤ (R : ℝ) / S) ∧
  acc.zw.Has (∫ s in sStart..sCur, W s) ∧
  (∀ k : Fin 12, (acc.mu.getD k.val Iv.zero).Has (∫ s in sStart..sCur, (P s) ^ k.val * (W s * Real.exp (-(P s) ^ 2 / 2)))) ∧
  (∀ k : Fin 15, (acc.raw.getD k.val Iv.zero).Has (∫ s in sStart..sCur, (P s) ^ k.val * W s))

set_option maxHeartbeats 600000 in
private lemma evalBandSPts_sound {midIv halfIv : Iv} {cIvs : Fin 16 → Iv} {x_ref c0 : SN} {R : ℕ}
    {mid half sStart : ℝ} {c : Fin 16 → ℝ}
    (hmid : midIv.Has mid) (hhalf : halfIv.Has half)
    (hc : ∀ k : Fin 16, (cIvs k).Has (c k)) :
    ∀ (pts : List SN) (s0 : SN) (acc : BandAcc),
      BandAccHas mid half c x_ref.toReal c0.toReal R acc sStart s0.toReal →
      (evalBandSPts midIv halfIv cIvs x_ref c0 R acc (s0 :: pts)).ok = true →
      BandAccHas mid half c x_ref.toReal c0.toReal R
        (evalBandSPts midIv halfIv cIvs x_ref c0 R acc (s0 :: pts)) sStart (listLast s0 pts).toReal := by
  intro pts; induction pts with
  | nil => intro s0 acc hacc _; simpa [evalBandSPts, listLast] using hacc
  | cons s1 rest ih =>
    intro s0 acc hacc hok
    have hacc_ok : acc.ok = true := by
      cases hc' : acc.ok
      · rw [evalBandSPts_ok_false _ _ _ _ _ _ _ _ hc'] at hok; exact absurd hok (by decide)
      · rfl
    unfold evalBandSPts at hok ⊢
    simp only [hacc_ok, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hok ⊢
    have hleB : s0.leB s1 = true := by
      cases hc' : s0.leB s1
      · simp only [hc', Bool.not_false, ↓reduceIte] at hok; exact absurd hok (by decide)
      · rfl
    simp only [hleB, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hok ⊢
    have hs01 : s0.toReal ≤ s1.toReal := (SN.leB_iff s0 s1).mp hleB
    have hds : s1.toReal - s0.toReal = ((s1.sub s0).mag : ℝ) / S := by
      have hsub := SN.toReal_sub s1 s0
      have hnn : 0 ≤ (s1.sub s0).toReal := by linarith only [hsub, hs01]
      rw [← hsub]; unfold SN.toReal at hnn ⊢; split_ifs at hnn ⊢
      · have hp : (0 : ℝ) ≤ ((s1.sub s0).mag : ℝ) / S := by positivity
        linarith only [hnn, hp]
      · rfl
    set ds := (s1.sub s0).mag
    set smIv := ((Iv.pt s0).add (Iv.pt s1)).divNat 2
    set sIv : Iv := ⟨s0, s1⟩
    set pm := (chebEvalIv 16 cIvs smIv).sub (Iv.pt c0)
    set xm := midIv.add (halfIv.mul smIv)
    set wmArg := negInv50.mul ((xm.sub (Iv.pt x_ref)).mul (xm.add (Iv.pt x_ref)))
    set wm := wmArg.exp
    set emArg := (Iv.pt negHalfSN).mul pm.sq
    set wem := wm.mul emArg.exp
    set sJ := Jet2.var sIv
    set pJ := (chebEvalJet2 16 cIvs sJ).sub (Jet2.const (Iv.pt c0))
    set xJ := (Jet2.const midIv).add ((Jet2.const halfIv).mul sJ)
    set wJArg := (Jet2.const negInv50).mul ((xJ.sub (Jet2.const (Iv.pt x_ref))).mul (xJ.add (Jet2.const (Iv.pt x_ref))))
    set wJ := wJArg.exp
    set eJArg := (Jet2.const (Iv.pt negHalfSN)).mul pJ.sq
    set weJ := wJ.mul eJArg.exp
    have hstep_ok : (Nat.ble pJ.v.maxAbs R && expOkB wmArg.hi && expOkB wJArg.v.hi &&
        expOkB emArg.hi && expOkB eJArg.v.hi) = true := by
      cases hc' : (Nat.ble pJ.v.maxAbs R && expOkB wmArg.hi && expOkB wJArg.v.hi &&
          expOkB emArg.hi && expOkB eJArg.v.hi)
      · simp only [hc', Bool.not_false, ↓reduceIte] at hok; exact absurd hok (by decide)
      · rfl
    simp only [hstep_ok, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hok ⊢
    simp only [Bool.and_eq_true, Nat.ble_eq] at hstep_ok
    obtain ⟨⟨⟨⟨hR_le, hexp1⟩, hexp2⟩, hexp3⟩, hexp4⟩ := hstep_ok
    obtain ⟨hsStart0, hlenMu, hlenRaw, hR_prev, hzw_prev, hmu_prev, hraw_prev⟩ := hacc
    set P : ℝ → ℝ := fun s => (∑ k : Fin 16, c k * Reference.mode s k.val) - c0.toReal
    set W : ℝ → ℝ := fun s => Real.exp (-(((mid + half * s) - x_ref.toReal) * ((mid + half * s) + x_ref.toReal)) / 50)
    have hsm : smIv.Has ((s0.toReal + s1.toReal) / 2) := by
      simpa using ((Iv.Has.pt (a := s0)).add (Iv.Has.pt (a := s1))).divNat (by norm_num : 0 < 2)
    have hpm : pm.Has (P ((s0.toReal + s1.toReal) / 2)) :=
      (chebEvalIv_sound (by norm_num : 0 < 16) hc hsm).sub Iv.Has.pt
    have harg_rew : ∀ u : ℝ, -(1 / 50 : ℝ) * ((u - x_ref.toReal) * (u + x_ref.toReal)) =
        -((u - x_ref.toReal) * (u + x_ref.toReal)) / 50 := fun u => by ring
    have hwm : wm.Has (W ((s0.toReal + s1.toReal) / 2)) :=
      (harg_rew _ ▸ negInv50_sound.mul (((hmid.add (hhalf.mul hsm)).sub Iv.Has.pt).mul
        ((hmid.add (hhalf.mul hsm)).add Iv.Has.pt))).exp ((expOkB_iff _).mp hexp1)
    have hem_rew : ∀ u : ℝ, -0.5 * u ^ 2 = -(u ^ 2) / 2 := fun u => by ring
    have hwem : wem.Has (W ((s0.toReal + s1.toReal) / 2) * Real.exp (-(P ((s0.toReal + s1.toReal) / 2)) ^ 2 / 2)) :=
      hwm.mul ((hem_rew _ ▸ (negHalfSN_eq ▸ Iv.Has.pt).mul hpm.sq).exp ((expOkB_iff _).mp hexp3))
    have hsJ : sJ.Has (fun s => s) s0.toReal s1.toReal := by
      simpa only [add_zero] using jet2_var_add (shift := 0) (fun s hs => by simpa only [add_zero] using hs)
    have hpJ : pJ.Has P s0.toReal s1.toReal :=
      (chebEvalJet2_sound (by norm_num : 0 < 16) hc (fun _ hs => hs)).sub (Jet2.Has.const Iv.Has.pt)
    have hxJ := (Jet2.Has.const hmid).add ((Jet2.Has.const hhalf).mul hsJ)
    have hwJ : wJ.Has W s0.toReal s1.toReal :=
      ((funext fun s => harg_rew (mid + half * s)) ▸
        (Jet2.Has.const negInv50_sound).mul ((hxJ.sub (Jet2.Has.const Iv.Has.pt)).mul (hxJ.add (Jet2.Has.const Iv.Has.pt)))).exp
        ((expOkB_iff _).mp hexp2)
    have hweJ : weJ.Has (fun s => W s * Real.exp (-(P s) ^ 2 / 2)) s0.toReal s1.toReal :=
      hwJ.mul (((funext fun s => hem_rew (P s)) ▸ (Jet2.Has.const (negHalfSN_eq ▸ Iv.Has.pt)).mul hpJ.sq).exp
        ((expOkB_iff _).mp hexp4))
    refine ih s1 _ ?_ hok
    have hlen_pM : ((ivPows pm 15).take 12 |>.map (fun p => p.mul wem)).length = 12 := by
      simp [ivPows_length]
    have hlen_bM : ((jet2Pows pJ 15).take 12 |>.map (fun p => p.mul weJ)).length = 12 := by
      simp [jet2Pows_length]
    have hlen_pR : ((ivPows pm 15).map (fun p => p.mul wm)).length = 15 := by simp [ivPows_length]
    have hlen_bR : ((jet2Pows pJ 15).map (fun p => p.mul wJ)).length = 15 := by simp [jet2Pows_length]
    refine ⟨hsStart0.trans hs01,
      (zipMidAdd_length ds acc.mu _ _ (by omega) (by omega)).trans hlenMu,
      (zipMidAdd_length ds acc.raw _ _ (by omega) (by omega)).trans hlenRaw,
      ?_, ?_, ?_, ?_⟩
    · intro hlt s hs
      rcases le_total s s0.toReal with hle | hge
      · rcases eq_or_lt_of_le hsStart0 with heq | hlt0
        · have hs_eq : s = s0.toReal := le_antisymm hle (heq ▸ hs.1)
          have h1 := (hpJ.2.2.1 s ⟨hs_eq.symm.le, hs01.trans' hs_eq.le⟩).abs_le_maxAbs
          exact h1.trans (div_le_div_of_nonneg_right (Nat.cast_le.mpr hR_le) S_pos.le)
        · exact hR_prev hlt0 s ⟨hs.1, hle⟩
      · have h1 := (hpJ.2.2.1 s ⟨hge, hs.2⟩).abs_le_maxAbs
        have h2 : (pJ.v.maxAbs : ℝ) / S ≤ (R : ℝ) / S :=
          div_le_div_of_nonneg_right (Nat.cast_le.mpr hR_le) S_pos.le
        exact h1.trans h2
    · have hd2 := jet2_toD2 hwJ
      have hc : Continuous W := continuous_iff_continuousAt.mpr fun x => (hd2.1 x).continuousAt
      have hadd := intervalIntegral.integral_add_adjacent_intervals
        (hc.intervalIntegrable (μ := volume) sStart s0.toReal) (hc.intervalIntegrable (μ := volume) s0.toReal s1.toReal)
      exact hadd ▸ midAdd_sound hzw_prev hwm hd2 hs01 hds
    · intro k
      rw [zipMidAdd_getD ds acc.mu _ _ k.val (by omega) (by omega) (by omega)]
      have hmid_k : (((ivPows pm 15).take 12).map (fun p => p.mul wem)).getD k.val Iv.zero =
          ((ivPows pm 15).getD k.val Iv.zero).mul wem := by
        simp [List.getD_eq_getElem?_getD, ivPows_length, show k.val < 15 by omega]
      have hbox_k : (((jet2Pows pJ 15).take 12).map (fun p => p.mul weJ)).getD k.val jet2Zero =
          ((jet2Pows pJ 15).getD k.val jet2Zero).mul weJ := by
        simp [List.getD_eq_getElem?_getD, jet2Pows_length, show k.val < 15 by omega]
      rw [hmid_k, hbox_k]
      have hm := (ivPows_getD_sound hpm 15 k.val (by omega)).mul hwem
      have hb := jet2_toD2 ((jet2Pows_getD_sound hpJ 15 k.val (by omega)).mul hweJ)
      have hc := continuous_iff_continuousAt.mpr fun x => (hb.1 x).continuousAt
      have hadd := intervalIntegral.integral_add_adjacent_intervals
        (hc.intervalIntegrable (μ := volume) sStart s0.toReal) (hc.intervalIntegrable (μ := volume) s0.toReal s1.toReal)
      exact hadd ▸ midAdd_sound (hmu_prev k) hm hb hs01 hds
    · intro k
      rw [zipMidAdd_getD ds acc.raw _ _ k.val (by omega) (by omega) (by omega)]
      have hmid_k : ((ivPows pm 15).map (fun p => p.mul wm)).getD k.val Iv.zero =
          ((ivPows pm 15).getD k.val Iv.zero).mul wm := by
        simp [List.getD_eq_getElem?_getD, ivPows_length, k.isLt]
      have hbox_k : ((jet2Pows pJ 15).map (fun p => p.mul wJ)).getD k.val jet2Zero =
          ((jet2Pows pJ 15).getD k.val jet2Zero).mul wJ := by
        simp [List.getD_eq_getElem?_getD, jet2Pows_length, k.isLt]
      rw [hmid_k, hbox_k]
      have hm := (ivPows_getD_sound hpm 15 k.val k.isLt).mul hwm
      have hb := jet2_toD2 ((jet2Pows_getD_sound hpJ 15 k.val k.isLt).mul hwJ)
      have hc := continuous_iff_continuousAt.mpr fun x => (hb.1 x).continuousAt
      have hadd := intervalIntegral.integral_add_adjacent_intervals
        (hc.intervalIntegrable (μ := volume) sStart s0.toReal) (hc.intervalIntegrable (μ := volume) s0.toReal s1.toReal)
      exact hadd ▸ midAdd_sound (hraw_prev k) hm hb hs01 hds

/-- Soundness of `certBandOk`: certifies `B.Has (shift C.signal (-δ))` AND `C.a < C.b` AND `Arc C.signal`
for any non-mirrored `C : Curve`! -/
theorem certBandOk_sound {sPts : List SN} {aIv bIv : Iv} {cIvs : Fin 16 → Iv} {x_ref : SN} {B : BandData}
    {C : Curve} {δ : ℝ}
    (hmirror : C.mirror = false)
    (ha : aIv.Has C.a) (hb : bIv.Has C.b)
    (hc0 : (cIvs 0).Has (C.coeff 0 - δ))
    (hcRest : ∀ k : Fin 16, k.val ≠ 0 → (cIvs k).Has (C.coeff k))
    (hok : certBandOk sPts aIv bIv cIvs x_ref B = true) :
    C.a < C.b ∧
    Arc C.signal (B.c0.toReal - (B.R : ℝ) / S + δ) (B.c0.toReal + (B.R : ℝ) / S + δ) ∧
    B.Has (shift C.signal (-δ)) := by
  unfold certBandOk at hok
  dsimp only at hok
  simp only [Bool.and_eq_true] at hok
  obtain ⟨⟨⟨⟨⟨hgrid_ok, hord⟩, hacc_ok⟩, hzw_pos⟩, hmu_ok⟩, hraw_ok⟩ := hok
  have hmid := (ha.add hb).divNat (by norm_num : 0 < 2)
  have hhalf := (hb.sub ha).divNat (by norm_num : 0 < 2)
  have hpos_of : ∀ {I : Iv} {x : ℝ}, posOkB I = true → I.Has x → 0 < x := fun {I x} hp hx => by
    unfold posOkB at hp; simp only [Bool.and_eq_true, Bool.not_eq_true', Nat.blt_eq] at hp
    have h1 : I.lo.toReal = (I.lo.mag : ℝ) / S := by simp [SN.toReal, hp.1.1.1]
    exact lt_of_lt_of_le (div_pos (Nat.cast_pos.mpr hp.1.1.2) S_pos) (h1 ▸ hx.1)
  have hC_lt : C.a < C.b := by have := hpos_of hord hhalf; linarith
  let cShift : Fin 16 → ℝ := fun k => if k.val = 0 then C.coeff 0 - δ else C.coeff k
  have hcShift : ∀ k : Fin 16, (cIvs k).Has (cShift k) := fun k => by
    by_cases hk0 : k.val = 0
    · have hk : k = 0 := Fin.ext hk0; subst hk; simpa [cShift] using hc0
    · have hval : cShift k = C.coeff k := if_neg hk0
      rw [hval]; exact hcRest k hk0
  obtain ⟨rest, hgrid, hlast⟩ := sGridEndsOk_sound hgrid_ok
  rw [hgrid] at hacc_ok hzw_pos hmu_ok hraw_ok
  have hzero : BandAccHas ((C.a + C.b) / 2) ((C.b - C.a) / 2) cShift x_ref.toReal B.c0.toReal B.R
      BandAcc.zero (SN.negOf S).toReal (SN.negOf S).toReal := by
    refine ⟨le_rfl, rfl, rfl, fun h => absurd h (lt_irrefl _),
      by simpa [BandAcc.zero] using Iv.Has.zero, ?_, ?_⟩
    · intro k
      have hk : (BandAcc.zero.mu.getD k.val Iv.zero) = Iv.zero := by fin_cases k <;> rfl
      rw [hk, intervalIntegral.integral_same]; exact Iv.Has.zero
    · intro k
      have hk : (BandAcc.zero.raw.getD k.val Iv.zero) = Iv.zero := by fin_cases k <;> rfl
      rw [hk, intervalIntegral.integral_same]; exact Iv.Has.zero
  have hfin := evalBandSPts_sound hmid hhalf hcShift rest (SN.negOf S) BandAcc.zero hzero hacc_ok
  have hneg1 : (SN.negOf S).toReal = -1 := by rw [SN.toReal_negOf, div_self S_pos.ne']
  rw [hlast, hneg1, SN.toReal_one] at hfin
  obtain ⟨_, _, _, hR_all, hzw_has, hmu_has, hraw_has⟩ := hfin
  have hR_Icc := hR_all (by norm_num : (-1 : ℝ) < 1)
  have hphys_eq : ∀ x : ℝ, C.physical x - δ = ∑ k : Fin 16, cShift k * Reference.mode (C.up x) k.val := fun x => by
    simp only [Curve.physical, hmirror, Bool.false_eq_true, ↓reduceIte]
    have hsplit : ∑ k : Fin 16, cShift k * Reference.mode (C.up x) k.val =
        (C.coeff 0 - δ) * Reference.mode (C.up x) 0 +
        ∑ k ∈ Finset.univ.erase (0 : Fin 16), C.coeff k * Reference.mode (C.up x) k.val := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (0 : Fin 16))]
      exact congrArg ((C.coeff 0 - δ) * Reference.mode (C.up x) 0 + ·)
        (Finset.sum_congr rfl fun k hk => by
          have hne : k.val ≠ 0 := fun h => (Finset.mem_erase.mp hk).1 (Fin.ext h)
          have hval : cShift k = C.coeff k := if_neg hne
          rw [hval])
    have hsplit2 : ∑ k : Fin 16, C.coeff k * Reference.mode (C.up x) k.val =
        C.coeff 0 * Reference.mode (C.up x) 0 +
        ∑ k ∈ Finset.univ.erase (0 : Fin 16), C.coeff k * Reference.mode (C.up x) k.val :=
      (Finset.add_sum_erase _ _ (Finset.mem_univ (0 : Fin 16))).symm
    rw [hsplit, hsplit2]; simp only [Reference.mode]; ring
  have hup_eq : ∀ s : ℝ, C.up ((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) = s := fun s => by
    unfold Curve.up; field_simp [(sub_pos.mpr hC_lt).ne']; ring
  have hup_mem : ∀ t : ℝ, C.up (Shape.Q C.a C.b t) ∈ Icc (-1 : ℝ) 1 := fun t => by
    have hq := Shape.Q_in hC_lt t
    have hpos : 0 < C.b - C.a := sub_pos.mpr hC_lt
    unfold Curve.up
    constructor
    · rw [le_sub_iff_add_le, neg_add_cancel]; exact div_nonneg (by linarith [hq.1]) hpos.le
    · rw [sub_le_iff_le_add, div_le_iff₀ hpos]; linarith [hq.2]
  have hcont_phys : Continuous (fun x => C.physical x - δ - B.c0.toReal) :=
    (C.smooth_physical.continuous.sub continuous_const).sub continuous_const
  have hcont_sig : Continuous C.signal := C.smooth_physical.continuous.comp (Cal.Q_cont hC_lt)
  have hR_shift : ∀ t : ℝ, |shift C.signal (-δ) t - B.c0.toReal| ≤ (B.R : ℝ) / S := fun t => by
    have hs := hup_mem t
    have heq : shift C.signal (-δ) t - B.c0.toReal =
        (∑ k : Fin 16, cShift k * Reference.mode (C.up (Shape.Q C.a C.b t)) k.val) - B.c0.toReal := by
      unfold shift Curve.signal; rw [← hphys_eq]; ring
    rw [heq]; exact hR_Icc _ hs
  have hArcC : Arc C.signal (B.c0.toReal - (B.R : ℝ) / S + δ) (B.c0.toReal + (B.R : ℝ) / S + δ) := by
    refine ⟨hcont_sig.measurable, fun t _ => ?_, fun t _ => hcont_sig.continuousAt⟩
    have h1 := abs_le.mp (hR_shift t); unfold shift at h1
    exact ⟨by linarith only [h1.1], by linarith only [h1.2]⟩
  refine ⟨hC_lt, hArcC, ⟨B.c0.toReal - (B.R : ℝ) / S, B.c0.toReal + (B.R : ℝ) / S, by
    simpa [sub_eq_add_neg, add_assoc] using hArcC.shifted (-δ)⟩, fun t _ => hR_shift t, ?_, ?_⟩
  · intro k
    have hcont_g : Continuous (fun x => (C.physical x - δ - B.c0.toReal) ^ k.val *
        Real.exp (-((C.physical x - δ - B.c0.toReal) ^ 2) / 2)) :=
      (hcont_phys.pow k.val).mul (Real.continuous_exp.comp ((hcont_phys.pow 2).neg.div_const 2))
    have havg := avg_Q_eq_scaled_ratio hC_lt x_ref.toReal hcont_g
    dsimp only at havg
    have hshift_eq : (fun t => (shift C.signal (-δ) t - B.c0.toReal) ^ k.val *
          Real.exp (-((shift C.signal (-δ) t - B.c0.toReal) ^ 2) / 2)) =
        fun t => (C.physical (Shape.Q C.a C.b t) - δ - B.c0.toReal) ^ k.val *
          Real.exp (-((C.physical (Shape.Q C.a C.b t) - δ - B.c0.toReal) ^ 2) / 2) := by
      ext t; unfold shift Curve.signal; ring_nf
    rw [hshift_eq, havg]
    have hnum_eq : (∫ s in (-1 : ℝ)..1,
        (C.physical ((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - δ - B.c0.toReal) ^ k.val *
          Real.exp (-((C.physical ((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - δ - B.c0.toReal) ^ 2) / 2) *
          Real.exp (-((((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - x_ref.toReal) *
            (((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) + x_ref.toReal)) / 50)) =
        ∫ s in (-1 : ℝ)..1,
          ((∑ j : Fin 16, cShift j * Reference.mode s j.val) - B.c0.toReal) ^ k.val *
            (Real.exp (-((((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - x_ref.toReal) *
              (((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) + x_ref.toReal)) / 50) *
            Real.exp (-((∑ j : Fin 16, cShift j * Reference.mode s j.val) - B.c0.toReal) ^ 2 / 2)) := by
      apply intervalIntegral.integral_congr; intro s _; dsimp only
      rw [hphys_eq, hup_eq]; ring
    rw [hnum_eq]
    have hq := (hmu_has k).divPos hzw_has hzw_pos
    unfold checkListCont at hmu_ok
    rw [List.all_eq_true] at hmu_ok
    have hk := hmu_ok k (List.mem_finRange k)
    simp only [Bool.and_eq_true] at hk
    exact ⟨((SN.leB_iff _ _).mp hk.1).trans hq.1, hq.2.trans ((SN.leB_iff _ _).mp hk.2)⟩
  · intro k
    have hcont_g : Continuous (fun x => (C.physical x - δ - B.c0.toReal) ^ k.val) := hcont_phys.pow k.val
    have havg := avg_Q_eq_scaled_ratio hC_lt x_ref.toReal hcont_g
    dsimp only at havg
    have hshift_eq : (fun t => (shift C.signal (-δ) t - B.c0.toReal) ^ k.val) =
        fun t => (C.physical (Shape.Q C.a C.b t) - δ - B.c0.toReal) ^ k.val := by
      ext t; unfold shift Curve.signal; ring_nf
    rw [hshift_eq, havg]
    have hnum_eq : (∫ s in (-1 : ℝ)..1,
        (C.physical ((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - δ - B.c0.toReal) ^ k.val *
          Real.exp (-((((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - x_ref.toReal) *
            (((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) + x_ref.toReal)) / 50)) =
        ∫ s in (-1 : ℝ)..1,
          ((∑ j : Fin 16, cShift j * Reference.mode s j.val) - B.c0.toReal) ^ k.val *
            Real.exp (-((((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) - x_ref.toReal) *
              (((C.a + C.b) / 2 + (C.b - C.a) / 2 * s) + x_ref.toReal)) / 50) := by
      apply intervalIntegral.integral_congr; intro s _; dsimp only
      rw [hphys_eq, hup_eq]
    rw [hnum_eq]
    have hq := (hraw_has k).divPos hzw_has hzw_pos
    unfold checkListCont at hraw_ok
    rw [List.all_eq_true] at hraw_ok
    have hk := hraw_ok k (List.mem_finRange k)
    simp only [Bool.and_eq_true] at hk
    exact ⟨((SN.leB_iff _ _).mp hk.1).trans hq.1, hq.2.trans ((SN.leB_iff _ _).mp hk.2)⟩

theorem evalBandSPts_ok_false_eq (midIv halfIv : Iv) (cIvs : Fin 16 → Iv) (x_ref c0 : SN) (R : ℕ)
    (acc : BandAcc) (pts : List SN) (h : acc.ok = false) :
    evalBandSPts midIv halfIv cIvs x_ref c0 R acc pts = acc := by
  cases pts with
  | nil => rfl
  | cons s0 rest =>
    cases rest with
    | nil => rfl
    | cons s1 rest' => simp [evalBandSPts, h]

/-- Chunking lemma: `evalBandSPts` over `pts1 ++ sMid :: pts2` splits cleanly at `sMid`! -/
theorem evalBandSPts_append (midIv halfIv : Iv) (cIvs : Fin 16 → Iv) (x_ref c0 : SN) (R : ℕ)
    (acc : BandAcc) (pts1 : List SN) (sMid : SN) (pts2 : List SN) :
    evalBandSPts midIv halfIv cIvs x_ref c0 R acc (pts1 ++ sMid :: pts2) =
    evalBandSPts midIv halfIv cIvs x_ref c0 R (evalBandSPts midIv halfIv cIvs x_ref c0 R acc (pts1 ++ [sMid])) (sMid :: pts2) := by
  induction pts1 generalizing acc with
  | nil => simp [evalBandSPts]
  | cons s0 rest ih =>
    cases rest with
    | nil =>
      simp only [List.nil_append, List.cons_append, evalBandSPts]
      split_ifs with h1 h2 h3
      · rw [evalBandSPts_ok_false_eq _ _ _ _ _ _ _ _ (Bool.eq_false_iff.mpr (by simpa using h1))]
      · rw [evalBandSPts_ok_false_eq _ _ _ _ _ _ _ _ rfl]
      · rw [evalBandSPts_ok_false_eq _ _ _ _ _ _ _ _ rfl]
      · rfl
    | cons s1 rest' =>
      simp only [List.cons_append, evalBandSPts]
      split_ifs with h1 h2 h3
      · rw [evalBandSPts_ok_false_eq _ _ _ _ _ _ _ _ (Bool.eq_false_iff.mpr (by simpa using h1))]
      · rw [evalBandSPts_ok_false_eq _ _ _ _ _ _ _ _ rfl]
      · rw [evalBandSPts_ok_false_eq _ _ _ _ _ _ _ _ rfl]
      · exact ih _

theorem certBandOk_of_acc {sPts : List SN} {aIv bIv : Iv} {cIvs : Fin 16 → Iv} {x_ref : SN}
    {acc : BandAcc} {B : BandData} {C : Curve} {δ : ℝ}
    (hmirror : C.mirror = false)
    (ha : aIv.Has C.a) (hb : bIv.Has C.b)
    (hc0 : (cIvs 0).Has (C.coeff 0 - δ))
    (hcRest : ∀ k : Fin 16, k.val ≠ 0 → (cIvs k).Has (C.coeff k))
    (hacc : evalBandSPts ((aIv.add bIv).divNat 2) ((bIv.sub aIv).divNat 2) cIvs x_ref B.c0 B.R BandAcc.zero sPts = acc)
    (hfin : certBandFinalOk sPts aIv bIv acc B = true) :
    C.a < C.b ∧
    Arc C.signal (B.c0.toReal - (B.R : ℝ) / S + δ) (B.c0.toReal + (B.R : ℝ) / S + δ) ∧
    B.Has (shift C.signal (-δ)) :=
  certBandOk_sound hmirror ha hb hc0 hcRest (by
    unfold certBandOk; unfold certBandFinalOk at hfin; dsimp only at hfin ⊢
    rw [hacc]; exact hfin)

end Witsenhausen.Anchor.Discharge.CalLinksBands

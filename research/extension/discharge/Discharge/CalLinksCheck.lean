import Discharge.CalLinksEval

/-! Tail bounds, structural `y`-grid midpoint quadrature, `u`-bin aggregation,
and `Cal.Link.Test` reduction for the supercharged `Cal.Link` verifier. -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalLinksCheck

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval

/-! ### Section 1: Rigorous Gaussian Tail Bounds (`tailBoundsU`) -/

/-- Upper bound on `(a / S) / (b / S) = a / b` in `S`-scaled `Nat` (valid for `0 < b`). -/
def ndivSUp (a b : ℕ) : ℕ := (Nat.add (b - 1) (Nat.mul S a)) / b

theorem le_ndivSUp (a : ℕ) {b : ℕ} (hb : 0 < b) :
    ((a : ℝ) / S) / ((b : ℝ) / S) ≤ (ndivSUp a b : ℝ) / S := by
  have hS : (0 : ℝ) < S := by unfold S; norm_num
  have hbR : (0 : ℝ) < b := Nat.cast_pos.mpr hb
  rw [div_div_div_cancel_right₀ hS.ne', div_le_div_iff₀ hbR hS]
  have hnat : S * a ≤ b * ndivSUp a b := by
    change S * a ≤ b * ((b - 1 + S * a) / b)
    have h1 : b * ((b - 1 + S * a) / b) + (b - 1 + S * a) % b = b - 1 + S * a :=
      Nat.div_add_mod (b - 1 + S * a) b
    have h2 : (b - 1 + S * a) % b < b := Nat.mod_lt _ hb
    omega
  have hR : (S : ℝ) * (a : ℝ) ≤ (b : ℝ) * (ndivSUp a b : ℝ) := by exact_mod_cast hnat
  linarith

/-- Upper bound on `phi (L / S) = (1 / √(2π)) * exp(-(L/S)^2 / 2)` in `S`-scaled `Nat`. -/
def phiUp (L : ℕ) : ℕ :=
  nmulUp invS2Pi.hi.mag (expNegUp ((L * L) / (2 * S)))

/-- Upper bound on `∫_{L/S}^∞ (a0 + a1 * t + a2 * t^2) * phi t dt` in `S`-scaled `Nat`
(valid whenever `0 < L`). -/
def polyTailUp (L a0 a1 a2 : ℕ) : ℕ :=
  let p := phiUp L
  let m0 := ndivSUp p L
  let m1 := p
  let m2 := nmulUp (L + ndivSUp (2 * S) L) p
  nmulUp a0 m0 + (nmulUp a1 m1 + nmulUp a2 m2)

theorem phiUp_sound {L : ℕ} : phi ((L : ℝ) / S) ≤ (phiUp L : ℝ) / S := by
  have hS : (0 : ℝ) < S := by unfold S; norm_num
  rw [phi_eq]
  have hinv : (√(2 * Real.pi))⁻¹ ≤ (invS2Pi.hi.mag : ℝ) / S := by
    have h1 := invS2Pi_sound.2
    have hneg : invS2Pi.hi.neg = false := rfl
    unfold SN.toReal at h1; simp only [hneg, Bool.false_eq_true, ↓reduceIte] at h1
    simpa [one_div] using h1
  have hq : (((L * L) / (2 * S) : ℕ) : ℝ) / S ≤ ((L : ℝ) / S) ^ 2 / 2 := by
    have hmul : (2 * S) * ((L * L) / (2 * S)) ≤ L * L := Nat.mul_div_le (L * L) (2 * S)
    have hmulR : (2 * (S : ℝ)) * (((L * L) / (2 * S) : ℕ) : ℝ) ≤ (L : ℝ) * (L : ℝ) := by
      exact_mod_cast hmul
    rw [div_pow, div_div, div_le_div_iff₀ hS (by positivity)]
    nlinarith
  have hexp : Real.exp (-(((L : ℝ) / S) ^ 2) / 2) ≤ (expNegUp ((L * L) / (2 * S)) : ℝ) / S := by
    calc Real.exp (-(((L : ℝ) / S) ^ 2) / 2)
        ≤ Real.exp (-((((L * L) / (2 * S) : ℕ) : ℝ) / S)) := Real.exp_le_exp.mpr (by linarith)
      _ ≤ (expNegUp ((L * L) / (2 * S)) : ℝ) / S := le_expNegUp _
  have hmul := mul_le_mul hinv hexp (Real.exp_pos _).le (by positivity)
  exact hmul.trans (le_nmulUp _ _)

theorem polyTailUp_sound {L a0 a1 a2 : ℕ} (hL : 0 < L) :
    ∫ t in Ioi ((L : ℝ) / S),
      (((a0 : ℝ) / S) + ((a1 : ℝ) / S) * t + ((a2 : ℝ) / S) * t ^ 2) * phi t ≤
      (polyTailUp L a0 a1 a2 : ℝ) / S := by
  have hS : (0 : ℝ) < S := by unfold S; norm_num
  have hLR : (0 : ℝ) < (L : ℝ) / S := div_pos (Nat.cast_pos.mpr hL) hS
  have hp0 : Integrable phi volume := by simpa only [pow_zero, one_mul] using integrable_pow_phi 0
  have hp1 : Integrable (fun t : ℝ => t * phi t) volume := by simpa only [pow_one] using integrable_pow_phi 1
  have hi0 : IntegrableOn (fun t : ℝ => ((a0 : ℝ) / S) * phi t) (Ioi ((L : ℝ) / S)) volume :=
    hp0.integrableOn.const_mul _
  have hi1 : IntegrableOn (fun t : ℝ => ((a1 : ℝ) / S) * (t * phi t)) (Ioi ((L : ℝ) / S)) volume :=
    hp1.integrableOn.const_mul _
  have hi2 : IntegrableOn (fun t : ℝ => ((a2 : ℝ) / S) * (t ^ 2 * phi t)) (Ioi ((L : ℝ) / S)) volume :=
    (integrable_pow_phi 2).integrableOn.const_mul _
  have hi01 : IntegrableOn (fun t : ℝ => ((a0 : ℝ) / S) * phi t + ((a1 : ℝ) / S) * (t * phi t)) (Ioi ((L : ℝ) / S)) volume :=
    hi0.add hi1
  have hsplit : (fun t : ℝ => (((a0 : ℝ) / S) + ((a1 : ℝ) / S) * t + ((a2 : ℝ) / S) * t ^ 2) * phi t) =
      fun t => (((a0 : ℝ) / S) * phi t + ((a1 : ℝ) / S) * (t * phi t)) + ((a2 : ℝ) / S) * (t ^ 2 * phi t) := by
    ext t; ring
  rw [hsplit, integral_add hi01 hi2, integral_add hi0 hi1,
      integral_const_mul, integral_const_mul, integral_const_mul]
  have hp := phiUp_sound (L := L)
  have hm0 : ∫ t in Ioi ((L : ℝ) / S), phi t ≤ (ndivSUp (phiUp L) L : ℝ) / S := by
    calc ∫ t in Ioi ((L : ℝ) / S), phi t
        ≤ phi ((L : ℝ) / S) / ((L : ℝ) / S) := gauss_tail_I0 hLR
      _ ≤ ((phiUp L : ℝ) / S) / ((L : ℝ) / S) := div_le_div_of_nonneg_right hp hLR.le
      _ ≤ (ndivSUp (phiUp L) L : ℝ) / S := le_ndivSUp _ hL
  have hm1 : ∫ t in Ioi ((L : ℝ) / S), t * phi t ≤ (phiUp L : ℝ) / S := by
    rw [gauss_tail_I1]; exact hp
  have hm2 : ∫ t in Ioi ((L : ℝ) / S), t ^ 2 * phi t ≤
      (nmulUp (L + ndivSUp (2 * S) L) (phiUp L) : ℝ) / S := by
    have h2L : 2 / ((L : ℝ) / S) ≤ (ndivSUp (2 * S) L : ℝ) / S := by
      have h2eq : (2 : ℝ) = ((2 * S : ℕ) : ℝ) / S := by push_cast; field_simp [hS.ne']
      rw [h2eq]; exact le_ndivSUp (2 * S) hL
    have hfac : (L : ℝ) / S + 2 / ((L : ℝ) / S) ≤ ((L + ndivSUp (2 * S) L : ℕ) : ℝ) / S := by
      rw [Nat.cast_add, add_div]; linarith
    calc ∫ t in Ioi ((L : ℝ) / S), t ^ 2 * phi t
        ≤ ((L : ℝ) / S + 2 / ((L : ℝ) / S)) * phi ((L : ℝ) / S) := gauss_tail_I2 hLR
      _ ≤ (((L + ndivSUp (2 * S) L : ℕ) : ℝ) / S) * ((phiUp L : ℝ) / S) :=
          mul_le_mul hfac hp (phi_pos _).le (by positivity)
      _ ≤ (nmulUp (L + ndivSUp (2 * S) L) (phiUp L) : ℝ) / S := le_nmulUp _ _
  have ht0 := (mul_le_mul_of_nonneg_left hm0 (by positivity)).trans (le_nmulUp a0 _)
  have ht1 := (mul_le_mul_of_nonneg_left hm1 (by positivity)).trans (le_nmulUp a1 _)
  have ht2 := (mul_le_mul_of_nonneg_left hm2 (by positivity)).trans (le_nmulUp a2 _)
  unfold polyTailUp
  push_cast
  rw [add_div, add_div]; linarith

/-- Output of `tailBoundsU`: `ok` flag plus 6 nonnegative `S`-scaled `Nat` tail upper bounds. -/
structure TailOut where
  ok : Bool
  t_nd : ℕ
  t_GB : ℕ
  t_dGA : ℕ
  t_dGB : ℕ
  t_varA : ℕ
  t_varB : ℕ
  deriving Repr, DecidableEq

/-- Helper: positive part `(x.toReal)+` bounded above in `S`-scaled `Nat`. -/
def posPartMag (x : SN) : ℕ := if x.neg then 0 else x.mag

theorem posPartMag_ge (x : SN) : x.toReal ≤ (posPartMag x : ℝ) / S := by
  unfold posPartMag SN.toReal
  cases hx : x.neg
  · simp
  · simp only [↓reduceIte, Nat.cast_zero, zero_div]
    have : (0 : ℝ) ≤ (x.mag : ℝ) / S := by positivity
    linarith

theorem posPartMag_ge_zero (x : SN) : (0 : ℝ) ≤ (posPartMag x : ℝ) / S := by positivity

/-- Upper bound `M_hi` on `M` (from `P.M`), `u_abs`, `inv1u_hi`, `one_p_u_hi`, and all 6 tails
for A-frame outside `[yA_lo, yA_hi]` and B-frame outside `[yB_lo, yB_hi]`. -/
def tailBoundsU (BA BB : BandData) (P : UBinParams) (yA_lo yA_hi yB_lo yB_hi : SN) : TailOut :=
  let u_abs := P.u_iv.maxAbs
  let inv1u_hi := posPartMag P.inv1u.hi
  let one_p_u_hi := posPartMag P.one_p_u.hi
  let M_hi := posPartMag P.M.hi
  let lA := BA.c0.sub (SN.pos BA.R)
  let rA := BA.c0.add (SN.pos BA.R)
  let lB := BB.c0.sub (SN.pos BB.R)
  let rB := BB.c0.add (SN.pos BB.R)
  let wA := 2 * BA.R
  let wB := 2 * BB.R
  let twoC_mag := twoC.hi.mag
  let gap_max := Nat.add (posPartMag (rB.sub lA)) (nmulUp twoC_mag u_abs)
  let varA_max := nmulUp wA wA
  let varB_max := nmulUp wB wB
  let c_2c_u := nmulUp twoC_mag u_abs
  -- A-frame RIGHT: L_AR = yA_hi - rA > 0
  let L_AR_sn := yA_hi.sub rA
  let ok_AR := !L_AR_sn.neg && (0 < L_AR_sn.mag)
  let L_AR := L_AR_sn.mag
  let dAR_B := Nat.add (rA.sub lB).mag (Nat.add c_2c_u wB)
  let c0_AR := Nat.add (nmulUp twoC_mag (Nat.add S varB_max))
    (nmulUp gap_max (Nat.add inv1u_hi (nmulUp twoC_mag dAR_B)))
  let c1_AR := nmulUp gap_max twoC_mag
  let e0_AR := Nat.add (nmulUp gap_max wA) (Nat.add S varA_max)
  let e1_AR := gap_max
  let t_dGA_R := nmulUp M_hi (polyTailUp L_AR (nmulUp c0_AR e0_AR)
    (Nat.add (nmulUp c0_AR e1_AR) (nmulUp c1_AR e0_AR)) (nmulUp c1_AR e1_AR))
  let v1_AR := Nat.add gap_max wA
  let v0_AR := Nat.add S (nmulUp v1_AR wA)
  let t_varA_R := nmulUp M_hi (polyTailUp L_AR (nmulUp c0_AR v0_AR)
    (Nat.add (nmulUp c0_AR v1_AR) (nmulUp c1_AR v0_AR)) (nmulUp c1_AR v1_AR))
  -- A-frame LEFT: L_AL = lB - (yA_lo + 0.4 * u_hi) > 0, yA_lo ≤ lA, s_AL = L_AL - wA > 0
  let twoC_uhi := (twoC.mul P.u_iv).hi
  let L_AL_sn := lB.sub (yA_lo.add twoC_uhi)
  let s_AL_sn := L_AL_sn.sub (SN.pos wA)
  let d_shiftA := posPartMag ((BA.c0.sub lB).add twoC_uhi)
  let expA_arg := Nat.add (nmulUp wA d_shiftA) ((nmulUp wA wA) / 2 + 1)
  let expA_dn := expNegDn expA_arg
  let ok_AL := !L_AL_sn.neg && (0 < L_AL_sn.mag) && yA_lo.leB lA &&
    !s_AL_sn.neg && (0 < s_AL_sn.mag) && (0 < expA_dn)
  let L_AL := L_AL_sn.mag
  let s_AL := s_AL_sn.mag
  let dAL_A := Nat.add (lB.sub rA).mag (Nat.add c_2c_u wA)
  let c0_AL := Nat.add (nmulUp twoC_mag (Nat.add S varB_max))
    (nmulUp gap_max (Nat.add inv1u_hi (nmulUp twoC_mag wB)))
  let c1_AL := nmulUp gap_max twoC_mag
  let e0_AL := Nat.add (nmulUp gap_max dAL_A) (Nat.add S varA_max)
  let e1_AL := gap_max
  let t_dGA_L := nmulUp one_p_u_hi (polyTailUp L_AL (nmulUp c0_AL e0_AL)
    (Nat.add (nmulUp c0_AL e1_AL) (nmulUp c1_AL e0_AL)) (nmulUp c1_AL e1_AL))
  let pref_AL := nmulUp one_p_u_hi (ndivSUp S expA_dn)
  let c0_ALs := Nat.add c0_AL (nmulUp c1_AL wA)
  let v1_ALs := Nat.add gap_max wA
  let v0_ALs := Nat.add S (nmulUp v1_ALs (Nat.add dAL_A wA))
  let t_varA_L := nmulUp pref_AL (polyTailUp s_AL (nmulUp c0_ALs v0_ALs)
    (Nat.add (nmulUp c0_ALs v1_ALs) (nmulUp c1_AL v0_ALs)) (nmulUp c1_AL v1_ALs))
  -- B-frame LEFT: L_BL = lB - yB_lo > 0
  let L_BL_sn := lB.sub yB_lo
  let ok_BL := !L_BL_sn.neg && (0 < L_BL_sn.mag)
  let L_BL := L_BL_sn.mag
  let dBL_A := Nat.add (lB.sub rA).mag (Nat.add c_2c_u wA)
  let c0_BL := Nat.add (nmulUp twoC_mag (Nat.add S varA_max))
    (nmulUp gap_max (Nat.add inv1u_hi (nmulUp twoC_mag dBL_A)))
  let c1_BL := nmulUp gap_max twoC_mag
  let e0_BL := Nat.add (nmulUp gap_max wB) (Nat.add S varB_max)
  let e1_BL := gap_max
  let t_nd_L := nmulUp (2 * gap_max) (polyTailUp L_BL c0_BL c1_BL 0)
  let gb0_BL := Nat.add (nmulUp gap_max wB) (2 * Nat.add S varB_max)
  let t_GB_L := nmulUp ((gap_max + 1) / 2) (polyTailUp L_BL gb0_BL gap_max 0)
  let t_dGB_L := polyTailUp L_BL (nmulUp c0_BL e0_BL)
    (Nat.add (nmulUp c0_BL e1_BL) (nmulUp c1_BL e0_BL)) (nmulUp c1_BL e1_BL)
  let v1_BL := Nat.add gap_max wB
  let v0_BL := Nat.add S (nmulUp v1_BL wB)
  let t_varB_L := polyTailUp L_BL (nmulUp c0_BL v0_BL)
    (Nat.add (nmulUp c0_BL v1_BL) (nmulUp c1_BL v0_BL)) (nmulUp c1_BL v1_BL)
  -- B-frame RIGHT: L_BR = (yB_hi - 0.4 * u_hi) - rA > 0, rB ≤ yB_hi, s_BR = L_BR - wB > 0
  let L_BR_sn := (yB_hi.sub twoC_uhi).sub rA
  let s_BR_sn := L_BR_sn.sub (SN.pos wB)
  let d_shiftB := posPartMag ((rA.sub BB.c0).add twoC_uhi)
  let expB_arg := Nat.add (nmulUp wB d_shiftB) ((nmulUp wB wB) / 2 + 1)
  let expB_dn := expNegDn expB_arg
  let ok_BR := !L_BR_sn.neg && (0 < L_BR_sn.mag) && rB.leB yB_hi &&
    !s_BR_sn.neg && (0 < s_BR_sn.mag) && (0 < expB_dn)
  let L_BR := L_BR_sn.mag
  let s_BR := s_BR_sn.mag
  let dBR_B := Nat.add (rA.sub lB).mag (Nat.add c_2c_u wB)
  let c0_BR := Nat.add (nmulUp twoC_mag (Nat.add S varA_max))
    (nmulUp gap_max (Nat.add inv1u_hi (nmulUp twoC_mag wA)))
  let c1_BR := nmulUp gap_max twoC_mag
  let e0_BR := Nat.add (nmulUp gap_max dBR_B) (Nat.add S varB_max)
  let e1_BR := gap_max
  let M_div_u := nmulUp M_hi inv1u_hi
  let t_nd_R := nmulUp M_div_u (nmulUp (2 * gap_max) (polyTailUp L_BR c0_BR c1_BR 0))
  let gb0_BR := Nat.add (nmulUp gap_max dBR_B) (2 * Nat.add S varB_max)
  let t_GB_R := nmulUp M_div_u (nmulUp ((gap_max + 1) / 2) (polyTailUp L_BR gb0_BR gap_max 0))
  let t_dGB_R := nmulUp M_div_u (polyTailUp L_BR (nmulUp c0_BR e0_BR)
    (Nat.add (nmulUp c0_BR e1_BR) (nmulUp c1_BR e0_BR)) (nmulUp c1_BR e1_BR))
  let pref_BR := nmulUp M_div_u (ndivSUp S expB_dn)
  let c0_BRs := Nat.add c0_BR (nmulUp c1_BR wB)
  let v1_BRs := Nat.add gap_max wB
  let v0_BRs := Nat.add S (nmulUp v1_BRs (Nat.add dBR_B wB))
  let t_varB_R := nmulUp pref_BR (polyTailUp s_BR (nmulUp c0_BRs v0_BRs)
    (Nat.add (nmulUp c0_BRs v1_BRs) (nmulUp c1_BR v0_BRs)) (nmulUp c1_BR v1_BRs))
  { ok := BA.c0.leB BB.c0 && ok_AR && ok_AL && ok_BL && ok_BR
    t_nd := Nat.add t_nd_L t_nd_R
    t_GB := Nat.add t_GB_L t_GB_R
    t_dGA := Nat.add t_dGA_L t_dGA_R
    t_dGB := Nat.add t_dGB_L t_dGB_R
    t_varA := Nat.add t_varA_L t_varA_R
    t_varB := Nat.add t_varB_L t_varB_R }

/-! ### Helper lemmas for `tailBoundsU_sound` -/

lemma phi_anti_nonneg {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) : phi y ≤ phi x := by
  rw [phi_eq, phi_eq]
  refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (by positivity)
  have : x ^ 2 ≤ y ^ 2 := by nlinarith
  linarith

lemma phi_mono_nonpos {x y : ℝ} (hy : y ≤ 0) (hxy : x ≤ y) : phi x ≤ phi y := by
  rw [← phi_neg x, ← phi_neg y]
  exact phi_anti_nonneg (by linarith) (by linarith)

lemma den_le_phi_right {a : ℝ → ℝ} {la ra r z : ℝ} (ha : Arc a la ra) (hz : r ≤ z)
    (hr : ∀ s ∈ Ioo (0 : ℝ) 1, a s ≤ r) :
    den a z ≤ phi (z - r) := by
  unfold den
  rw [← avg_const (phi (z - r))]
  refine integral_mono_ae ((ha.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))).int)
    (small_const _).int ?_
  filter_upwards [uniform_ae] with s hs
  exact phi_anti_nonneg (by linarith) (by linarith [hr s hs])

lemma den_le_phi_left {a : ℝ → ℝ} {la ra l z : ℝ} (ha : Arc a la ra) (hz : z ≤ l)
    (hl : ∀ s ∈ Ioo (0 : ℝ) 1, l ≤ a s) :
    den a z ≤ phi (l - z) := by
  unfold den
  rw [← avg_const (phi (l - z))]
  refine integral_mono_ae ((ha.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))).int)
    (small_const _).int ?_
  filter_upwards [uniform_ae] with s hs
  rw [← phi_neg (l - z)]
  exact phi_mono_nonpos (by linarith) (by linarith [hl s hs])

lemma den_ge_phi_left {a : ℝ → ℝ} {la ra l r z : ℝ} (ha : Arc a la ra) (hz : z ≤ l)
    (hlr : ∀ s ∈ Ioo (0 : ℝ) 1, a s ∈ Icc l r) :
    phi (z - r) ≤ den a z := by
  unfold den
  rw [← avg_const (phi (z - r))]
  refine integral_mono_ae (small_const _).int
    ((ha.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))).int) ?_
  filter_upwards [uniform_ae] with s hs
  exact phi_mono_nonpos (by linarith [(hlr s hs).1]) (by linarith [(hlr s hs).2])

lemma den_ge_phi_right {a : ℝ → ℝ} {la ra l r z : ℝ} (ha : Arc a la ra) (hz : r ≤ z)
    (hlr : ∀ s ∈ Ioo (0 : ℝ) 1, a s ∈ Icc l r) :
    phi (z - l) ≤ den a z := by
  unfold den
  rw [← avg_const (phi (z - l))]
  refine integral_mono_ae (small_const _).int
    ((ha.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))).int) ?_
  filter_upwards [uniform_ae] with s hs
  exact phi_anti_nonneg (by linarith [(hlr s hs).2]) (by linarith [(hlr s hs).1])

lemma band_mem_Icc {B : BandData} {a : ℝ → ℝ} (hB : B.Has a) :
    ∀ s ∈ Ioo (0 : ℝ) 1, a s ∈ Icc (B.c0.toReal - (B.R : ℝ) / S) (B.c0.toReal + (B.R : ℝ) / S) :=
  fun s hs => by have := abs_le.mp (hB.2.1 s hs); exact ⟨by linarith, by linarith⟩

lemma solo_mem_band {B : BandData} {a : ℝ → ℝ} (hB : B.Has a) (z : ℝ) :
    solo a z ∈ Icc (B.c0.toReal - (B.R : ℝ) / S) (B.c0.toReal + (B.R : ℝ) / S) := by
  obtain ⟨la, ra, ha⟩ := hB.1
  have hlo := B.c0.toReal - (B.R : ℝ) / S
  have hhi := B.c0.toReal + (B.R : ℝ) / S
  have hden := den_pos ha z
  have hphi : Small (fun s => phi (z - a s)) :=
    ha.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))
  constructor
  · rw [solo, le_div_iff₀ hden]
    have h1 : (B.c0.toReal - (B.R : ℝ) / S) * den a z = avg (fun s => (B.c0.toReal - (B.R : ℝ) / S) * phi (z - a s)) :=
      (avg_scale _ _).symm
    rw [h1]; unfold num
    refine integral_mono_ae ((small_const _).mul hphi).int (ha.small.mul hphi).int ?_
    filter_upwards [uniform_ae] with s hs
    exact mul_le_mul_of_nonneg_right (band_mem_Icc hB s hs).1 (phi_pos _).le
  · rw [solo, div_le_iff₀ hden]
    have h1 : (B.c0.toReal + (B.R : ℝ) / S) * den a z = avg (fun s => (B.c0.toReal + (B.R : ℝ) / S) * phi (z - a s)) :=
      (avg_scale _ _).symm
    rw [h1]; unfold num
    refine integral_mono_ae (ha.small.mul hphi).int ((small_const _).mul hphi).int ?_
    filter_upwards [uniform_ae] with s hs
    exact mul_le_mul_of_nonneg_right (band_mem_Icc hB s hs).2 (phi_pos _).le

lemma varSolo_le_band {B : BandData} {a : ℝ → ℝ} (hB : B.Has a) (z : ℝ) :
    varSolo a z ≤ (2 * (B.R : ℝ) / S) ^ 2 := by
  obtain ⟨la, ra, ha⟩ := hB.1
  have hden := den_pos ha z
  have hsol := solo_mem_band hB z
  have hphi : Small (fun s => phi (z - a s)) :=
    ha.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))
  rw [varSolo, div_le_iff₀ hden]
  have h1 : (2 * (B.R : ℝ) / S) ^ 2 * den a z = avg (fun s => (2 * (B.R : ℝ) / S) ^ 2 * phi (z - a s)) :=
    (avg_scale _ _).symm
  rw [h1]
  refine integral_mono_ae (((ha.small.sub (small_const _)).pow 2).mul hphi).int ((small_const _).mul hphi).int ?_
  filter_upwards [uniform_ae] with s hs
  have hm := band_mem_Icc hB s hs
  have h2R : 2 * (B.R : ℝ) / S = (B.R : ℝ) / S + (B.R : ℝ) / S := by ring
  have hdiff : |a s - solo a z| ≤ 2 * (B.R : ℝ) / S := abs_le.mpr ⟨by linarith [hm.1, hsol.2, h2R], by linarith [hm.2, hsol.1, h2R]⟩
  have hsq : (a s - solo a z) ^ 2 ≤ (2 * (B.R : ℝ) / S) ^ 2 := by
    rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hdiff 2
  exact mul_le_mul_of_nonneg_right hsq (phi_pos _).le

lemma wBA_mem_Icc {M u : ℝ} {a b : ℝ → ℝ} {la ra lb rb : ℝ}
    (ha : Arc a la ra) (hb : Arc b lb rb) (hM : 0 < M) (h1u : 0 < 1 + u) (z : ℝ) :
    0 ≤ wBA M 0.2 a b u z ∧ wBA M 0.2 a b u z ≤ 1 := by
  unfold wBA
  have h1 : 0 < M * den a z := mul_pos hM (den_pos ha z)
  have h2 : 0 < (1 + u) * den b (z + 0.4 * u) := mul_pos h1u (den_pos hb _)
  have h3 : (1 + u) * den b (z + 2 * 0.2 * u) = (1 + u) * den b (z + 0.4 * u) := by ring_nf
  rw [h3]
  exact ⟨div_nonneg h2.le (add_pos h1 h2).le, (div_le_one (add_pos h1 h2)).mpr (by linarith)⟩

lemma wAA_mem_Icc {M u : ℝ} {a b : ℝ → ℝ} {la ra lb rb : ℝ}
    (ha : Arc a la ra) (hb : Arc b lb rb) (hM : 0 < M) (h1u : 0 < 1 + u) (z : ℝ) :
    0 ≤ wAA M 0.2 a b u z ∧ wAA M 0.2 a b u z ≤ 1 := by
  unfold wAA
  have h1 : 0 < M * den a z := mul_pos hM (den_pos ha z)
  have h2 : 0 < (1 + u) * den b (z + 0.4 * u) := mul_pos h1u (den_pos hb _)
  have h3 : (1 + u) * den b (z + 2 * 0.2 * u) = (1 + u) * den b (z + 0.4 * u) := by ring_nf
  rw [h3]
  exact ⟨div_nonneg h1.le (add_pos h1 h2).le, (div_le_one (add_pos h1 h2)).mpr (by linarith)⟩

lemma wAB_mem_Icc {M u : ℝ} {a b : ℝ → ℝ} {la ra lb rb : ℝ}
    (ha : Arc a la ra) (hb : Arc b lb rb) (hM : 0 < M) (h1u : 0 < 1 + u) (z : ℝ) :
    0 ≤ wAB M 0.2 a b u z ∧ wAB M 0.2 a b u z ≤ 1 := by
  have heq : wAB M 0.2 a b u z = wAA M 0.2 a b u (z - 0.4 * u) := by
    unfold wAB wAA; ring_nf
  rw [heq]; exact wAA_mem_Icc ha hb hM h1u _

lemma wBB_mem_Icc {M u : ℝ} {a b : ℝ → ℝ} {la ra lb rb : ℝ}
    (ha : Arc a la ra) (hb : Arc b lb rb) (hM : 0 < M) (h1u : 0 < 1 + u) (z : ℝ) :
    0 ≤ wBB M 0.2 a b u z ∧ wBB M 0.2 a b u z ≤ 1 := by
  have heq : wBB M 0.2 a b u z = wBA M 0.2 a b u (z - 0.4 * u) := by
    unfold wBB wBA; ring_nf
  rw [heq]; exact wBA_mem_Icc ha hb hM h1u _

lemma integral_Ioi_comp_sub_right (g : ℝ → ℝ) (a shift : ℝ) :
    ∫ z in Ioi a, g (z - shift) = ∫ t in Ioi (a - shift), g t := by
  rw [← integral_indicator measurableSet_Ioi, ← integral_indicator measurableSet_Ioi]
  have h := MeasureTheory.integral_sub_right_eq_self (μ := volume) (fun t => (Ioi (a - shift)).indicator g t) shift
  rw [← h]; congr 1; ext z
  by_cases hz : a < z
  · have hz' : a - shift < z - shift := by linarith
    simp [Set.indicator_of_mem, mem_Ioi, hz, hz']
  · have hz' : ¬ (a - shift < z - shift) := by linarith
    simp [Set.indicator_of_notMem, mem_Ioi, hz, hz']

lemma integral_Iio_eq_Ioi_neg (g : ℝ → ℝ) (a : ℝ) :
    ∫ z in Iio a, g z = ∫ w in Ioi (-a), g (-w) := by
  rw [← integral_indicator measurableSet_Iio, ← integral_indicator measurableSet_Ioi]
  have h := MeasureTheory.integral_neg_eq_self (fun w => (Ioi (-a)).indicator (fun x => g (-x)) w)
  rw [← h]; congr 1; ext z
  by_cases hz : z < a
  · have hz' : -a < -z := by linarith
    simp [Set.indicator_of_mem, mem_Iio, mem_Ioi, hz, hz']
  · have hz' : ¬ (-a < -z) := by linarith
    simp [Set.indicator_of_notMem, mem_Iio, mem_Ioi, hz, hz']

/-- General right-tail integral bound: `∫_{z > a} |f z| dz ≤ C * polyTailUp(L)` for `t = z - shift ≥ L/S`. -/
lemma right_tail_poly_bound {f : ℝ → ℝ} {a shift C : ℝ} {L a0 a1 a2 : ℕ}
    (hf : Integrable f volume) (hL : 0 < L) (hC : 0 ≤ C) (haL : (L : ℝ) / S ≤ a - shift)
    (hbound : ∀ z ∈ Ioi a,
      |f z| ≤ C * ((((a0 : ℝ) / S) + ((a1 : ℝ) / S) * (z - shift) + ((a2 : ℝ) / S) * (z - shift) ^ 2) * phi (z - shift))) :
    ∫ z in Ioi a, |f z| ≤ C * ((polyTailUp L a0 a1 a2 : ℝ) / S) := by
  let g (t : ℝ) := (((a0 : ℝ) / S) + ((a1 : ℝ) / S) * t + ((a2 : ℝ) / S) * t ^ 2) * phi t
  have hp0 : Integrable phi volume := by simpa only [pow_zero, one_mul] using integrable_pow_phi 0
  have hp1 : Integrable (fun t : ℝ => t * phi t) volume := by simpa only [pow_one] using integrable_pow_phi 1
  have hg_int : Integrable g volume := by
    have h0 := hp0.const_mul ((a0 : ℝ) / S)
    have h1 := hp1.const_mul ((a1 : ℝ) / S)
    have h2 := (integrable_pow_phi 2).const_mul ((a2 : ℝ) / S)
    have heq : g = fun t => ((a0 : ℝ) / S) * phi t + ((a1 : ℝ) / S) * (t * phi t) + ((a2 : ℝ) / S) * (t ^ 2 * phi t) := by
      ext t; dsimp only [g]; ring
    rw [heq]; exact (h0.add h1).add h2
  have h1 : ∫ z in Ioi a, |f z| ≤ ∫ z in Ioi a, C * g (z - shift) :=
    setIntegral_mono_on hf.abs.integrableOn ((hg_int.comp_sub_right shift).const_mul C).integrableOn measurableSet_Ioi hbound
  refine h1.trans ?_
  rw [integral_const_mul, integral_Ioi_comp_sub_right g a shift]
  refine mul_le_mul_of_nonneg_left ?_ hC
  have hnn : ∀ t ∈ Ioi ((L : ℝ) / S), 0 ≤ g t := fun t ht => by
    have ht0 : 0 ≤ t := le_trans (by positivity) (le_of_lt ht)
    dsimp only [g]; exact mul_nonneg (by positivity) (phi_pos t).le
  have hmono : ∫ t in Ioi (a - shift), g t ≤ ∫ t in Ioi ((L : ℝ) / S), g t :=
    setIntegral_mono_set hg_int.integrableOn
      ((ae_restrict_iff' measurableSet_Ioi).mpr (Filter.Eventually.of_forall hnn))
      (Filter.Eventually.of_forall fun t ht => lt_of_le_of_lt haL ht)
  exact hmono.trans (polyTailUp_sound hL)

/-- General left-tail integral bound: `∫_{z ≤ a} |f z| dz ≤ C * polyTailUp(L)` for `t = shift - z ≥ L/S`. -/
lemma left_tail_poly_bound {f : ℝ → ℝ} {a shift C : ℝ} {L a0 a1 a2 : ℕ}
    (hf : Integrable f volume) (hL : 0 < L) (hC : 0 ≤ C) (haL : (L : ℝ) / S ≤ shift - a)
    (hbound : ∀ z ∈ Iic a,
      |f z| ≤ C * ((((a0 : ℝ) / S) + ((a1 : ℝ) / S) * (shift - z) + ((a2 : ℝ) / S) * (shift - z) ^ 2) * phi (shift - z))) :
    ∫ z in Iic a, |f z| ≤ C * ((polyTailUp L a0 a1 a2 : ℝ) / S) := by
  have hIic : ∫ z in Iic a, |f z| = ∫ w in Ioi (-a), |f (-w)| :=
    (setIntegral_congr_set Iio_ae_eq_Iic.symm).trans (integral_Iio_eq_Ioi_neg (fun z => |f z|) a)
  rw [hIic]
  refine right_tail_poly_bound (f := fun w => f (-w)) (a := -a) (shift := -shift) (C := C)
    (hf.comp_neg) hL hC (by linarith) ?_
  intro w hw
  have hza : -w ∈ Iic a := by simp only [mem_Ioi] at hw; simp only [mem_Iic]; linarith
  have heq : shift - (-w) = w - (-shift) := by ring
  simpa only [heq] using hbound (-w) hza

/-- Gaussian exponential tilt identity: `phi t * exp (w * (t + d)) = exp (w * d + w^2 / 2) * phi (t - w)`. -/
lemma phi_mul_exp_tilt (t w d : ℝ) :
    phi t * Real.exp (w * (t + d)) = Real.exp (w * d + w ^ 2 / 2) * phi (t - w) := by
  rw [phi_eq, phi_eq]
  have : Real.exp (-(t ^ 2) / 2) * Real.exp (w * (t + d)) =
      Real.exp (w * d + w ^ 2 / 2) * Real.exp (-((t - w) ^ 2) / 2) := by
    rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring
  calc (√(2 * Real.pi))⁻¹ * Real.exp (-(t ^ 2) / 2) * Real.exp (w * (t + d))
      = (√(2 * Real.pi))⁻¹ * (Real.exp (-(t ^ 2) / 2) * Real.exp (w * (t + d))) := by ring
    _ = (√(2 * Real.pi))⁻¹ * (Real.exp (w * d + w ^ 2 / 2) * Real.exp (-((t - w) ^ 2) / 2)) := by rw [this]
    _ = Real.exp (w * d + w ^ 2 / 2) * ((√(2 * Real.pi))⁻¹ * Real.exp (-((t - w) ^ 2) / 2)) := by ring

/-- Pointwise density ratio on left tail: for `z ≤ lA ≤ a s ≤ rA`, `phi (z - a s) / den a z ≤ exp (2 * RA * (cA - z))`. -/
lemma phi_div_den_left {B : BandData} {a : ℝ → ℝ} (hB : B.Has a) {z s : ℝ}
    (hs : s ∈ Ioo (0 : ℝ) 1) (hz : z ≤ B.c0.toReal - (B.R : ℝ) / S) :
    phi (z - a s) / den a z ≤ Real.exp (2 * ((B.R : ℝ) / S) * (B.c0.toReal - z)) := by
  obtain ⟨la, ra, ha⟩ := hB.1
  have hm := band_mem_Icc hB s hs
  have hnum : phi (z - a s) ≤ phi (z - (B.c0.toReal - (B.R : ℝ) / S)) :=
    phi_mono_nonpos (by linarith) (by linarith [hm.1])
  have hden_ge : phi (z - (B.c0.toReal + (B.R : ℝ) / S)) ≤ den a z :=
    den_ge_phi_left ha hz (band_mem_Icc hB)
  have hdiv : phi (z - a s) / den a z ≤
      phi (z - (B.c0.toReal - (B.R : ℝ) / S)) / phi (z - (B.c0.toReal + (B.R : ℝ) / S)) :=
    div_le_div₀ (phi_pos _).le hnum (phi_pos _) hden_ge
  refine hdiv.trans_eq ?_
  rw [phi_eq, phi_eq, mul_div_mul_left _ _ (by positivity), ← Real.exp_sub]
  congr 1; ring

/-- Pointwise density ratio on right tail: for `lB ≤ b s ≤ rB ≤ z`, `phi (z - b s) / den b z ≤ exp (2 * RB * (z - cB))`. -/
lemma phi_div_den_right {B : BandData} {b : ℝ → ℝ} (hB : B.Has b) {z s : ℝ}
    (hs : s ∈ Ioo (0 : ℝ) 1) (hz : B.c0.toReal + (B.R : ℝ) / S ≤ z) :
    phi (z - b s) / den b z ≤ Real.exp (2 * ((B.R : ℝ) / S) * (z - B.c0.toReal)) := by
  obtain ⟨lb, rb, hb⟩ := hB.1
  have hm := band_mem_Icc hB s hs
  have hnum : phi (z - b s) ≤ phi (z - (B.c0.toReal + (B.R : ℝ) / S)) :=
    phi_anti_nonneg (by linarith) (by linarith [hm.2])
  have hden_ge : phi (z - (B.c0.toReal - (B.R : ℝ) / S)) ≤ den b z :=
    den_ge_phi_right hb hz (band_mem_Icc hB)
  have hdiv : phi (z - b s) / den b z ≤
      phi (z - (B.c0.toReal + (B.R : ℝ) / S)) / phi (z - (B.c0.toReal - (B.R : ℝ) / S)) :=
    div_le_div₀ (phi_pos _).le hnum (phi_pos _) hden_ge
  refine hdiv.trans_eq ?_
  rw [phi_eq, phi_eq, mul_div_mul_left _ _ (by positivity), ← Real.exp_sub]
  congr 1; ring

/-- Splitting a real integral into `[a, b]` plus two tails `Iic a` and `Ioi b`. -/
lemma abs_integral_sub_intervalIntegral_le {f : ℝ → ℝ} {a b a0 b0 : ℝ}
    (hf : Integrable f volume) (hab : a ≤ b) (ha : a ≤ a0) (hb : b0 ≤ b) :
    |(∫ z, f z) - ∫ z in a..b, f z| ≤ (∫ z in Iic a0, |f z|) + ∫ z in Ioi b0, |f z| := by
  have h1 : (∫ z, f z) = (∫ z in Iic b, f z) + ∫ z in Ioi b, f z :=
    (integral_add_compl measurableSet_Iic hf).symm.trans (by rw [compl_Iic])
  have h2 : (∫ z in Iic b, f z) = (∫ z in Iic a, f z) + ∫ z in Ioc a b, f z := by
    have hunion : Iic b = Iic a ∪ Ioc a b := (Iic_union_Ioc_eq_Iic hab).symm
    rw [hunion, setIntegral_union (Iic_disjoint_Ioc le_rfl) measurableSet_Ioc hf.integrableOn hf.integrableOn]
  have hsub : (∫ z, f z) - ∫ z in a..b, f z = (∫ z in Iic a, f z) + ∫ z in Ioi b, f z := by
    rw [intervalIntegral.integral_of_le hab, h1, h2]; ring
  rw [hsub]
  calc |(∫ z in Iic a, f z) + ∫ z in Ioi b, f z|
      ≤ |∫ z in Iic a, f z| + |∫ z in Ioi b, f z| := abs_add_le _ _
    _ ≤ (∫ z in Iic a, |f z|) + ∫ z in Ioi b, |f z| :=
        add_le_add abs_integral_le_integral_abs abs_integral_le_integral_abs
    _ ≤ (∫ z in Iic a0, |f z|) + ∫ z in Ioi b0, |f z| := by
        refine add_le_add
          (setIntegral_mono_set hf.abs.integrableOn (Filter.Eventually.of_forall fun _ => abs_nonneg _)
            (Filter.Eventually.of_forall fun z hz => le_trans hz ha))
          (setIntegral_mono_set hf.abs.integrableOn (Filter.Eventually.of_forall fun _ => abs_nonneg _)
            (Filter.Eventually.of_forall fun z hz => lt_of_le_of_lt hb hz))

/-! ### `tailBoundsU_sound`: All 6 rigorous tail bounds in one theorem -/

private lemma nat_cast_add_div_S (x y : ℕ) :
    ((Nat.add x y : ℕ) : ℝ) / S = (x : ℝ) / S + (y : ℝ) / S := by
  change ((x + y : ℕ) : ℝ) / S = _; rw [Nat.cast_add, add_div]

private lemma S_div_S : ((S : ℕ) : ℝ) / S = 1 := by
  have hS : (0 : ℝ) < S := by unfold S; norm_num
  exact div_self hS.ne'

private lemma le_exp_of_ndivSUp {x : ℝ} {n : ℕ} (hx : x ≤ (n : ℝ) / S) (hdn : 0 < expNegDn n) :
    Real.exp x ≤ (ndivSUp S (expNegDn n) : ℝ) / S := by
  have hS : (0 : ℝ) < S := by unfold S; norm_num
  have hdnR : (0 : ℝ) < (expNegDn n : ℝ) / S := div_pos (Nat.cast_pos.mpr hdn) hS
  have h1 : Real.exp x ≤ (Real.exp (-((n : ℝ) / S)))⁻¹ := by
    rw [← Real.exp_neg, neg_neg]; exact Real.exp_le_exp.mpr hx
  have h2 : (Real.exp (-((n : ℝ) / S)))⁻¹ ≤ ((expNegDn n : ℝ) / S)⁻¹ :=
    inv_anti₀ hdnR (expNegDn_le n)
  have h3 : ((expNegDn n : ℝ) / S)⁻¹ = ((S : ℝ) / S) / ((expNegDn n : ℝ) / S) := by
    rw [div_self hS.ne', one_div]
  exact (h1.trans h2).trans (h3 ▸ le_ndivSUp S hdn)

private lemma twoC_hi_ge : (0.4 : ℝ) ≤ (twoC.hi.mag : ℝ) / S := by
  have h1 := twoC_sound.2
  have hneg : twoC.hi.neg = false := rfl
  unfold SN.toReal at h1; simp only [hneg, Bool.false_eq_true, ↓reduceIte] at h1
  exact h1

private lemma abs_sub_le_mag {x y : SN} : |x.toReal - y.toReal| ≤ ((x.sub y).mag : ℝ) / S := by
  rw [← SN.toReal_sub]
  unfold SN.toReal
  cases (x.sub y).neg <;> simp [abs_of_nonneg (show (0 : ℝ) ≤ ((x.sub y).mag : ℝ) / S by positivity)]

private lemma sn_nonneg_toReal {x : SN} (h : x.neg = false) : x.toReal = (x.mag : ℝ) / S := by
  unfold SN.toReal; simp [h]

private lemma two_mul_div_S (n : ℕ) : ((2 * n : ℕ) : ℝ) / S = 2 * ((n : ℝ) / S) := by
  push_cast; ring

private lemma integrable_of_poly_exp_shift {f : ℝ → ℝ} {c0 R A0 A1 A2 : ℝ}
    (hf : Continuous f) (hbound : ∀ z, |f z| ≤ (A0 + A1 * |z - c0| + A2 * |z - c0| ^ 2) *
      (phi 0 * Real.exp (-((z - c0) ^ 2 / 2) + R * |z - c0|))) :
    Integrable f volume := by
  have i0 : Integrable (fun t : ℝ => phi 0 * Real.exp (-(t ^ 2 / 2) + R * |t|)) volume := by
    simpa only [pow_zero, one_mul] using integrable_poly_exp_gauss R 0
  have i1 : Integrable (fun t : ℝ => |t| * (phi 0 * Real.exp (-(t ^ 2 / 2) + R * |t|))) volume := by
    simpa only [pow_one] using integrable_poly_exp_gauss R 1
  have i2 : Integrable (fun t : ℝ => |t| ^ 2 * (phi 0 * Real.exp (-(t ^ 2 / 2) + R * |t|))) volume :=
    integrable_poly_exp_gauss R 2
  have hg : Integrable (fun t : ℝ => (A0 + A1 * |t| + A2 * |t| ^ 2) *
      (phi 0 * Real.exp (-(t ^ 2 / 2) + R * |t|))) volume := by
    have heq : (fun t : ℝ => (A0 + A1 * |t| + A2 * |t| ^ 2) *
        (phi 0 * Real.exp (-(t ^ 2 / 2) + R * |t|))) =
        fun t => A0 * (phi 0 * Real.exp (-(t ^ 2 / 2) + R * |t|)) +
          A1 * (|t| * (phi 0 * Real.exp (-(t ^ 2 / 2) + R * |t|))) +
          A2 * (|t| ^ 2 * (phi 0 * Real.exp (-(t ^ 2 / 2) + R * |t|))) := by ext t; ring
    rw [heq]; exact ((i0.const_mul A0).add (i1.const_mul A1)).add (i2.const_mul A2)
  refine (hg.comp_sub_right c0).mono' hf.aestronglyMeasurable (Filter.Eventually.of_forall fun z => ?_)
  rw [Real.norm_eq_abs]; exact hbound z

private lemma den_le_exp_shift {B : BandData} {a : ℝ → ℝ} (hB : B.Has a) (z : ℝ) :
    den a z ≤ phi 0 * Real.exp (-((z - B.c0.toReal) ^ 2 / 2) + ((B.R : ℝ) / S) * |z - B.c0.toReal|) := by
  obtain ⟨la, ra, ha⟩ := hB.1
  unfold den
  rw [← avg_const (phi 0 * Real.exp (-((z - B.c0.toReal) ^ 2 / 2) + ((B.R : ℝ) / S) * |z - B.c0.toReal|))]
  refine integral_mono_ae ((ha.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))).int)
    (small_const _).int ?_
  filter_upwards [uniform_ae] with s hs
  have heq : z - a s = (z - B.c0.toReal) - (a s - B.c0.toReal) := by ring
  rw [heq]; exact phi_sub_le_exp (hB.2.1 s hs) (z - B.c0.toReal)

private lemma linear_mul_bound {x y t A0 A1 B0 B1 : ℝ}
    (ht : 0 ≤ t) (hA0 : 0 ≤ A0) (hA1 : 0 ≤ A1)
    (hx : |x| ≤ A0 + A1 * t) (hy : |y| ≤ B0 + B1 * t) :
    |x * y| ≤ (A0 * B0) + (A0 * B1 + A1 * B0) * t + (A1 * B1) * t ^ 2 := by
  rw [abs_mul]
  calc |x| * |y| ≤ (A0 + A1 * t) * (B0 + B1 * t) :=
        mul_le_mul hx hy (abs_nonneg _) (by positivity)
    _ = A0 * B0 + (A0 * B1 + A1 * B0) * t + (A1 * B1) * t ^ 2 := by ring

private lemma poly_scale_mono {t : ℝ} {a0 a1 a2 : ℕ} {A0 A1 A2 : ℝ}
    (ht : 0 ≤ t) (h0 : A0 ≤ (a0 : ℝ) / S) (h1 : A1 ≤ (a1 : ℝ) / S) (h2 : A2 ≤ (a2 : ℝ) / S) :
    A0 + A1 * t + A2 * t ^ 2 ≤ ((a0 : ℝ) / S) + ((a1 : ℝ) / S) * t + ((a2 : ℝ) / S) * t ^ 2 := by
  nlinarith [sq_nonneg t]

private lemma abs_nd_rew (a b c d : ℝ) (hcd : 0 ≤ c * d) :
    |-2 * a * (c * b * d)| = 2 * |a| * (|b| * (c * d)) := by
  have : -2 * a * (c * b * d) = (-2) * a * b * (c * d) := by ring
  rw [this, abs_mul, abs_mul, abs_mul, abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 2), abs_of_nonneg hcd]; ring

private lemma abs_M_fac_rew (M w f g d : ℝ) (hMwd : 0 ≤ M * w * d) :
    |M * (w * f) * g * d| = (M * w * d) * |f * g| := by
  have : M * (w * f) * g * d = (M * w * d) * (f * g) := by ring
  rw [this, abs_mul, abs_of_nonneg hMwd]

private lemma abs_w_fac_rew (w f g d : ℝ) (hwd : 0 ≤ w * d) :
    |w * f * g * d| = (w * d) * |f * g| := by
  have : w * f * g * d = (w * d) * (f * g) := by ring
  rw [this, abs_mul, abs_of_nonneg hwd]

set_option maxHeartbeats 4000000 in
/-- Soundness of `tailBoundsU`: bounds the sum of left (`z ≤ y_lo`) and right (`z > y_hi`) tail
integrals of all 4 scalar integrands AND the pointwise `dGA`/`dGB` integrands for EVERY `s ∈ (0, 1)`. -/
theorem tailBoundsU_sound {BA BB : BandData} {P : UBinParams} {a b : ℝ → ℝ} {M u : ℝ}
    {yA_lo yA_hi yB_lo yB_hi : SN}
    (hBA : BA.Has a) (hBB : BB.Has b) (hP : UBinHas P M u)
    (hok : (tailBoundsU BA BB P yA_lo yA_hi yB_lo yB_hi).ok = true) :
    let out := tailBoundsU BA BB P yA_lo yA_hi yB_lo yB_hi
    (Integrable (fun z => -2 * hBFn M 0.2 a b u z * (dhBFn M 0.2 a b u z * den b z)) volume ∧
     (∫ z in Iic yB_lo.toReal, |-2 * hBFn M 0.2 a b u z * (dhBFn M 0.2 a b u z * den b z)|) +
     (∫ z in Ioi yB_hi.toReal, |-2 * hBFn M 0.2 a b u z * (dhBFn M 0.2 a b u z * den b z)|) ≤ (out.t_nd : ℝ) / S) ∧
    (Integrable (fun z => 0.5 * (hBFn M 0.2 a b u z ^ 2 * (z - solo b z) -
        2 * hBFn M 0.2 a b u z * (1 - varSolo b z)) * den b z) volume ∧
     (∫ z in Iic yB_lo.toReal, |0.5 * (hBFn M 0.2 a b u z ^ 2 * (z - solo b z) -
        2 * hBFn M 0.2 a b u z * (1 - varSolo b z)) * den b z|) +
     (∫ z in Ioi yB_hi.toReal, |0.5 * (hBFn M 0.2 a b u z ^ 2 * (z - solo b z) -
        2 * hBFn M 0.2 a b u z * (1 - varSolo b z)) * den b z|) ≤ (out.t_GB : ℝ) / S) ∧
    (Integrable (fun z => M * dhAFn M 0.2 a b u z * (hAFn M 0.2 a b u z * (z - solo a z) -
        (1 - varSolo a z)) * den a z) volume ∧
     (∫ z in Iic yA_lo.toReal, |M * dhAFn M 0.2 a b u z * (hAFn M 0.2 a b u z * (z - solo a z) -
        (1 - varSolo a z)) * den a z|) +
     (∫ z in Ioi yA_hi.toReal, |M * dhAFn M 0.2 a b u z * (hAFn M 0.2 a b u z * (z - solo a z) -
        (1 - varSolo a z)) * den a z|) ≤ (out.t_dGA : ℝ) / S) ∧
    (Integrable (fun z => dhBFn M 0.2 a b u z * (hBFn M 0.2 a b u z * (z - solo b z) -
        (1 - varSolo b z)) * den b z) volume ∧
     (∫ z in Iic yB_lo.toReal, |dhBFn M 0.2 a b u z * (hBFn M 0.2 a b u z * (z - solo b z) -
        (1 - varSolo b z)) * den b z|) +
     (∫ z in Ioi yB_hi.toReal, |dhBFn M 0.2 a b u z * (hBFn M 0.2 a b u z * (z - solo b z) -
        (1 - varSolo b z)) * den b z|) ≤ (out.t_dGB : ℝ) / S) ∧
    (∀ s ∈ Ioo (0 : ℝ) 1,
     Integrable (fun z => M * dhAFn M 0.2 a b u z * ((hAFn M 0.2 a b u z + solo a z - a s) * (z - a s) - 1) * phi (z - a s)) volume ∧
     (∫ z in Iic yA_lo.toReal, |M * dhAFn M 0.2 a b u z * ((hAFn M 0.2 a b u z + solo a z - a s) * (z - a s) - 1) * phi (z - a s)|) +
     (∫ z in Ioi yA_hi.toReal, |M * dhAFn M 0.2 a b u z * ((hAFn M 0.2 a b u z + solo a z - a s) * (z - a s) - 1) * phi (z - a s)|) ≤
       (out.t_varA : ℝ) / S) ∧
    (∀ s ∈ Ioo (0 : ℝ) 1,
     Integrable (fun z => dhBFn M 0.2 a b u z * ((hBFn M 0.2 a b u z + solo b z - b s) * (z - b s) - 1) * phi (z - b s)) volume ∧
     (∫ z in Iic yB_lo.toReal, |dhBFn M 0.2 a b u z * ((hBFn M 0.2 a b u z + solo b z - b s) * (z - b s) - 1) * phi (z - b s)|) +
     (∫ z in Ioi yB_hi.toReal, |dhBFn M 0.2 a b u z * ((hBFn M 0.2 a b u z + solo b z - b s) * (z - b s) - 1) * phi (z - b s)|) ≤
       (out.t_varB : ℝ) / S) := by
  obtain ⟨hM, hMpos, hu_iv, _, h1u, h1upos, hinv1u, _, _, _, _, _, _, _⟩ := hP
  obtain ⟨la, ra, ha⟩ := hBA.1
  obtain ⟨lb, rb, hb⟩ := hBB.1
  unfold tailBoundsU at hok ⊢
  dsimp only at hok ⊢
  simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at hok
  obtain ⟨⟨⟨⟨hcAB, ⟨hAR_neg, hAR_pos⟩⟩, ⟨⟨⟨⟨⟨hAL_neg, hAL_pos⟩, hyAlo_lA⟩, hsAL_neg⟩, hsAL_pos⟩, hexpA_pos⟩⟩,
    ⟨hBL_neg, hBL_pos⟩⟩, ⟨⟨⟨⟨⟨hBR_neg, hBR_pos⟩, hrB_yBhi⟩, hsBR_neg⟩, hsBR_pos⟩, hexpB_pos⟩⟩ := hok
  have hcAB_le : BA.c0.toReal ≤ BB.c0.toReal := (SN.leB_iff _ _).mp hcAB
  set u_abs := P.u_iv.maxAbs
  set inv1u_hi := posPartMag P.inv1u.hi
  set one_p_u_hi := posPartMag P.one_p_u.hi
  set M_hi := posPartMag P.M.hi
  set lA := BA.c0.sub (SN.pos BA.R)
  set rA := BA.c0.add (SN.pos BA.R)
  set lB := BB.c0.sub (SN.pos BB.R)
  set rB := BB.c0.add (SN.pos BB.R)
  set wA := 2 * BA.R
  set wB := 2 * BB.R
  set twoC_mag := twoC.hi.mag
  set gap_max := Nat.add (posPartMag (rB.sub lA)) (nmulUp twoC_mag u_abs)
  set varA_max := nmulUp wA wA
  set varB_max := nmulUp wB wB
  set c_2c_u := nmulUp twoC_mag u_abs
  set twoC_uhi := (twoC.mul P.u_iv).hi
  have h2c_uhi : 0.4 * u ≤ twoC_uhi.toReal := (twoC_sound.mul hu_iv).2
  have hlA_eq : lA.toReal = BA.c0.toReal - (BA.R : ℝ) / S := by simp [lA, SN.toReal_sub, SN.toReal_pos]
  have hrA_eq : rA.toReal = BA.c0.toReal + (BA.R : ℝ) / S := by simp [rA, SN.toReal_add, SN.toReal_pos]
  have hlB_eq : lB.toReal = BB.c0.toReal - (BB.R : ℝ) / S := by simp [lB, SN.toReal_sub, SN.toReal_pos]
  have hrB_eq : rB.toReal = BB.c0.toReal + (BB.R : ℝ) / S := by simp [rB, SN.toReal_add, SN.toReal_pos]
  have hM_le : M ≤ (M_hi : ℝ) / S := hM.2.trans (posPartMag_ge _)
  have h1u_le : 1 + u ≤ (one_p_u_hi : ℝ) / S := h1u.2.trans (posPartMag_ge _)
  have hinv1u_le : (1 + u)⁻¹ ≤ (inv1u_hi : ℝ) / S := by
    have := hinv1u.2.trans (posPartMag_ge _); rwa [one_div] at this
  have hu_le : |u| ≤ (u_abs : ℝ) / S := hu_iv.abs_le_maxAbs
  have h2cu_le : 0.4 * |u| ≤ (c_2c_u : ℝ) / S :=
    (mul_le_mul twoC_hi_ge hu_le (abs_nonneg _) (by positivity)).trans (le_nmulUp _ _)
  have hvarA_le : ∀ z, varSolo a z ≤ (varA_max : ℝ) / S := fun z => by
    have h1 := varSolo_le_band hBA z
    have h2 : (2 * (BA.R : ℝ) / S) ^ 2 = ((wA : ℝ) / S) * ((wA : ℝ) / S) := by rw [two_mul_div_S]; ring
    exact h1.trans (h2 ▸ le_nmulUp wA wA)
  have hvarB_le : ∀ z, varSolo b z ≤ (varB_max : ℝ) / S := fun z => by
    have h1 := varSolo_le_band hBB z
    have h2 : (2 * (BB.R : ℝ) / S) ^ 2 = ((wB : ℝ) / S) * ((wB : ℝ) / S) := by rw [two_mul_div_S]; ring
    exact h1.trans (h2 ▸ le_nmulUp wB wB)
  have hvarA_nn : ∀ z, 0 ≤ varSolo a z := fun z => varSolo_nonneg ha z
  have hvarB_nn : ∀ z, 0 ≤ varSolo b z := fun z => varSolo_nonneg hb z
  have h1mvA_le : ∀ z, |1 - varSolo a z| ≤ ((Nat.add S varA_max : ℕ) : ℝ) / S := fun z => by
    rw [nat_cast_add_div_S, S_div_S, abs_le]
    exact ⟨by linarith [hvarA_le z, hvarA_nn z], by linarith [hvarA_le z, hvarA_nn z]⟩
  have h1mvB_le : ∀ z, |1 - varSolo b z| ≤ ((Nat.add S varB_max : ℕ) : ℝ) / S := fun z => by
    rw [nat_cast_add_div_S, S_div_S, abs_le]
    exact ⟨by linarith [hvarB_le z, hvarB_nn z], by linarith [hvarB_le z, hvarB_nn z]⟩
  have hgap_le : ∀ z1 z2, |solo b z2 - 0.4 * u - solo a z1| ≤ (gap_max : ℝ) / S := fun z1 z2 => by
    have h1 := solo_mem_band hBA z1
    have h2 := solo_mem_band hBB z2
    have h3 : |solo b z2 - solo a z1| ≤ rB.toReal - lA.toReal := by
      rw [hrB_eq, hlA_eq, abs_le]; constructor <;> linarith [h1.1, h1.2, h2.1, h2.2, hcAB_le]
    have h4 : rB.toReal - lA.toReal ≤ (posPartMag (rB.sub lA) : ℝ) / S := by
      rw [← SN.toReal_sub]; exact posPartMag_ge _
    calc |solo b z2 - 0.4 * u - solo a z1|
        = |(solo b z2 - solo a z1) - 0.4 * u| := by ring_nf
      _ ≤ |solo b z2 - solo a z1| + |0.4 * u| := abs_sub _ _
      _ = |solo b z2 - solo a z1| + 0.4 * |u| := by rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 0.4)]
      _ ≤ (posPartMag (rB.sub lA) : ℝ) / S + (c_2c_u : ℝ) / S := add_le_add (h3.trans h4) h2cu_le
      _ = (gap_max : ℝ) / S := (nat_cast_add_div_S _ _).symm
  have hhA_le : ∀ z, |hAFn M 0.2 a b u z| ≤ (gap_max : ℝ) / S := fun z => by
    unfold hAFn; rw [abs_mul]
    have hw := wBA_mem_Icc ha hb hMpos h1upos z
    rw [abs_of_nonneg hw.1]
    have hg : |solo b (z + 2 * 0.2 * u) - 2 * 0.2 * u - solo a z| ≤ (gap_max : ℝ) / S := by
      have : z + 2 * 0.2 * u = z + 0.4 * u := by ring
      have h2 : solo b (z + 2 * 0.2 * u) - 2 * 0.2 * u - solo a z = solo b (z + 0.4 * u) - 0.4 * u - solo a z := by
        rw [this]; ring
      rw [h2]; exact hgap_le z (z + 0.4 * u)
    exact (mul_le_mul_of_nonneg_right hw.2 (abs_nonneg _)).trans (by linarith)
  have hhB_le : ∀ z, |hBFn M 0.2 a b u z| ≤ (gap_max : ℝ) / S := fun z => by
    unfold hBFn; rw [abs_mul, abs_neg]
    have hw := wAB_mem_Icc ha hb hMpos h1upos z
    rw [abs_of_nonneg hw.1]
    have hg : |solo b z - (solo a (z - 2 * 0.2 * u) + 2 * 0.2 * u)| ≤ (gap_max : ℝ) / S := by
      have : z - 2 * 0.2 * u = z - 0.4 * u := by ring
      have h2 : solo b z - (solo a (z - 2 * 0.2 * u) + 2 * 0.2 * u) = solo b z - 0.4 * u - solo a (z - 0.4 * u) := by
        rw [this]; ring
      rw [h2]; exact hgap_le (z - 0.4 * u) z
    exact (mul_le_mul_of_nonneg_right hw.2 (abs_nonneg _)).trans (by linarith only [hg])
  -- Factorizations of `dhAFn` and `dhBFn`:
  have hdhA_eq : ∀ z, dhAFn M 0.2 a b u z = wBA M 0.2 a b u z *
      (-0.4 * (1 - varSolo b (z + 0.4 * u)) +
        wAA M 0.2 a b u z * (solo b (z + 0.4 * u) - 0.4 * u - solo a z) *
          ((1 + u)⁻¹ - 0.4 * (z + 0.4 * u - solo b (z + 0.4 * u)))) := fun z => by
    unfold dhAFn; ring_nf
  have hdhB_eq : ∀ z, dhBFn M 0.2 a b u z = wAB M 0.2 a b u z *
      (0.4 * (1 - varSolo a (z - 0.4 * u)) +
        wBB M 0.2 a b u z * (solo b z - 0.4 * u - solo a (z - 0.4 * u)) *
          ((1 + u)⁻¹ - 0.4 * (z - 0.4 * u - solo a (z - 0.4 * u)))) := fun z => by
    unfold dhBFn; ring_nf
  -- Continuity of components for integrability:
  have hc_denA : Continuous (den a) := den_cont ha
  have hc_denB : Continuous (den b) := den_cont hb
  have hc_solA : Continuous (solo a) := solo_cont ha
  have hc_solB : Continuous (solo b) := solo_cont hb
  have hc_varA : Continuous (varSolo a) := varSolo_cont ha
  have hc_varB : Continuous (varSolo b) := varSolo_cont hb
  have hc_wBA : Continuous (wBA M 0.2 a b u) := by
    unfold wBA
    refine Continuous.div (continuous_const.mul (hc_denB.comp (continuous_id.add continuous_const)))
      ((continuous_const.mul hc_denA).add (continuous_const.mul (hc_denB.comp (continuous_id.add continuous_const))))
      fun z => (add_pos (mul_pos hMpos (den_pos ha z)) (mul_pos h1upos (den_pos hb _))).ne'
  have hc_wAA : Continuous (wAA M 0.2 a b u) := by
    unfold wAA
    refine Continuous.div (continuous_const.mul hc_denA)
      ((continuous_const.mul hc_denA).add (continuous_const.mul (hc_denB.comp (continuous_id.add continuous_const))))
      fun z => (add_pos (mul_pos hMpos (den_pos ha z)) (mul_pos h1upos (den_pos hb _))).ne'
  have hc_wAB : Continuous (wAB M 0.2 a b u) := by
    have : wAB M 0.2 a b u = fun z => wAA M 0.2 a b u (z - 0.4 * u) := funext fun z => by unfold wAB wAA; ring_nf
    rw [this]; exact hc_wAA.comp (continuous_id.sub continuous_const)
  have hc_wBB : Continuous (wBB M 0.2 a b u) := by
    have : wBB M 0.2 a b u = fun z => wBA M 0.2 a b u (z - 0.4 * u) := funext fun z => by unfold wBB wBA; ring_nf
    rw [this]; exact hc_wBA.comp (continuous_id.sub continuous_const)
  have hc_hA : Continuous (hAFn M 0.2 a b u) := by unfold hAFn; fun_prop
  have hc_hB : Continuous (hBFn M 0.2 a b u) := by unfold hBFn; fun_prop
  have hc_dhA : Continuous (dhAFn M 0.2 a b u) := by unfold dhAFn; fun_prop
  have hc_dhB : Continuous (dhBFn M 0.2 a b u) := by unfold dhBFn; fun_prop
  -- Linear global bounds on `|dhAFn|` and `|dhBFn|` for integrability:
  have hdhA_glob : ∃ K0 K1 : ℝ, 0 ≤ K0 ∧ 0 ≤ K1 ∧ ∀ z, |dhAFn M 0.2 a b u z| ≤ K0 + K1 * |z - BA.c0.toReal| := by
    let B0 := |la| + |ra| + |lb| + |rb| + 2 * |(0.2 : ℝ)| * |u|
    let K0 := 2 * |(0.2 : ℝ)| * (1 + (rb - lb) ^ 2) + B0 * ((1 + u)⁻¹ + 2 * |(0.2 : ℝ)| * (|BA.c0.toReal| + 2 * |(0.2 : ℝ)| * |u| + |lb| + |rb|))
    let K1 := B0 * (2 * |(0.2 : ℝ)|)
    refine ⟨K0, K1, by positivity, by positivity, fun z => ?_⟩
    have h1 := abs_dhAFn_le (c := 0.2) ha hb hMpos h1upos z
    have h2 : |z| ≤ |z - BA.c0.toReal| + |BA.c0.toReal| := by
      calc |z| = |(z - BA.c0.toReal) + BA.c0.toReal| := by ring_nf
        _ ≤ |z - BA.c0.toReal| + |BA.c0.toReal| := abs_add_le _ _
    have hB0_nn : 0 ≤ B0 := by positivity
    have h2c_nn : 0 ≤ 2 * |(0.2 : ℝ)| := by positivity
    have hmul := mul_le_mul_of_nonneg_left h2 (mul_nonneg hB0_nn h2c_nn)
    dsimp only [K0, K1, B0] at hmul ⊢; linarith only [h1, hmul]
  have hdhB_glob : ∃ K0 K1 : ℝ, 0 ≤ K0 ∧ 0 ≤ K1 ∧ ∀ z, |dhBFn M 0.2 a b u z| ≤ K0 + K1 * |z - BB.c0.toReal| := by
    let B0 := |la| + |ra| + |lb| + |rb| + 2 * |(0.2 : ℝ)| * |u|
    let K0 := 2 * |(0.2 : ℝ)| * (1 + (ra - la) ^ 2) + B0 * ((1 + u)⁻¹ + 2 * |(0.2 : ℝ)| * (|BB.c0.toReal| + 2 * |(0.2 : ℝ)| * |u| + |la| + |ra|))
    let K1 := B0 * (2 * |(0.2 : ℝ)|)
    refine ⟨K0, K1, by positivity, by positivity, fun z => ?_⟩
    have h1 := abs_dhBFn_le (c := 0.2) ha hb hMpos h1upos z
    have h2 : |z| ≤ |z - BB.c0.toReal| + |BB.c0.toReal| := by
      calc |z| = |(z - BB.c0.toReal) + BB.c0.toReal| := by ring_nf
        _ ≤ |z - BB.c0.toReal| + |BB.c0.toReal| := abs_add_le _ _
    have hB0_nn : 0 ≤ B0 := by positivity
    have h2c_nn : 0 ≤ 2 * |(0.2 : ℝ)| := by positivity
    have hmul := mul_le_mul_of_nonneg_left h2 (mul_nonneg hB0_nn h2c_nn)
    dsimp only [K0, K1, B0] at hmul ⊢; linarith only [h1, hmul]
  obtain ⟨KA0, KA1, hKA0, hKA1, hdhA_g⟩ := hdhA_glob
  obtain ⟨KB0, KB1, hKB0, hKB1, hdhB_g⟩ := hdhB_glob
  -- Integrability of all 4 scalar integrands:
  have hint_nd : Integrable (fun z => -2 * hBFn M 0.2 a b u z * (dhBFn M 0.2 a b u z * den b z)) volume := by
    refine integrable_of_poly_exp_shift (c0 := BB.c0.toReal) (R := (BB.R : ℝ) / S)
      (A0 := 2 * ((gap_max : ℝ) / S) * KB0) (A1 := 2 * ((gap_max : ℝ) / S) * KB1) (A2 := 0) (by fun_prop) fun z => ?_
    simp only [abs_mul, abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 2), abs_of_pos (den_pos hb z), zero_mul, add_zero]
    have h1 : 2 * |hBFn M 0.2 a b u z| * |dhBFn M 0.2 a b u z| ≤
        2 * ((gap_max : ℝ) / S) * (KB0 + KB1 * |z - BB.c0.toReal|) := by
      have h2 := mul_le_mul (hhB_le z) (hdhB_g z) (abs_nonneg _) (by positivity)
      nlinarith
    have h3 := mul_le_mul h1 (den_le_exp_shift hBB z) (den_pos hb z).le (by positivity)
    linarith [show 2 * ((gap_max : ℝ) / S) * (KB0 + KB1 * |z - BB.c0.toReal|) =
      2 * ((gap_max : ℝ) / S) * KB0 + 2 * ((gap_max : ℝ) / S) * KB1 * |z - BB.c0.toReal| by ring]
  have hint_GB : Integrable (fun z => 0.5 * (hBFn M 0.2 a b u z ^ 2 * (z - solo b z) -
      2 * hBFn M 0.2 a b u z * (1 - varSolo b z)) * den b z) volume := by
    let G0 := 0.5 * (((gap_max : ℝ) / S) ^ 2 * ((BB.R : ℝ) / S) + 2 * ((gap_max : ℝ) / S) * (((Nat.add S varB_max : ℕ) : ℝ) / S))
    let G1 := 0.5 * ((gap_max : ℝ) / S) ^ 2
    refine integrable_of_poly_exp_shift (c0 := BB.c0.toReal) (R := (BB.R : ℝ) / S)
      (A0 := G0) (A1 := G1) (A2 := 0) (by fun_prop) fun z => ?_
    simp only [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 0.5), abs_of_pos (den_pos hb z), zero_mul, add_zero]
    have hzB : |z - solo b z| ≤ |z - BB.c0.toReal| + (BB.R : ℝ) / S := by
      have hs := solo_mem_band hBB z
      have hsc : |solo b z - BB.c0.toReal| ≤ (BB.R : ℝ) / S := abs_le.mpr ⟨by linarith [hs.1], by linarith [hs.2]⟩
      calc |z - solo b z| = |(z - BB.c0.toReal) - (solo b z - BB.c0.toReal)| := by ring_nf
        _ ≤ |z - BB.c0.toReal| + |solo b z - BB.c0.toReal| := abs_sub _ _
        _ ≤ |z - BB.c0.toReal| + (BB.R : ℝ) / S := add_le_add_left hsc _
    have hsq : |hBFn M 0.2 a b u z ^ 2| ≤ ((gap_max : ℝ) / S) ^ 2 := by
      rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) (hhB_le z) 2
    have hbr : |hBFn M 0.2 a b u z ^ 2 * (z - solo b z) - 2 * hBFn M 0.2 a b u z * (1 - varSolo b z)| ≤
        ((gap_max : ℝ) / S) ^ 2 * (|z - BB.c0.toReal| + (BB.R : ℝ) / S) +
          2 * ((gap_max : ℝ) / S) * (((Nat.add S varB_max : ℕ) : ℝ) / S) := by
      refine (abs_sub _ _).trans (add_le_add ?_ ?_)
      · rw [abs_mul]; exact mul_le_mul hsq hzB (abs_nonneg _) (by positivity)
      · rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
        have h2 := mul_le_mul (hhB_le z) (h1mvB_le z) (abs_nonneg _) (by positivity)
        nlinarith
    have h1 : 0.5 * |hBFn M 0.2 a b u z ^ 2 * (z - solo b z) - 2 * hBFn M 0.2 a b u z * (1 - varSolo b z)| ≤
        G0 + G1 * |z - BB.c0.toReal| := by dsimp only [G0, G1]; linarith
    exact mul_le_mul h1 (den_le_exp_shift hBB z) (den_pos hb z).le (by positivity)
  have hint_dGA : Integrable (fun z => M * dhAFn M 0.2 a b u z * (hAFn M 0.2 a b u z * (z - solo a z) -
      (1 - varSolo a z)) * den a z) volume := by
    let E0 := ((gap_max : ℝ) / S) * ((BA.R : ℝ) / S) + ((Nat.add S varA_max : ℕ) : ℝ) / S
    let E1 := (gap_max : ℝ) / S
    refine integrable_of_poly_exp_shift (c0 := BA.c0.toReal) (R := (BA.R : ℝ) / S)
      (A0 := M * KA0 * E0) (A1 := M * (KA0 * E1 + KA1 * E0)) (A2 := M * KA1 * E1) (by fun_prop) fun z => ?_
    simp only [abs_mul, abs_of_pos hMpos, abs_of_pos (den_pos ha z)]
    have hzA : |z - solo a z| ≤ |z - BA.c0.toReal| + (BA.R : ℝ) / S := by
      have hs := solo_mem_band hBA z
      have hsc : |solo a z - BA.c0.toReal| ≤ (BA.R : ℝ) / S := abs_le.mpr ⟨by linarith [hs.1], by linarith [hs.2]⟩
      calc |z - solo a z| = |(z - BA.c0.toReal) - (solo a z - BA.c0.toReal)| := by ring_nf
        _ ≤ |z - BA.c0.toReal| + |solo a z - BA.c0.toReal| := abs_sub _ _
        _ ≤ |z - BA.c0.toReal| + (BA.R : ℝ) / S := add_le_add_left hsc _
    have hbr : |hAFn M 0.2 a b u z * (z - solo a z) - (1 - varSolo a z)| ≤ E0 + E1 * |z - BA.c0.toReal| := by
      have hm := mul_le_mul (hhA_le z) hzA (abs_nonneg _) (by positivity)
      have h1 : |hAFn M 0.2 a b u z * (z - solo a z) - (1 - varSolo a z)| ≤
          ((gap_max : ℝ) / S) * (|z - BA.c0.toReal| + (BA.R : ℝ) / S) + ((Nat.add S varA_max : ℕ) : ℝ) / S :=
        (abs_sub _ _).trans (add_le_add (by rw [abs_mul]; exact hm) (h1mvA_le z))
      dsimp only [E0, E1]; linarith only [h1]
    have hprod := linear_mul_bound (abs_nonneg (z - BA.c0.toReal)) hKA0 hKA1 (hdhA_g z) hbr
    rw [abs_mul] at hprod
    have hMprod : M * |dhAFn M 0.2 a b u z| * |hAFn M 0.2 a b u z * (z - solo a z) - (1 - varSolo a z)| ≤
        M * KA0 * E0 + M * (KA0 * E1 + KA1 * E0) * |z - BA.c0.toReal| + M * KA1 * E1 * |z - BA.c0.toReal| ^ 2 := by
      have h1 := mul_le_mul_of_nonneg_left hprod hMpos.le; linarith
    exact mul_le_mul hMprod (den_le_exp_shift hBA z) (den_pos ha z).le (by positivity)
  have hint_dGB : Integrable (fun z => dhBFn M 0.2 a b u z * (hBFn M 0.2 a b u z * (z - solo b z) -
      (1 - varSolo b z)) * den b z) volume := by
    let E0 := ((gap_max : ℝ) / S) * ((BB.R : ℝ) / S) + ((Nat.add S varB_max : ℕ) : ℝ) / S
    let E1 := (gap_max : ℝ) / S
    refine integrable_of_poly_exp_shift (c0 := BB.c0.toReal) (R := (BB.R : ℝ) / S)
      (A0 := KB0 * E0) (A1 := KB0 * E1 + KB1 * E0) (A2 := KB1 * E1) (by fun_prop) fun z => ?_
    simp only [abs_mul, abs_of_pos (den_pos hb z)]
    have hzB : |z - solo b z| ≤ |z - BB.c0.toReal| + (BB.R : ℝ) / S := by
      have hs := solo_mem_band hBB z
      have hsc : |solo b z - BB.c0.toReal| ≤ (BB.R : ℝ) / S := abs_le.mpr ⟨by linarith [hs.1], by linarith [hs.2]⟩
      calc |z - solo b z| = |(z - BB.c0.toReal) - (solo b z - BB.c0.toReal)| := by ring_nf
        _ ≤ |z - BB.c0.toReal| + |solo b z - BB.c0.toReal| := abs_sub _ _
        _ ≤ |z - BB.c0.toReal| + (BB.R : ℝ) / S := add_le_add_left hsc _
    have hbr : |hBFn M 0.2 a b u z * (z - solo b z) - (1 - varSolo b z)| ≤ E0 + E1 * |z - BB.c0.toReal| := by
      have hm := mul_le_mul (hhB_le z) hzB (abs_nonneg _) (by positivity)
      have h1 : |hBFn M 0.2 a b u z * (z - solo b z) - (1 - varSolo b z)| ≤
          ((gap_max : ℝ) / S) * (|z - BB.c0.toReal| + (BB.R : ℝ) / S) + ((Nat.add S varB_max : ℕ) : ℝ) / S :=
        (abs_sub _ _).trans (add_le_add (by rw [abs_mul]; exact hm) (h1mvB_le z))
      dsimp only [E0, E1]; linarith only [h1]
    have hprod := linear_mul_bound (abs_nonneg (z - BB.c0.toReal)) hKB0 hKB1 (hdhB_g z) hbr
    rw [abs_mul] at hprod
    exact mul_le_mul hprod (den_le_exp_shift hBB z) (den_pos hb z).le (by positivity)
  -- Helper bound for `|dhA_fac|` and `|dhB_fac|` given `|z + 0.4u - soloB| ≤ t + D` (or `|z - 0.4u - soloA| ≤ t + D`):
  have hdhA_fac_le : ∀ z (t : ℝ) (D : ℕ), 0 ≤ t →
      |z + 0.4 * u - solo b (z + 0.4 * u)| ≤ t + (D : ℝ) / S →
      |-0.4 * (1 - varSolo b (z + 0.4 * u)) +
        wAA M 0.2 a b u z * (solo b (z + 0.4 * u) - 0.4 * u - solo a z) *
          ((1 + u)⁻¹ - 0.4 * (z + 0.4 * u - solo b (z + 0.4 * u)))| ≤
        ((Nat.add (nmulUp twoC_mag (Nat.add S varB_max))
          (nmulUp gap_max (Nat.add inv1u_hi (nmulUp twoC_mag D))) : ℕ) : ℝ) / S +
        ((nmulUp gap_max twoC_mag : ℕ) : ℝ) / S * t := fun z t D ht hdist => by
    have ht1 : |-0.4 * (1 - varSolo b (z + 0.4 * u))| ≤ (nmulUp twoC_mag (Nat.add S varB_max) : ℝ) / S := by
      rw [abs_mul, abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 0.4)]
      exact (mul_le_mul twoC_hi_ge (h1mvB_le _) (abs_nonneg _) (by positivity)).trans (le_nmulUp _ _)
    have hwA := wAA_mem_Icc ha hb hMpos h1upos z
    have ht2a : |wAA M 0.2 a b u z * (solo b (z + 0.4 * u) - 0.4 * u - solo a z)| ≤ (gap_max : ℝ) / S := by
      rw [abs_mul, abs_of_nonneg hwA.1]
      exact (mul_le_mul_of_nonneg_right hwA.2 (abs_nonneg _)).trans (by linarith [hgap_le z (z + 0.4 * u)])
    have ht2b : |(1 + u)⁻¹ - 0.4 * (z + 0.4 * u - solo b (z + 0.4 * u))| ≤
        ((Nat.add inv1u_hi (nmulUp twoC_mag D) : ℕ) : ℝ) / S + ((twoC_mag : ℝ) / S) * t := by
      have h1 : |0.4 * (z + 0.4 * u - solo b (z + 0.4 * u))| ≤ ((twoC_mag : ℝ) / S) * t + (nmulUp twoC_mag D : ℝ) / S := by
        rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 0.4)]
        have hm := mul_le_mul twoC_hi_ge hdist (abs_nonneg _) (by positivity)
        have hD := le_nmulUp twoC_mag D
        linarith
      calc |(1 + u)⁻¹ - 0.4 * (z + 0.4 * u - solo b (z + 0.4 * u))|
          ≤ |(1 + u)⁻¹| + |0.4 * (z + 0.4 * u - solo b (z + 0.4 * u))| := abs_sub _ _
        _ = (1 + u)⁻¹ + |0.4 * (z + 0.4 * u - solo b (z + 0.4 * u))| := by rw [abs_of_pos (inv_pos.mpr h1upos)]
        _ ≤ (inv1u_hi : ℝ) / S + (((twoC_mag : ℝ) / S) * t + (nmulUp twoC_mag D : ℝ) / S) := add_le_add hinv1u_le h1
        _ = ((Nat.add inv1u_hi (nmulUp twoC_mag D) : ℕ) : ℝ) / S + ((twoC_mag : ℝ) / S) * t := by
            rw [nat_cast_add_div_S]; ring
    have ht2 : |wAA M 0.2 a b u z * (solo b (z + 0.4 * u) - 0.4 * u - solo a z) *
        ((1 + u)⁻¹ - 0.4 * (z + 0.4 * u - solo b (z + 0.4 * u)))| ≤
        (nmulUp gap_max (Nat.add inv1u_hi (nmulUp twoC_mag D)) : ℝ) / S + ((nmulUp gap_max twoC_mag : ℕ) : ℝ) / S * t := by
      rw [abs_mul]
      have hmul := mul_le_mul ht2a ht2b (abs_nonneg _) (by positivity)
      have hm1 := le_nmulUp gap_max (Nat.add inv1u_hi (nmulUp twoC_mag D))
      have hm2 := le_nmulUp gap_max twoC_mag
      nlinarith
    calc _ ≤ |-0.4 * (1 - varSolo b (z + 0.4 * u))| +
            |wAA M 0.2 a b u z * (solo b (z + 0.4 * u) - 0.4 * u - solo a z) *
              ((1 + u)⁻¹ - 0.4 * (z + 0.4 * u - solo b (z + 0.4 * u)))| := abs_add_le _ _
      _ ≤ _ := by rw [nat_cast_add_div_S]; linarith
  have hdhB_fac_le : ∀ z (t : ℝ) (D : ℕ), 0 ≤ t →
      |z - 0.4 * u - solo a (z - 0.4 * u)| ≤ t + (D : ℝ) / S →
      |0.4 * (1 - varSolo a (z - 0.4 * u)) +
        wBB M 0.2 a b u z * (solo b z - 0.4 * u - solo a (z - 0.4 * u)) *
          ((1 + u)⁻¹ - 0.4 * (z - 0.4 * u - solo a (z - 0.4 * u)))| ≤
        ((Nat.add (nmulUp twoC_mag (Nat.add S varA_max))
          (nmulUp gap_max (Nat.add inv1u_hi (nmulUp twoC_mag D))) : ℕ) : ℝ) / S +
        ((nmulUp gap_max twoC_mag : ℕ) : ℝ) / S * t := fun z t D ht hdist => by
    have ht1 : |0.4 * (1 - varSolo a (z - 0.4 * u))| ≤ (nmulUp twoC_mag (Nat.add S varA_max) : ℝ) / S := by
      rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 0.4)]
      exact (mul_le_mul twoC_hi_ge (h1mvA_le _) (abs_nonneg _) (by positivity)).trans (le_nmulUp _ _)
    have hwB := wBB_mem_Icc ha hb hMpos h1upos z
    have ht2a : |wBB M 0.2 a b u z * (solo b z - 0.4 * u - solo a (z - 0.4 * u))| ≤ (gap_max : ℝ) / S := by
      rw [abs_mul, abs_of_nonneg hwB.1]
      exact (mul_le_mul_of_nonneg_right hwB.2 (abs_nonneg _)).trans (by linarith [hgap_le (z - 0.4 * u) z])
    have ht2b : |(1 + u)⁻¹ - 0.4 * (z - 0.4 * u - solo a (z - 0.4 * u))| ≤
        ((Nat.add inv1u_hi (nmulUp twoC_mag D) : ℕ) : ℝ) / S + ((twoC_mag : ℝ) / S) * t := by
      have h1 : |0.4 * (z - 0.4 * u - solo a (z - 0.4 * u))| ≤ ((twoC_mag : ℝ) / S) * t + (nmulUp twoC_mag D : ℝ) / S := by
        rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 0.4)]
        have hm := mul_le_mul twoC_hi_ge hdist (abs_nonneg _) (by positivity)
        have hD := le_nmulUp twoC_mag D
        linarith
      calc |(1 + u)⁻¹ - 0.4 * (z - 0.4 * u - solo a (z - 0.4 * u))|
          ≤ |(1 + u)⁻¹| + |0.4 * (z - 0.4 * u - solo a (z - 0.4 * u))| := abs_sub _ _
        _ = (1 + u)⁻¹ + |0.4 * (z - 0.4 * u - solo a (z - 0.4 * u))| := by rw [abs_of_pos (inv_pos.mpr h1upos)]
        _ ≤ (inv1u_hi : ℝ) / S + (((twoC_mag : ℝ) / S) * t + (nmulUp twoC_mag D : ℝ) / S) := add_le_add hinv1u_le h1
        _ = ((Nat.add inv1u_hi (nmulUp twoC_mag D) : ℕ) : ℝ) / S + ((twoC_mag : ℝ) / S) * t := by
            rw [nat_cast_add_div_S]; ring
    have ht2 : |wBB M 0.2 a b u z * (solo b z - 0.4 * u - solo a (z - 0.4 * u)) *
        ((1 + u)⁻¹ - 0.4 * (z - 0.4 * u - solo a (z - 0.4 * u)))| ≤
        (nmulUp gap_max (Nat.add inv1u_hi (nmulUp twoC_mag D)) : ℝ) / S + ((nmulUp gap_max twoC_mag : ℕ) : ℝ) / S * t := by
      rw [abs_mul]
      have hmul := mul_le_mul ht2a ht2b (abs_nonneg _) (by positivity)
      have hm1 := le_nmulUp gap_max (Nat.add inv1u_hi (nmulUp twoC_mag D))
      have hm2 := le_nmulUp gap_max twoC_mag
      nlinarith
    calc _ ≤ |0.4 * (1 - varSolo a (z - 0.4 * u))| +
            |wBB M 0.2 a b u z * (solo b z - 0.4 * u - solo a (z - 0.4 * u)) *
              ((1 + u)⁻¹ - 0.4 * (z - 0.4 * u - solo a (z - 0.4 * u)))| := abs_add_le _ _
      _ ≤ _ := by rw [nat_cast_add_div_S]; linarith
  -- Quadratic factor product helper in `S`-scaled `Nat`:
  have hquad_prod : ∀ {x y t : ℝ} {c0 c1 e0 e1 : ℕ}, 0 ≤ t →
      |x| ≤ (c0 : ℝ) / S + ((c1 : ℝ) / S) * t →
      |y| ≤ (e0 : ℝ) / S + ((e1 : ℝ) / S) * t →
      |x * y| ≤ ((nmulUp c0 e0 : ℕ) : ℝ) / S +
        ((Nat.add (nmulUp c0 e1) (nmulUp c1 e0) : ℕ) : ℝ) / S * t +
        ((nmulUp c1 e1 : ℕ) : ℝ) / S * t ^ 2 := fun {x y t c0 c1 e0 e1} ht hx hy => by
    have h1 := linear_mul_bound ht (by positivity) (by positivity) hx hy
    refine h1.trans (poly_scale_mono ht (le_nmulUp c0 e0) ?_ (le_nmulUp c1 e1))
    rw [nat_cast_add_div_S]; linarith [le_nmulUp c0 e1, le_nmulUp c1 e0]
  -- Cross-identities: `M * wBA * denA = (1 + u) * wAA * denB(z + 0.4u)` and `wAB * denB = (M/(1+u)) * wBB * denA(z - 0.4u)`:
  have hMwBA_eq : ∀ z, M * wBA M 0.2 a b u z * den a z =
      (1 + u) * wAA M 0.2 a b u z * den b (z + 0.4 * u) := fun z => by
    unfold wBA wAA; ring_nf
  have hwAB_eq : ∀ z, wAB M 0.2 a b u z * den b z =
      (M * (1 + u)⁻¹) * wBB M 0.2 a b u z * den a (z - 0.4 * u) := fun z => by
    unfold wAB wBB
    have h1 : z - 2 * 0.2 * u = z - 0.4 * u := by ring
    rw [h1]; field_simp [h1upos.ne']
  -- Now prove the 4 scalar tail bounds + 2 pointwise variance tail bounds!
  -- 1. A-frame RIGHT (`z ∈ Ioi yA_hi`):
  set L_AR := (yA_hi.sub rA).mag
  have hL_AR_eq : (L_AR : ℝ) / S = yA_hi.toReal - rA.toReal := by
    rw [← sn_nonneg_toReal hAR_neg, SN.toReal_sub]
  -- 2. A-frame LEFT (`z ∈ Iic yA_lo`):
  set L_AL := (lB.sub (yA_lo.add twoC_uhi)).mag
  have hL_AL_le : (L_AL : ℝ) / S ≤ (lB.toReal - 0.4 * u) - yA_lo.toReal := by
    rw [← sn_nonneg_toReal hAL_neg, SN.toReal_sub, SN.toReal_add]; linarith only [h2c_uhi]
  set s_AL := ((lB.sub (yA_lo.add twoC_uhi)).sub (SN.pos wA)).mag
  have hs_AL_le : (s_AL : ℝ) / S ≤ (lB.toReal - 0.4 * u - (wA : ℝ) / S) - yA_lo.toReal := by
    rw [← sn_nonneg_toReal hsAL_neg, SN.toReal_sub, SN.toReal_sub, SN.toReal_add, SN.toReal_pos]
    linarith only [h2c_uhi]
  -- 3. B-frame LEFT (`z ∈ Iic yB_lo`):
  set L_BL := (lB.sub yB_lo).mag
  have hL_BL_eq : (L_BL : ℝ) / S = lB.toReal - yB_lo.toReal := by
    rw [← sn_nonneg_toReal hBL_neg, SN.toReal_sub]
  -- 4. B-frame RIGHT (`z ∈ Ioi yB_hi`):
  set L_BR := ((yB_hi.sub twoC_uhi).sub rA).mag
  have hL_BR_le : (L_BR : ℝ) / S ≤ yB_hi.toReal - (rA.toReal + 0.4 * u) := by
    rw [← sn_nonneg_toReal hBR_neg, SN.toReal_sub, SN.toReal_sub]; linarith only [h2c_uhi]
  set s_BR := (((yB_hi.sub twoC_uhi).sub rA).sub (SN.pos wB)).mag
  have hs_BR_le : (s_BR : ℝ) / S ≤ yB_hi.toReal - (rA.toReal + 0.4 * u + (wB : ℝ) / S) := by
    rw [← sn_nonneg_toReal hsBR_neg, SN.toReal_sub, SN.toReal_sub, SN.toReal_sub, SN.toReal_pos]
    linarith only [h2c_uhi]
  -- Shared distance bounds on each of the 4 regions:
  have hAR_dist : ∀ z ∈ Ioi yA_hi.toReal,
      0 ≤ z - rA.toReal ∧
      |z - solo a z| ≤ (z - rA.toReal) + (wA : ℝ) / S ∧
      |z + 0.4 * u - solo b (z + 0.4 * u)| ≤ (z - rA.toReal) + ((Nat.add (rA.sub lB).mag (Nat.add c_2c_u wB) : ℕ) : ℝ) / S := by
    intro z hz
    have hL_nn : (0 : ℝ) ≤ (L_AR : ℝ) / S := by positivity
    have ht : 0 ≤ z - rA.toReal := by linarith only [hz.out, hL_AR_eq, hL_nn]
    have hsA := solo_mem_band hBA z
    have hsB := solo_mem_band hBB (z + 0.4 * u)
    have hwA_eq : (wA : ℝ) / S = 2 * ((BA.R : ℝ) / S) := two_mul_div_S BA.R
    have hwB_eq : (wB : ℝ) / S = 2 * ((BB.R : ℝ) / S) := two_mul_div_S BB.R
    refine ⟨ht, ?_, ?_⟩
    · rw [abs_le]; constructor <;> linarith only [hsA.1, hsA.2, hrA_eq, hwA_eq, ht]
    · have h1 : |z + 0.4 * u - solo b (z + 0.4 * u)| ≤ |z - rA.toReal| + |rA.toReal - lB.toReal| + |0.4 * u| + |lB.toReal - solo b (z + 0.4 * u)| := by
        have : z + 0.4 * u - solo b (z + 0.4 * u) = (z - rA.toReal) + (rA.toReal - lB.toReal) + 0.4 * u + (lB.toReal - solo b (z + 0.4 * u)) := by ring
        rw [this]
        have a1 := abs_add_le ((z - rA.toReal) + (rA.toReal - lB.toReal) + 0.4 * u) (lB.toReal - solo b (z + 0.4 * u))
        have a2 := abs_add_le ((z - rA.toReal) + (rA.toReal - lB.toReal)) (0.4 * u)
        have a3 := abs_add_le (z - rA.toReal) (rA.toReal - lB.toReal)
        linarith only [a1, a2, a3]
      have h2 : |lB.toReal - solo b (z + 0.4 * u)| ≤ (wB : ℝ) / S := by
        rw [abs_le]; constructor <;> linarith only [hsB.1, hsB.2, hlB_eq, hwB_eq]
      rw [abs_of_nonneg ht, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 0.4)] at h1
      rw [nat_cast_add_div_S, nat_cast_add_div_S]
      linarith only [h1, h2, abs_sub_le_mag (x := rA) (y := lB), h2cu_le]
  have hAL_dist : ∀ z ∈ Iic yA_lo.toReal,
      0 ≤ (lB.toReal - 0.4 * u) - z ∧
      |z + 0.4 * u - solo b (z + 0.4 * u)| ≤ ((lB.toReal - 0.4 * u) - z) + (wB : ℝ) / S ∧
      |z - solo a z| ≤ ((lB.toReal - 0.4 * u) - z) + ((Nat.add (lB.sub rA).mag (Nat.add c_2c_u wA) : ℕ) : ℝ) / S := by
    intro z hz
    have hL_nn : (0 : ℝ) ≤ (L_AL : ℝ) / S := by positivity
    have ht : 0 ≤ (lB.toReal - 0.4 * u) - z := by linarith only [hz.out, hL_AL_le, hL_nn]
    have hsA := solo_mem_band hBA z
    have hsB := solo_mem_band hBB (z + 0.4 * u)
    have hwA_eq : (wA : ℝ) / S = 2 * ((BA.R : ℝ) / S) := two_mul_div_S BA.R
    have hwB_eq : (wB : ℝ) / S = 2 * ((BB.R : ℝ) / S) := two_mul_div_S BB.R
    refine ⟨ht, ?_, ?_⟩
    · rw [abs_le]; constructor <;> linarith only [hsB.1, hsB.2, hlB_eq, hwB_eq, ht]
    · have h1 : |z - solo a z| ≤ |(lB.toReal - 0.4 * u) - z| + |lB.toReal - rA.toReal| + |0.4 * u| + |rA.toReal - solo a z| := by
        have : z - solo a z = -((lB.toReal - 0.4 * u) - z) + (lB.toReal - rA.toReal) - 0.4 * u + (rA.toReal - solo a z) := by ring
        rw [this]
        have a1 := abs_add_le (-((lB.toReal - 0.4 * u) - z) + (lB.toReal - rA.toReal) - 0.4 * u) (rA.toReal - solo a z)
        have a2 := abs_sub (-((lB.toReal - 0.4 * u) - z) + (lB.toReal - rA.toReal)) (0.4 * u)
        have a3 := abs_add_le (-((lB.toReal - 0.4 * u) - z)) (lB.toReal - rA.toReal)
        rw [abs_neg] at a3; linarith only [a1, a2, a3]
      have h2 : |rA.toReal - solo a z| ≤ (wA : ℝ) / S := by
        rw [abs_le]; constructor <;> linarith only [hsA.1, hsA.2, hrA_eq, hwA_eq]
      rw [abs_of_nonneg ht, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 0.4)] at h1
      rw [nat_cast_add_div_S, nat_cast_add_div_S]
      linarith only [h1, h2, abs_sub_le_mag (x := lB) (y := rA), h2cu_le]
  have hBL_dist : ∀ z ∈ Iic yB_lo.toReal,
      0 ≤ lB.toReal - z ∧
      |z - solo b z| ≤ (lB.toReal - z) + (wB : ℝ) / S ∧
      |z - 0.4 * u - solo a (z - 0.4 * u)| ≤ (lB.toReal - z) + ((Nat.add (lB.sub rA).mag (Nat.add c_2c_u wA) : ℕ) : ℝ) / S := by
    intro z hz
    have hL_nn : (0 : ℝ) ≤ (L_BL : ℝ) / S := by positivity
    have ht : 0 ≤ lB.toReal - z := by linarith only [hz.out, hL_BL_eq, hL_nn]
    have hsA := solo_mem_band hBA (z - 0.4 * u)
    have hsB := solo_mem_band hBB z
    have hwA_eq : (wA : ℝ) / S = 2 * ((BA.R : ℝ) / S) := two_mul_div_S BA.R
    have hwB_eq : (wB : ℝ) / S = 2 * ((BB.R : ℝ) / S) := two_mul_div_S BB.R
    refine ⟨ht, ?_, ?_⟩
    · rw [abs_le]; constructor <;> linarith only [hsB.1, hsB.2, hlB_eq, hwB_eq, ht]
    · have h1 : |z - 0.4 * u - solo a (z - 0.4 * u)| ≤ |lB.toReal - z| + |lB.toReal - rA.toReal| + |0.4 * u| + |rA.toReal - solo a (z - 0.4 * u)| := by
        have : z - 0.4 * u - solo a (z - 0.4 * u) = -(lB.toReal - z) + (lB.toReal - rA.toReal) - 0.4 * u + (rA.toReal - solo a (z - 0.4 * u)) := by ring
        rw [this]
        have a1 := abs_add_le (-(lB.toReal - z) + (lB.toReal - rA.toReal) - 0.4 * u) (rA.toReal - solo a (z - 0.4 * u))
        have a2 := abs_sub (-(lB.toReal - z) + (lB.toReal - rA.toReal)) (0.4 * u)
        have a3 := abs_add_le (-(lB.toReal - z)) (lB.toReal - rA.toReal)
        rw [abs_neg] at a3; linarith only [a1, a2, a3]
      have h2 : |rA.toReal - solo a (z - 0.4 * u)| ≤ (wA : ℝ) / S := by
        rw [abs_le]; constructor <;> linarith only [hsA.1, hsA.2, hrA_eq, hwA_eq]
      rw [abs_of_nonneg ht, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 0.4)] at h1
      rw [nat_cast_add_div_S, nat_cast_add_div_S]
      linarith only [h1, h2, abs_sub_le_mag (x := lB) (y := rA), h2cu_le]
  have hBR_dist : ∀ z ∈ Ioi yB_hi.toReal,
      0 ≤ z - (rA.toReal + 0.4 * u) ∧
      |z - 0.4 * u - solo a (z - 0.4 * u)| ≤ (z - (rA.toReal + 0.4 * u)) + (wA : ℝ) / S ∧
      |z - solo b z| ≤ (z - (rA.toReal + 0.4 * u)) + ((Nat.add (rA.sub lB).mag (Nat.add c_2c_u wB) : ℕ) : ℝ) / S := by
    intro z hz
    have hL_nn : (0 : ℝ) ≤ (L_BR : ℝ) / S := by positivity
    have ht : 0 ≤ z - (rA.toReal + 0.4 * u) := by linarith only [hz.out, hL_BR_le, hL_nn]
    have hsA := solo_mem_band hBA (z - 0.4 * u)
    have hsB := solo_mem_band hBB z
    have hwA_eq : (wA : ℝ) / S = 2 * ((BA.R : ℝ) / S) := two_mul_div_S BA.R
    have hwB_eq : (wB : ℝ) / S = 2 * ((BB.R : ℝ) / S) := two_mul_div_S BB.R
    refine ⟨ht, ?_, ?_⟩
    · rw [abs_le]; constructor <;> linarith only [hsA.1, hsA.2, hrA_eq, hwA_eq, ht]
    · have h1 : |z - solo b z| ≤ |z - (rA.toReal + 0.4 * u)| + |rA.toReal - lB.toReal| + |0.4 * u| + |lB.toReal - solo b z| := by
        have : z - solo b z = (z - (rA.toReal + 0.4 * u)) + (rA.toReal - lB.toReal) + 0.4 * u + (lB.toReal - solo b z) := by ring
        rw [this]
        have a1 := abs_add_le ((z - (rA.toReal + 0.4 * u)) + (rA.toReal - lB.toReal) + 0.4 * u) (lB.toReal - solo b z)
        have a2 := abs_add_le ((z - (rA.toReal + 0.4 * u)) + (rA.toReal - lB.toReal)) (0.4 * u)
        have a3 := abs_add_le (z - (rA.toReal + 0.4 * u)) (rA.toReal - lB.toReal)
        linarith only [a1, a2, a3]
      have h2 : |lB.toReal - solo b z| ≤ (wB : ℝ) / S := by
        rw [abs_le]; constructor <;> linarith only [hsB.1, hsB.2, hlB_eq, hwB_eq]
      rw [abs_of_nonneg ht, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 0.4)] at h1
      rw [nat_cast_add_div_S, nat_cast_add_div_S]
      linarith only [h1, h2, abs_sub_le_mag (x := rA) (y := lB), h2cu_le]
  have hM_div_u_le : M * (1 + u)⁻¹ ≤ (nmulUp M_hi inv1u_hi : ℝ) / S :=
    (mul_le_mul hM_le hinv1u_le (inv_pos.mpr h1upos).le (by positivity)).trans (le_nmulUp _ _)
  have hhalf_gap : 0.5 * ((gap_max : ℝ) / S) ≤ (((gap_max + 1) / 2 : ℕ) : ℝ) / S := by
    have hnat : gap_max ≤ 2 * ((gap_max + 1) / 2) := by omega
    have hR : (gap_max : ℝ) ≤ 2 * (((gap_max + 1) / 2 : ℕ) : ℝ) := by exact_mod_cast hnat
    have hS : (0 : ℝ) < S := by unfold S; norm_num
    rw [← mul_div_assoc, div_le_div_iff₀ hS hS]; nlinarith only [hR, hS]
  have htwo_gap : 2 * ((gap_max : ℝ) / S) = ((2 * gap_max : ℕ) : ℝ) / S := (two_mul_div_S gap_max).symm
  -- Assemble all 6 conjunctions!
  refine ⟨⟨hint_nd, ?_⟩, ⟨hint_GB, ?_⟩, ⟨hint_dGA, ?_⟩, ⟨hint_dGB, ?_⟩, ?_, ?_⟩
  · -- (1) t_nd = t_nd_L + t_nd_R:
    rw [nat_cast_add_div_S]; refine add_le_add ?_ ?_
    · refine (left_tail_poly_bound hint_nd hBL_pos (by positivity) hL_BL_eq.le ?_).trans (le_nmulUp _ _)
      intro z hz
      obtain ⟨ht, _, hdA⟩ := hBL_dist z hz
      rw [hdhB_eq z, abs_nd_rew _ _ _ _ (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (den_pos hb z).le)]
      have hden : wAB M 0.2 a b u z * den b z ≤ phi (lB.toReal - z) := by
        have hw := wAB_mem_Icc ha hb hMpos h1upos z
        have hd := den_le_phi_left hb (by linarith only [ht] : z ≤ lB.toReal) (fun s hs => hlB_eq ▸ (band_mem_Icc hBB s hs).1)
        exact (mul_le_mul_of_nonneg_right hw.2 (den_pos hb z).le).trans (by linarith only [hd])
      have hfac := hdhB_fac_le z (lB.toReal - z) _ ht hdA
      have h1 : 2 * |hBFn M 0.2 a b u z| ≤ ((2 * gap_max : ℕ) : ℝ) / S := by rw [← htwo_gap]; linarith only [hhB_le z]
      have h2 := mul_le_mul hfac hden (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (den_pos hb z).le) (by positivity)
      have h3 := mul_le_mul h1 h2 (mul_nonneg (abs_nonneg _) (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (den_pos hb z).le)) (by positivity)
      simpa only [Nat.cast_zero, zero_div, zero_mul, add_zero] using h3
    · refine ((right_tail_poly_bound
        (C := ((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S * (((2 * gap_max : ℕ) : ℝ) / S))
        (a0 := (nmulUp twoC_mag (Nat.add S varA_max)).add (nmulUp gap_max (inv1u_hi.add (nmulUp twoC_mag wA))))
        (a1 := nmulUp gap_max twoC_mag) (a2 := 0)
        hint_nd hBR_pos (by positivity) hL_BR_le ?_).trans ?_).trans (le_nmulUp _ _)
      · intro z hz
        obtain ⟨ht, hdA, _⟩ := hBR_dist z hz
        rw [hdhB_eq z, abs_nd_rew _ _ _ _ (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (den_pos hb z).le)]
        have hden : wAB M 0.2 a b u z * den b z ≤ ((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S * phi (z - (rA.toReal + 0.4 * u)) := by
          rw [hwAB_eq z]
          have hw := wBB_mem_Icc ha hb hMpos h1upos z
          have hd := den_le_phi_right ha (by linarith only [ht] : rA.toReal ≤ z - 0.4 * u) (fun s hs => hrA_eq ▸ (band_mem_Icc hBA s hs).2)
          have hsub : z - 0.4 * u - rA.toReal = z - (rA.toReal + 0.4 * u) := by ring
          rw [hsub] at hd
          have h1 : M * (1 + u)⁻¹ * wBB M 0.2 a b u z ≤ ((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S :=
            (mul_le_mul_of_nonneg_left hw.2 (by positivity)).trans (by linarith only [hM_div_u_le])
          exact mul_le_mul h1 hd (den_pos ha _).le (by positivity)
        have hfac := hdhB_fac_le z (z - (rA.toReal + 0.4 * u)) wA ht hdA
        have h1 : 2 * |hBFn M 0.2 a b u z| ≤ ((2 * gap_max : ℕ) : ℝ) / S := by rw [← htwo_gap]; linarith only [hhB_le z]
        have h2 := mul_le_mul hfac hden (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (den_pos hb z).le) (by positivity)
        have h3 := mul_le_mul h1 h2 (mul_nonneg (abs_nonneg _) (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (den_pos hb z).le)) (by positivity)
        simp only [Nat.cast_zero, zero_div, zero_mul, add_zero]
        linarith only [h3, show ((2 * gap_max : ℕ) : ℝ) / S * (((((nmulUp twoC_mag (Nat.add S varA_max)).add
            (nmulUp gap_max (inv1u_hi.add (nmulUp twoC_mag wA))) : ℕ) : ℝ) / S +
            ((nmulUp gap_max twoC_mag : ℕ) : ℝ) / S * (z - (rA.toReal + 0.4 * u))) *
            (((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S * phi (z - (rA.toReal + 0.4 * u)))) =
          ((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S * (((2 * gap_max : ℕ) : ℝ) / S) *
            (((((nmulUp twoC_mag (Nat.add S varA_max)).add
              (nmulUp gap_max (inv1u_hi.add (nmulUp twoC_mag wA))) : ℕ) : ℝ) / S +
              ((nmulUp gap_max twoC_mag : ℕ) : ℝ) / S * (z - (rA.toReal + 0.4 * u))) * phi (z - (rA.toReal + 0.4 * u))) by ring]
      · rw [mul_assoc]
        exact mul_le_mul_of_nonneg_left (le_nmulUp _ _) (by positivity)
  · -- (2) t_GB = t_GB_L + t_GB_R:
    have hGB_fac : ∀ z (t : ℝ) (D : ℕ), 0 ≤ t → |z - solo b z| ≤ t + (D : ℝ) / S →
        |hBFn M 0.2 a b u z * (z - solo b z) - 2 * (1 - varSolo b z)| ≤
          ((Nat.add (nmulUp gap_max D) (2 * Nat.add S varB_max) : ℕ) : ℝ) / S + ((gap_max : ℝ) / S) * t := fun z t D ht hdist => by
      have h1 : |hBFn M 0.2 a b u z * (z - solo b z)| ≤ ((gap_max : ℝ) / S) * t + (nmulUp gap_max D : ℝ) / S := by
        rw [abs_mul]
        have hm := mul_le_mul (hhB_le z) hdist (abs_nonneg _) (by positivity)
        linarith only [hm, le_nmulUp gap_max D]
      have h2 : |2 * (1 - varSolo b z)| ≤ ((2 * Nat.add S varB_max : ℕ) : ℝ) / S := by
        rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2), two_mul_div_S]
        linarith only [h1mvB_le z]
      rw [nat_cast_add_div_S]
      exact (abs_sub _ _).trans (by linarith only [h1, h2])
    have hGB_rew : ∀ z, 0.5 * (hBFn M 0.2 a b u z ^ 2 * (z - solo b z) -
        2 * hBFn M 0.2 a b u z * (1 - varSolo b z)) * den b z =
        0.5 * (-(solo b z - 0.4 * u - solo a (z - 0.4 * u))) *
        (hBFn M 0.2 a b u z * (z - solo b z) - 2 * (1 - varSolo b z)) * (wAB M 0.2 a b u z * den b z) := fun z => by
      have hhB' : hBFn M 0.2 a b u z = -wAB M 0.2 a b u z * (solo b z - 0.4 * u - solo a (z - 0.4 * u)) := by
        unfold hBFn; ring_nf
      rw [hhB']; ring
    rw [nat_cast_add_div_S]; refine add_le_add ?_ ?_
    · refine (left_tail_poly_bound hint_GB hBL_pos (by positivity) hL_BL_eq.le ?_).trans (le_nmulUp _ _)
      intro z hz
      obtain ⟨ht, hdB, _⟩ := hBL_dist z hz
      rw [hGB_rew z, abs_mul, abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 0.5), abs_neg,
          abs_of_nonneg (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (den_pos hb z).le)]
      have hden : wAB M 0.2 a b u z * den b z ≤ phi (lB.toReal - z) := by
        have hw := wAB_mem_Icc ha hb hMpos h1upos z
        have hd := den_le_phi_left hb (by linarith only [ht] : z ≤ lB.toReal) (fun s hs => hlB_eq ▸ (band_mem_Icc hBB s hs).1)
        exact (mul_le_mul_of_nonneg_right hw.2 (den_pos hb z).le).trans (by linarith only [hd])
      have h1 : 0.5 * |solo b z - 0.4 * u - solo a (z - 0.4 * u)| ≤ (((gap_max + 1) / 2 : ℕ) : ℝ) / S :=
        (mul_le_mul_of_nonneg_left (hgap_le (z - 0.4 * u) z) (by norm_num)).trans hhalf_gap
      have h2 := mul_le_mul (hGB_fac z (lB.toReal - z) wB ht hdB) hden (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (den_pos hb z).le) (by positivity)
      have h3 := mul_le_mul h1 h2 (mul_nonneg (abs_nonneg _) (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (den_pos hb z).le)) (by positivity)
      simp only [Nat.cast_zero, zero_div, zero_mul, add_zero]
      linarith only [h3, show 0.5 * |solo b z - 0.4 * u - solo a (z - 0.4 * u)| *
          (|hBFn M 0.2 a b u z * (z - solo b z) - 2 * (1 - varSolo b z)| * (wAB M 0.2 a b u z * den b z)) =
        0.5 * |solo b z - 0.4 * u - solo a (z - 0.4 * u)| *
          |hBFn M 0.2 a b u z * (z - solo b z) - 2 * (1 - varSolo b z)| * (wAB M 0.2 a b u z * den b z) by ring]
    · refine ((right_tail_poly_bound
        (C := ((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S * ((((gap_max + 1) / 2 : ℕ) : ℝ) / S))
        (a0 := Nat.add (nmulUp gap_max (Nat.add (rA.sub lB).mag (Nat.add c_2c_u wB))) (2 * Nat.add S varB_max))
        (a1 := gap_max) (a2 := 0)
        hint_GB hBR_pos (by positivity) hL_BR_le ?_).trans ?_).trans (le_nmulUp _ _)
      · intro z hz
        obtain ⟨ht, _, hdB⟩ := hBR_dist z hz
        rw [hGB_rew z, abs_mul, abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 0.5), abs_neg,
            abs_of_nonneg (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (den_pos hb z).le)]
        have hden : wAB M 0.2 a b u z * den b z ≤ ((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S * phi (z - (rA.toReal + 0.4 * u)) := by
          rw [hwAB_eq z]
          have hw := wBB_mem_Icc ha hb hMpos h1upos z
          have hd := den_le_phi_right ha (by linarith only [ht] : rA.toReal ≤ z - 0.4 * u) (fun s hs => hrA_eq ▸ (band_mem_Icc hBA s hs).2)
          have hsub : z - 0.4 * u - rA.toReal = z - (rA.toReal + 0.4 * u) := by ring
          rw [hsub] at hd
          have h1 : M * (1 + u)⁻¹ * wBB M 0.2 a b u z ≤ ((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S :=
            (mul_le_mul_of_nonneg_left hw.2 (by positivity)).trans (by linarith only [hM_div_u_le])
          exact mul_le_mul h1 hd (den_pos ha _).le (by positivity)
        have h1 : 0.5 * |solo b z - 0.4 * u - solo a (z - 0.4 * u)| ≤ (((gap_max + 1) / 2 : ℕ) : ℝ) / S :=
          (mul_le_mul_of_nonneg_left (hgap_le (z - 0.4 * u) z) (by norm_num)).trans hhalf_gap
        have h2 := mul_le_mul (hGB_fac z (z - (rA.toReal + 0.4 * u)) _ ht hdB) hden (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (den_pos hb z).le) (by positivity)
        have h3 := mul_le_mul h1 h2 (mul_nonneg (abs_nonneg _) (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (den_pos hb z).le)) (by positivity)
        simp only [Nat.cast_zero, zero_div, zero_mul, add_zero]
        linarith only [h3,
          show 0.5 * |solo b z - 0.4 * u - solo a (z - 0.4 * u)| *
            (|hBFn M 0.2 a b u z * (z - solo b z) - 2 * (1 - varSolo b z)| * (wAB M 0.2 a b u z * den b z)) =
            0.5 * |solo b z - 0.4 * u - solo a (z - 0.4 * u)| *
              |hBFn M 0.2 a b u z * (z - solo b z) - 2 * (1 - varSolo b z)| * (wAB M 0.2 a b u z * den b z) by ring,
          show (((gap_max + 1) / 2 : ℕ) : ℝ) / S *
            ((((Nat.add (nmulUp gap_max (Nat.add (rA.sub lB).mag (Nat.add c_2c_u wB))) (2 * Nat.add S varB_max) : ℕ) : ℝ) / S +
              ((gap_max : ℝ) / S) * (z - (rA.toReal + 0.4 * u))) *
              (((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S * phi (z - (rA.toReal + 0.4 * u)))) =
            ((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S * ((((gap_max + 1) / 2 : ℕ) : ℝ) / S) *
              ((((Nat.add (nmulUp gap_max (Nat.add (rA.sub lB).mag (Nat.add c_2c_u wB))) (2 * Nat.add S varB_max) : ℕ) : ℝ) / S +
                ((gap_max : ℝ) / S) * (z - (rA.toReal + 0.4 * u))) * phi (z - (rA.toReal + 0.4 * u))) by ring]
      · rw [mul_assoc]
        exact mul_le_mul_of_nonneg_left (le_nmulUp _ _) (by positivity)
  · -- (3) t_dGA = t_dGA_L + t_dGA_R:
    have hdGA_e : ∀ z (t : ℝ) (D : ℕ), 0 ≤ t → |z - solo a z| ≤ t + (D : ℝ) / S →
        |hAFn M 0.2 a b u z * (z - solo a z) - (1 - varSolo a z)| ≤
          ((Nat.add (nmulUp gap_max D) (Nat.add S varA_max) : ℕ) : ℝ) / S + ((gap_max : ℝ) / S) * t := fun z t D ht hdist => by
      have h1 : |hAFn M 0.2 a b u z * (z - solo a z)| ≤ ((gap_max : ℝ) / S) * t + (nmulUp gap_max D : ℝ) / S := by
        rw [abs_mul]; have hm := mul_le_mul (hhA_le z) hdist (abs_nonneg _) (by positivity)
        linarith only [hm, le_nmulUp gap_max D]
      rw [nat_cast_add_div_S]; exact (abs_sub _ _).trans (by linarith only [h1, h1mvA_le z])
    rw [nat_cast_add_div_S]; refine add_le_add ?_ ?_
    · refine (left_tail_poly_bound hint_dGA hAL_pos (by positivity) hL_AL_le ?_).trans (le_nmulUp _ _)
      intro z hz
      obtain ⟨ht, hdB, hdA⟩ := hAL_dist z hz
      rw [hdhA_eq z, abs_M_fac_rew _ _ _ _ _ (mul_nonneg (mul_nonneg hMpos.le (wBA_mem_Icc ha hb hMpos h1upos z).1) (den_pos ha z).le)]
      have hden : M * wBA M 0.2 a b u z * den a z ≤ ((one_p_u_hi : ℝ) / S) * phi ((lB.toReal - 0.4 * u) - z) := by
        rw [hMwBA_eq z]
        have hw := wAA_mem_Icc ha hb hMpos h1upos z
        have hd := den_le_phi_left hb (by linarith only [ht] : z + 0.4 * u ≤ lB.toReal) (fun s hs => hlB_eq ▸ (band_mem_Icc hBB s hs).1)
        have hsub : lB.toReal - (z + 0.4 * u) = (lB.toReal - 0.4 * u) - z := by ring
        rw [hsub] at hd
        have h1 : (1 + u) * wAA M 0.2 a b u z ≤ (one_p_u_hi : ℝ) / S :=
          (mul_le_mul_of_nonneg_left hw.2 h1upos.le).trans (by linarith only [h1u_le])
        exact mul_le_mul h1 hd (den_pos hb _).le (by positivity)
      have hqp := hquad_prod ht (hdhA_fac_le z _ wB ht hdB) (hdGA_e z _ _ ht hdA)
      have hmul := mul_le_mul hden hqp (abs_nonneg _) (mul_nonneg (by positivity) (phi_pos _).le)
      exact hmul.trans_eq (by ring)
    · refine (right_tail_poly_bound hint_dGA hAR_pos (by positivity) hL_AR_eq.le ?_).trans (le_nmulUp _ _)
      intro z hz
      obtain ⟨ht, hdA, hdB⟩ := hAR_dist z hz
      rw [hdhA_eq z, abs_M_fac_rew _ _ _ _ _ (mul_nonneg (mul_nonneg hMpos.le (wBA_mem_Icc ha hb hMpos h1upos z).1) (den_pos ha z).le)]
      have hden : M * wBA M 0.2 a b u z * den a z ≤ ((M_hi : ℝ) / S) * phi (z - rA.toReal) := by
        have hw := wBA_mem_Icc ha hb hMpos h1upos z
        have hd := den_le_phi_right ha (by linarith only [ht] : rA.toReal ≤ z) (fun s hs => hrA_eq ▸ (band_mem_Icc hBA s hs).2)
        have h1 : M * wBA M 0.2 a b u z ≤ (M_hi : ℝ) / S :=
          (mul_le_mul_of_nonneg_left hw.2 hMpos.le).trans (by linarith only [hM_le])
        exact mul_le_mul h1 hd (den_pos ha z).le (by positivity)
      have hqp := hquad_prod ht (hdhA_fac_le z _ _ ht hdB) (hdGA_e z _ wA ht hdA)
      have hmul := mul_le_mul hden hqp (abs_nonneg _) (mul_nonneg (by positivity) (phi_pos _).le)
      exact hmul.trans_eq (by ring)
  · -- (4) t_dGB = t_dGB_L + t_dGB_R:
    have hdGB_e : ∀ z (t : ℝ) (D : ℕ), 0 ≤ t → |z - solo b z| ≤ t + (D : ℝ) / S →
        |hBFn M 0.2 a b u z * (z - solo b z) - (1 - varSolo b z)| ≤
          ((Nat.add (nmulUp gap_max D) (Nat.add S varB_max) : ℕ) : ℝ) / S + ((gap_max : ℝ) / S) * t := fun z t D ht hdist => by
      have h1 : |hBFn M 0.2 a b u z * (z - solo b z)| ≤ ((gap_max : ℝ) / S) * t + (nmulUp gap_max D : ℝ) / S := by
        rw [abs_mul]; have hm := mul_le_mul (hhB_le z) hdist (abs_nonneg _) (by positivity)
        linarith only [hm, le_nmulUp gap_max D]
      rw [nat_cast_add_div_S]; exact (abs_sub _ _).trans (by linarith only [h1, h1mvB_le z])
    rw [nat_cast_add_div_S]; refine add_le_add ?_ ?_
    · simpa only [one_mul] using left_tail_poly_bound (C := 1) hint_dGB hBL_pos zero_le_one hL_BL_eq.le (fun z hz => by
        obtain ⟨ht, hdB, hdA⟩ := hBL_dist z hz
        rw [hdhB_eq z, abs_w_fac_rew _ _ _ _ (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (den_pos hb z).le), one_mul]
        have hden : wAB M 0.2 a b u z * den b z ≤ phi (lB.toReal - z) := by
          have hw := wAB_mem_Icc ha hb hMpos h1upos z
          have hd := den_le_phi_left hb (by linarith only [ht] : z ≤ lB.toReal) (fun s hs => hlB_eq ▸ (band_mem_Icc hBB s hs).1)
          exact (mul_le_mul_of_nonneg_right hw.2 (den_pos hb z).le).trans (by linarith only [hd])
        have hqp := hquad_prod ht (hdhB_fac_le z _ _ ht hdA) (hdGB_e z _ wB ht hdB)
        exact (mul_le_mul hden hqp (abs_nonneg _) (phi_pos _).le).trans_eq (by ring))
    · refine (right_tail_poly_bound hint_dGB hBR_pos (by positivity) hL_BR_le ?_).trans (le_nmulUp _ _)
      intro z hz
      obtain ⟨ht, hdA, hdB⟩ := hBR_dist z hz
      rw [hdhB_eq z, abs_w_fac_rew _ _ _ _ (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (den_pos hb z).le)]
      have hden : wAB M 0.2 a b u z * den b z ≤ ((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S * phi (z - (rA.toReal + 0.4 * u)) := by
        rw [hwAB_eq z]
        have hw := wBB_mem_Icc ha hb hMpos h1upos z
        have hd := den_le_phi_right ha (by linarith only [ht] : rA.toReal ≤ z - 0.4 * u) (fun s hs => hrA_eq ▸ (band_mem_Icc hBA s hs).2)
        have hsub : z - 0.4 * u - rA.toReal = z - (rA.toReal + 0.4 * u) := by ring
        rw [hsub] at hd
        have h1 : M * (1 + u)⁻¹ * wBB M 0.2 a b u z ≤ ((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S :=
          (mul_le_mul_of_nonneg_left hw.2 (by positivity)).trans (by linarith only [hM_div_u_le])
        exact mul_le_mul h1 hd (den_pos ha _).le (by positivity)
      have hqp := hquad_prod ht (hdhB_fac_le z _ wA ht hdA) (hdGB_e z _ _ ht hdB)
      exact (mul_le_mul hden hqp (abs_nonneg _) (mul_nonneg (by positivity) (phi_pos _).le)).trans_eq (by ring)
  · -- (5) t_varA = t_varA_L + t_varA_R for EVERY `s ∈ (0, 1)`:
    intro s hs
    have has := band_mem_Icc hBA s hs
    have hint_s : Integrable (fun z => M * dhAFn M 0.2 a b u z * ((hAFn M 0.2 a b u z + solo a z - a s) * (z - a s) - 1) * phi (z - a s)) volume := by
      let V1 := (gap_max : ℝ) / S + (wA : ℝ) / S
      let V0 := V1 * ((BA.R : ℝ) / S) + 1
      refine integrable_of_poly_exp_shift (c0 := BA.c0.toReal) (R := (BA.R : ℝ) / S)
        (A0 := M * KA0 * V0) (A1 := M * (KA0 * V1 + KA1 * V0)) (A2 := M * KA1 * V1) (by fun_prop) fun z => ?_
      simp only [abs_mul, abs_of_pos hMpos, abs_of_pos (phi_pos _)]
      have hsc : |solo a z - a s| ≤ (wA : ℝ) / S := by
        have hsol := solo_mem_band hBA z
        rw [two_mul_div_S, abs_le]; constructor <;> linarith only [hsol.1, hsol.2, has.1, has.2]
      have hza : |z - a s| ≤ |z - BA.c0.toReal| + (BA.R : ℝ) / S := by
        have : z - a s = (z - BA.c0.toReal) - (a s - BA.c0.toReal) := by ring
        rw [this]; exact (abs_sub _ _).trans (add_le_add_left (hBA.2.1 s hs) _)
      have hbr : |(hAFn M 0.2 a b u z + solo a z - a s) * (z - a s) - 1| ≤ V0 + V1 * |z - BA.c0.toReal| := by
        have h1 : |hAFn M 0.2 a b u z + solo a z - a s| ≤ V1 := by
          have : hAFn M 0.2 a b u z + solo a z - a s = hAFn M 0.2 a b u z + (solo a z - a s) := by ring
          rw [this]; exact (abs_add_le _ _).trans (add_le_add (hhA_le z) hsc)
        have h2 : |(hAFn M 0.2 a b u z + solo a z - a s) * (z - a s) - 1| ≤ V1 * (|z - BA.c0.toReal| + (BA.R : ℝ) / S) + 1 := by
          calc |(hAFn M 0.2 a b u z + solo a z - a s) * (z - a s) - 1|
              ≤ |(hAFn M 0.2 a b u z + solo a z - a s) * (z - a s)| + |(1 : ℝ)| := abs_sub _ _
            _ = |hAFn M 0.2 a b u z + solo a z - a s| * |z - a s| + 1 := by rw [abs_mul, abs_one]
            _ ≤ V1 * (|z - BA.c0.toReal| + (BA.R : ℝ) / S) + 1 :=
                add_le_add_right (mul_le_mul h1 hza (abs_nonneg _) (by positivity)) 1
        dsimp only [V0, V1] at h2 ⊢; linarith only [h2]
      have hprod := linear_mul_bound (abs_nonneg (z - BA.c0.toReal)) hKA0 hKA1 (hdhA_g z) hbr
      rw [abs_mul] at hprod
      have hMprod : M * |dhAFn M 0.2 a b u z| * |(hAFn M 0.2 a b u z + solo a z - a s) * (z - a s) - 1| ≤
          M * KA0 * V0 + M * (KA0 * V1 + KA1 * V0) * |z - BA.c0.toReal| + M * KA1 * V1 * |z - BA.c0.toReal| ^ 2 := by
        have h1 := mul_le_mul_of_nonneg_left hprod hMpos.le; linarith only [h1]
      have hphi_le : phi (z - a s) ≤ phi 0 * Real.exp (-((z - BA.c0.toReal) ^ 2 / 2) + ((BA.R : ℝ) / S) * |z - BA.c0.toReal|) := by
        have heq : z - a s = (z - BA.c0.toReal) - (a s - BA.c0.toReal) := by ring
        rw [heq]; exact phi_sub_le_exp (hBA.2.1 s hs) (z - BA.c0.toReal)
      exact mul_le_mul hMprod hphi_le (phi_pos _).le (by positivity)
    refine ⟨hint_s, ?_⟩
    have hbrA_le : ∀ z (t : ℝ) (D : ℕ), 0 ≤ t → |z - a s| ≤ t + (D : ℝ) / S →
        |(hAFn M 0.2 a b u z + solo a z - a s) * (z - a s) - 1| ≤
          ((Nat.add S (nmulUp (Nat.add gap_max wA) D) : ℕ) : ℝ) / S + ((Nat.add gap_max wA : ℕ) : ℝ) / S * t := fun z t D ht hdist => by
      have hsc : |solo a z - a s| ≤ (wA : ℝ) / S := by
        have hsol := solo_mem_band hBA z
        rw [two_mul_div_S, abs_le]; constructor <;> linarith only [hsol.1, hsol.2, has.1, has.2]
      have h1 : |hAFn M 0.2 a b u z + solo a z - a s| ≤ ((Nat.add gap_max wA : ℕ) : ℝ) / S := by
        have : hAFn M 0.2 a b u z + solo a z - a s = hAFn M 0.2 a b u z + (solo a z - a s) := by ring
        rw [this, nat_cast_add_div_S]; exact (abs_add_le _ _).trans (add_le_add (hhA_le z) hsc)
      have h2 := mul_le_mul h1 hdist (abs_nonneg _) (by positivity)
      rw [nat_cast_add_div_S, S_div_S]
      have h3 : |(hAFn M 0.2 a b u z + solo a z - a s) * (z - a s) - 1| ≤
          ((Nat.add gap_max wA : ℕ) : ℝ) / S * (t + (D : ℝ) / S) + 1 := by
        calc |(hAFn M 0.2 a b u z + solo a z - a s) * (z - a s) - 1|
            ≤ |(hAFn M 0.2 a b u z + solo a z - a s) * (z - a s)| + |(1 : ℝ)| := abs_sub _ _
          _ = |hAFn M 0.2 a b u z + solo a z - a s| * |z - a s| + 1 := by rw [abs_mul, abs_one]
          _ ≤ ((Nat.add gap_max wA : ℕ) : ℝ) / S * (t + (D : ℝ) / S) + 1 := add_le_add_right h2 1
      linarith only [h3, le_nmulUp (Nat.add gap_max wA) D]
    rw [nat_cast_add_div_S]; refine add_le_add ?_ ?_
    · refine (left_tail_poly_bound hint_s hsAL_pos (by positivity) hs_AL_le ?_).trans (le_nmulUp _ _)
      intro z hz
      obtain ⟨ht, hdB, _⟩ := hAL_dist z hz
      set τ := (lB.toReal - 0.4 * u - (wA : ℝ) / S) - z
      have hτ_nn : 0 ≤ τ := by
        have hnn : (0 : ℝ) ≤ (s_AL : ℝ) / S := by positivity
        dsimp only [τ]; linarith only [hz.out, hs_AL_le, hnn]
      have ht_eq : (lB.toReal - 0.4 * u) - z = τ + (wA : ℝ) / S := by dsimp only [τ]; ring
      rw [hdhA_eq z, abs_M_fac_rew _ _ _ _ _ (mul_nonneg (mul_nonneg hMpos.le (wBA_mem_Icc ha hb hMpos h1upos z).1) (phi_pos _).le)]
      have hzlA : z ≤ BA.c0.toReal - (BA.R : ℝ) / S := by
        have := (SN.leB_iff _ _).mp hyAlo_lA; rw [hlA_eq] at this; linarith only [hz.out, this]
      have hden : M * wBA M 0.2 a b u z * phi (z - a s) ≤
          ((nmulUp one_p_u_hi (ndivSUp S (expNegDn (Nat.add (nmulUp wA (posPartMag ((BA.c0.sub lB).add twoC_uhi))) ((nmulUp wA wA) / 2 + 1)))) : ℕ) : ℝ) / S * phi τ := by
        have hident : M * wBA M 0.2 a b u z * phi (z - a s) =
            ((1 + u) * wAA M 0.2 a b u z * den b (z + 0.4 * u)) * (phi (z - a s) / den a z) := by
          rw [← hMwBA_eq z]; field_simp [(den_pos ha z).ne']
        rw [hident]
        have h1 : (1 + u) * wAA M 0.2 a b u z * den b (z + 0.4 * u) ≤ ((one_p_u_hi : ℝ) / S) * phi ((lB.toReal - 0.4 * u) - z) := by
          have hw := wAA_mem_Icc ha hb hMpos h1upos z
          have hd := den_le_phi_left hb (by linarith only [ht] : z + 0.4 * u ≤ lB.toReal) (fun t ht' => hlB_eq ▸ (band_mem_Icc hBB t ht').1)
          have hsub : lB.toReal - (z + 0.4 * u) = (lB.toReal - 0.4 * u) - z := by ring
          rw [hsub] at hd
          exact mul_le_mul ((mul_le_mul_of_nonneg_left hw.2 h1upos.le).trans (by linarith only [h1u_le])) hd (den_pos hb _).le (by positivity)
        have h2 := phi_div_den_left hBA hs hzlA
        have h3 : BA.c0.toReal - z ≤ ((lB.toReal - 0.4 * u) - z) + (posPartMag ((BA.c0.sub lB).add twoC_uhi) : ℝ) / S := by
          have hd := posPartMag_ge ((BA.c0.sub lB).add twoC_uhi)
          rw [SN.toReal_add, SN.toReal_sub] at hd; linarith only [hd, h2c_uhi]
        have hwA_eq : 2 * ((BA.R : ℝ) / S) = (wA : ℝ) / S := (two_mul_div_S BA.R).symm
        have h4 : Real.exp (2 * ((BA.R : ℝ) / S) * (BA.c0.toReal - z)) ≤
            Real.exp (((wA : ℝ) / S) * (((lB.toReal - 0.4 * u) - z) + (posPartMag ((BA.c0.sub lB).add twoC_uhi) : ℝ) / S)) := by
          rw [hwA_eq]; exact Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left h3 (by positivity))
        have h5 := mul_le_mul h1 (h2.trans h4) (div_nonneg (phi_pos _).le (den_pos ha z).le) (mul_nonneg (by positivity) (phi_pos _).le)
        have htilt := phi_mul_exp_tilt ((lB.toReal - 0.4 * u) - z) ((wA : ℝ) / S) ((posPartMag ((BA.c0.sub lB).add twoC_uhi) : ℝ) / S)
        have hτ_sub : (lB.toReal - 0.4 * u) - z - (wA : ℝ) / S = τ := by dsimp only [τ]; ring
        rw [hτ_sub] at htilt
        have hexp_arg : ((wA : ℝ) / S) * ((posPartMag ((BA.c0.sub lB).add twoC_uhi) : ℝ) / S) + ((wA : ℝ) / S) ^ 2 / 2 ≤
            ((Nat.add (nmulUp wA (posPartMag ((BA.c0.sub lB).add twoC_uhi))) ((nmulUp wA wA) / 2 + 1) : ℕ) : ℝ) / S := by
          rw [nat_cast_add_div_S]
          have ha1 := le_nmulUp wA (posPartMag ((BA.c0.sub lB).add twoC_uhi))
          have ha2 : ((wA : ℝ) / S) ^ 2 ≤ (nmulUp wA wA : ℝ) / S := by rw [sq]; exact le_nmulUp wA wA
          have ha3 : (nmulUp wA wA : ℝ) / 2 ≤ (((nmulUp wA wA) / 2 + 1 : ℕ) : ℝ) := by
            have hnat : nmulUp wA wA ≤ 2 * (nmulUp wA wA / 2 + 1) := by omega
            have hR : (nmulUp wA wA : ℝ) ≤ 2 * (((nmulUp wA wA / 2 + 1 : ℕ) : ℝ)) := by exact_mod_cast hnat
            linarith only [hR]
          have hS : (0 : ℝ) < S := by unfold S; norm_num
          have ha4 : ((nmulUp wA wA : ℝ) / S) / 2 ≤ (((nmulUp wA wA) / 2 + 1 : ℕ) : ℝ) / S := by
            rw [div_div, mul_comm (S : ℝ) 2, ← div_div]; exact div_le_div_of_nonneg_right ha3 hS.le
          linarith only [ha1, ha2, ha4]
        have hexp_le := le_exp_of_ndivSUp hexp_arg hexpA_pos
        calc _ ≤ ((one_p_u_hi : ℝ) / S) * (phi ((lB.toReal - 0.4 * u) - z) *
              Real.exp (((wA : ℝ) / S) * (((lB.toReal - 0.4 * u) - z) + (posPartMag ((BA.c0.sub lB).add twoC_uhi) : ℝ) / S))) := by linarith only [h5]
          _ = ((one_p_u_hi : ℝ) / S) * (Real.exp (((wA : ℝ) / S) * ((posPartMag ((BA.c0.sub lB).add twoC_uhi) : ℝ) / S) + ((wA : ℝ) / S) ^ 2 / 2) * phi τ) := by rw [htilt]
          _ ≤ (((one_p_u_hi : ℝ) / S) * ((ndivSUp S (expNegDn _) : ℝ) / S)) * phi τ := by
              have h6 := mul_le_mul_of_nonneg_right hexp_le (phi_pos τ).le
              have h7 := mul_le_mul_of_nonneg_left h6 (show (0 : ℝ) ≤ (one_p_u_hi : ℝ) / S by positivity)
              linarith only [h7]
          _ ≤ _ := mul_le_mul_of_nonneg_right (le_nmulUp _ _) (phi_pos τ).le
      have hfac_τ : |-0.4 * (1 - varSolo b (z + 0.4 * u)) +
          wAA M 0.2 a b u z * (solo b (z + 0.4 * u) - 0.4 * u - solo a z) *
            ((1 + u)⁻¹ - 0.4 * (z + 0.4 * u - solo b (z + 0.4 * u)))| ≤
          ((Nat.add (Nat.add (nmulUp twoC_mag (Nat.add S varB_max))
            (nmulUp gap_max (Nat.add inv1u_hi (nmulUp twoC_mag wB))))
            (nmulUp (nmulUp gap_max twoC_mag) wA) : ℕ) : ℝ) / S + ((nmulUp gap_max twoC_mag : ℕ) : ℝ) / S * τ := by
        have h1 := hdhA_fac_le z ((lB.toReal - 0.4 * u) - z) wB ht hdB
        rw [ht_eq] at h1; rw [nat_cast_add_div_S]
        linarith only [h1, le_nmulUp (nmulUp gap_max twoC_mag) wA]
      have hza_τ : |z - a s| ≤ τ + ((Nat.add (Nat.add (lB.sub rA).mag (Nat.add c_2c_u wA)) wA : ℕ) : ℝ) / S := by
        have h1 : |z - a s| ≤ |(lB.toReal - 0.4 * u) - z| + |lB.toReal - rA.toReal| + |0.4 * u| + |rA.toReal - a s| := by
          have : z - a s = -((lB.toReal - 0.4 * u) - z) + (lB.toReal - rA.toReal) - 0.4 * u + (rA.toReal - a s) := by ring
          rw [this]
          have a1 := abs_add_le (-((lB.toReal - 0.4 * u) - z) + (lB.toReal - rA.toReal) - 0.4 * u) (rA.toReal - a s)
          have a2 := abs_sub (-((lB.toReal - 0.4 * u) - z) + (lB.toReal - rA.toReal)) (0.4 * u)
          have a3 := abs_add_le (-((lB.toReal - 0.4 * u) - z)) (lB.toReal - rA.toReal)
          rw [abs_neg] at a3; linarith only [a1, a2, a3]
        have h2 : |rA.toReal - a s| ≤ (wA : ℝ) / S := by
          rw [abs_le, two_mul_div_S]; constructor <;> linarith only [has.1, has.2, hrA_eq]
        rw [abs_of_nonneg ht, ht_eq, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 0.4)] at h1
        rw [nat_cast_add_div_S, nat_cast_add_div_S, nat_cast_add_div_S]
        linarith only [h1, h2, abs_sub_le_mag (x := lB) (y := rA), h2cu_le]
      have hqp := hquad_prod hτ_nn hfac_τ (hbrA_le z τ _ hτ_nn hza_τ)
      exact (mul_le_mul hden hqp (abs_nonneg _) (mul_nonneg (by positivity) (phi_pos _).le)).trans_eq (by ring)
    · refine (right_tail_poly_bound hint_s hAR_pos (by positivity) hL_AR_eq.le ?_).trans (le_nmulUp _ _)
      intro z hz
      obtain ⟨ht, _, hdB⟩ := hAR_dist z hz
      rw [hdhA_eq z, abs_M_fac_rew _ _ _ _ _ (mul_nonneg (mul_nonneg hMpos.le (wBA_mem_Icc ha hb hMpos h1upos z).1) (phi_pos _).le)]
      have hden : M * wBA M 0.2 a b u z * phi (z - a s) ≤ ((M_hi : ℝ) / S) * phi (z - rA.toReal) := by
        have hw := wBA_mem_Icc ha hb hMpos h1upos z
        have hp : phi (z - a s) ≤ phi (z - rA.toReal) := phi_anti_nonneg ht (by linarith only [has.2, hrA_eq])
        have h1 : M * wBA M 0.2 a b u z ≤ (M_hi : ℝ) / S := (mul_le_mul_of_nonneg_left hw.2 hMpos.le).trans (by linarith only [hM_le])
        exact mul_le_mul h1 hp (phi_pos _).le (by positivity)
      have hza : |z - a s| ≤ (z - rA.toReal) + (wA : ℝ) / S := by
        rw [abs_le, two_mul_div_S]; constructor <;> linarith only [has.1, has.2, hrA_eq, ht]
      have hqp := hquad_prod ht (hdhA_fac_le z _ _ ht hdB) (hbrA_le z _ wA ht hza)
      exact (mul_le_mul hden hqp (abs_nonneg _) (mul_nonneg (by positivity) (phi_pos _).le)).trans_eq (by ring)
  · -- (6) t_varB = t_varB_L + t_varB_R for EVERY `s ∈ (0, 1)`:
    intro s hs
    have hbs := band_mem_Icc hBB s hs
    have hint_s : Integrable (fun z => dhBFn M 0.2 a b u z * ((hBFn M 0.2 a b u z + solo b z - b s) * (z - b s) - 1) * phi (z - b s)) volume := by
      let V1 := (gap_max : ℝ) / S + (wB : ℝ) / S
      let V0 := V1 * ((BB.R : ℝ) / S) + 1
      refine integrable_of_poly_exp_shift (c0 := BB.c0.toReal) (R := (BB.R : ℝ) / S)
        (A0 := KB0 * V0) (A1 := KB0 * V1 + KB1 * V0) (A2 := KB1 * V1) (by fun_prop) fun z => ?_
      simp only [abs_mul, abs_of_pos (phi_pos _)]
      have hsc : |solo b z - b s| ≤ (wB : ℝ) / S := by
        have hsol := solo_mem_band hBB z
        rw [two_mul_div_S, abs_le]; constructor <;> linarith only [hsol.1, hsol.2, hbs.1, hbs.2]
      have hzb : |z - b s| ≤ |z - BB.c0.toReal| + (BB.R : ℝ) / S := by
        have : z - b s = (z - BB.c0.toReal) - (b s - BB.c0.toReal) := by ring
        rw [this]; exact (abs_sub _ _).trans (add_le_add_left (hBB.2.1 s hs) _)
      have hbr : |(hBFn M 0.2 a b u z + solo b z - b s) * (z - b s) - 1| ≤ V0 + V1 * |z - BB.c0.toReal| := by
        have h1 : |hBFn M 0.2 a b u z + solo b z - b s| ≤ V1 := by
          have : hBFn M 0.2 a b u z + solo b z - b s = hBFn M 0.2 a b u z + (solo b z - b s) := by ring
          rw [this]; exact (abs_add_le _ _).trans (add_le_add (hhB_le z) hsc)
        have h2 : |(hBFn M 0.2 a b u z + solo b z - b s) * (z - b s) - 1| ≤ V1 * (|z - BB.c0.toReal| + (BB.R : ℝ) / S) + 1 := by
          calc |(hBFn M 0.2 a b u z + solo b z - b s) * (z - b s) - 1|
              ≤ |(hBFn M 0.2 a b u z + solo b z - b s) * (z - b s)| + |(1 : ℝ)| := abs_sub _ _
            _ = |hBFn M 0.2 a b u z + solo b z - b s| * |z - b s| + 1 := by rw [abs_mul, abs_one]
            _ ≤ V1 * (|z - BB.c0.toReal| + (BB.R : ℝ) / S) + 1 :=
                add_le_add_right (mul_le_mul h1 hzb (abs_nonneg _) (by positivity)) 1
        dsimp only [V0, V1] at h2 ⊢; linarith only [h2]
      have hprod := linear_mul_bound (abs_nonneg (z - BB.c0.toReal)) hKB0 hKB1 (hdhB_g z) hbr
      rw [abs_mul] at hprod
      have hphi_le : phi (z - b s) ≤ phi 0 * Real.exp (-((z - BB.c0.toReal) ^ 2 / 2) + ((BB.R : ℝ) / S) * |z - BB.c0.toReal|) := by
        have heq : z - b s = (z - BB.c0.toReal) - (b s - BB.c0.toReal) := by ring
        rw [heq]; exact phi_sub_le_exp (hBB.2.1 s hs) (z - BB.c0.toReal)
      exact mul_le_mul hprod hphi_le (phi_pos _).le (by positivity)
    refine ⟨hint_s, ?_⟩
    have hbrB_le : ∀ z (t : ℝ) (D : ℕ), 0 ≤ t → |z - b s| ≤ t + (D : ℝ) / S →
        |(hBFn M 0.2 a b u z + solo b z - b s) * (z - b s) - 1| ≤
          ((Nat.add S (nmulUp (Nat.add gap_max wB) D) : ℕ) : ℝ) / S + ((Nat.add gap_max wB : ℕ) : ℝ) / S * t := fun z t D ht hdist => by
      have hsc : |solo b z - b s| ≤ (wB : ℝ) / S := by
        have hsol := solo_mem_band hBB z
        rw [two_mul_div_S, abs_le]; constructor <;> linarith only [hsol.1, hsol.2, hbs.1, hbs.2]
      have h1 : |hBFn M 0.2 a b u z + solo b z - b s| ≤ ((Nat.add gap_max wB : ℕ) : ℝ) / S := by
        have : hBFn M 0.2 a b u z + solo b z - b s = hBFn M 0.2 a b u z + (solo b z - b s) := by ring
        rw [this, nat_cast_add_div_S]; exact (abs_add_le _ _).trans (add_le_add (hhB_le z) hsc)
      have h2 := mul_le_mul h1 hdist (abs_nonneg _) (by positivity)
      rw [nat_cast_add_div_S, S_div_S]
      have h3 : |(hBFn M 0.2 a b u z + solo b z - b s) * (z - b s) - 1| ≤
          ((Nat.add gap_max wB : ℕ) : ℝ) / S * (t + (D : ℝ) / S) + 1 := by
        calc |(hBFn M 0.2 a b u z + solo b z - b s) * (z - b s) - 1|
            ≤ |(hBFn M 0.2 a b u z + solo b z - b s) * (z - b s)| + |(1 : ℝ)| := abs_sub _ _
          _ = |hBFn M 0.2 a b u z + solo b z - b s| * |z - b s| + 1 := by rw [abs_mul, abs_one]
          _ ≤ ((Nat.add gap_max wB : ℕ) : ℝ) / S * (t + (D : ℝ) / S) + 1 := add_le_add_right h2 1
      linarith only [h3, le_nmulUp (Nat.add gap_max wB) D]
    rw [nat_cast_add_div_S]; refine add_le_add ?_ ?_
    · simpa only [one_mul] using left_tail_poly_bound (C := 1) hint_s hBL_pos zero_le_one hL_BL_eq.le (fun z hz => by
        obtain ⟨ht, _, hdA⟩ := hBL_dist z hz
        rw [hdhB_eq z, abs_w_fac_rew _ _ _ _ (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (phi_pos _).le), one_mul]
        have hden : wAB M 0.2 a b u z * phi (z - b s) ≤ phi (lB.toReal - z) := by
          have hw := wAB_mem_Icc ha hb hMpos h1upos z
          have hp : phi (z - b s) ≤ phi (lB.toReal - z) := by
            rw [← phi_neg (lB.toReal - z)]; exact phi_mono_nonpos (by linarith only [ht]) (by linarith only [hbs.1, hlB_eq])
          exact (mul_le_mul_of_nonneg_right hw.2 (phi_pos _).le).trans (by linarith only [hp])
        have hzb : |z - b s| ≤ (lB.toReal - z) + (wB : ℝ) / S := by
          rw [abs_le, two_mul_div_S]; constructor <;> linarith only [hbs.1, hbs.2, hlB_eq, ht]
        have hqp := hquad_prod ht (hdhB_fac_le z _ _ ht hdA) (hbrB_le z _ wB ht hzb)
        exact (mul_le_mul hden hqp (abs_nonneg _) (phi_pos _).le).trans_eq (by ring))
    · refine (right_tail_poly_bound hint_s hsBR_pos (by positivity) hs_BR_le ?_).trans (le_nmulUp _ _)
      intro z hz
      obtain ⟨ht, hdA, _⟩ := hBR_dist z hz
      set τ := z - (rA.toReal + 0.4 * u + (wB : ℝ) / S)
      have hτ_nn : 0 ≤ τ := by
        have hnn : (0 : ℝ) ≤ (s_BR : ℝ) / S := by positivity
        dsimp only [τ]; linarith only [hz.out, hs_BR_le, hnn]
      have ht_eq : z - (rA.toReal + 0.4 * u) = τ + (wB : ℝ) / S := by dsimp only [τ]; ring
      rw [hdhB_eq z, abs_w_fac_rew _ _ _ _ (mul_nonneg (wAB_mem_Icc ha hb hMpos h1upos z).1 (phi_pos _).le)]
      have hzrB : BB.c0.toReal + (BB.R : ℝ) / S ≤ z := by
        have := (SN.leB_iff _ _).mp hrB_yBhi; rw [hrB_eq] at this; linarith only [hz.out, this]
      have hden : wAB M 0.2 a b u z * phi (z - b s) ≤
          ((nmulUp (nmulUp M_hi inv1u_hi) (ndivSUp S (expNegDn (Nat.add (nmulUp wB (posPartMag ((rA.sub BB.c0).add twoC_uhi))) ((nmulUp wB wB) / 2 + 1)))) : ℕ) : ℝ) / S * phi τ := by
        have hident : wAB M 0.2 a b u z * phi (z - b s) =
            ((M * (1 + u)⁻¹) * wBB M 0.2 a b u z * den a (z - 0.4 * u)) * (phi (z - b s) / den b z) := by
          rw [← hwAB_eq z]; field_simp [(den_pos hb z).ne']
        rw [hident]
        have h1 : (M * (1 + u)⁻¹) * wBB M 0.2 a b u z * den a (z - 0.4 * u) ≤
            ((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S * phi (z - (rA.toReal + 0.4 * u)) := by
          have hw := wBB_mem_Icc ha hb hMpos h1upos z
          have hd := den_le_phi_right ha (by linarith only [ht] : rA.toReal ≤ z - 0.4 * u) (fun t ht' => hrA_eq ▸ (band_mem_Icc hBA t ht').2)
          have hsub : z - 0.4 * u - rA.toReal = z - (rA.toReal + 0.4 * u) := by ring
          rw [hsub] at hd
          exact mul_le_mul ((mul_le_mul_of_nonneg_left hw.2 (by positivity)).trans (by linarith only [hM_div_u_le])) hd (den_pos ha _).le (by positivity)
        have h2 := phi_div_den_right hBB hs hzrB
        have h3 : z - BB.c0.toReal ≤ (z - (rA.toReal + 0.4 * u)) + (posPartMag ((rA.sub BB.c0).add twoC_uhi) : ℝ) / S := by
          have hd := posPartMag_ge ((rA.sub BB.c0).add twoC_uhi)
          rw [SN.toReal_add, SN.toReal_sub] at hd; linarith only [hd, h2c_uhi]
        have hwB_eq : 2 * ((BB.R : ℝ) / S) = (wB : ℝ) / S := (two_mul_div_S BB.R).symm
        have h4 : Real.exp (2 * ((BB.R : ℝ) / S) * (z - BB.c0.toReal)) ≤
            Real.exp (((wB : ℝ) / S) * ((z - (rA.toReal + 0.4 * u)) + (posPartMag ((rA.sub BB.c0).add twoC_uhi) : ℝ) / S)) := by
          rw [hwB_eq]; exact Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left h3 (by positivity))
        have h5 := mul_le_mul h1 (h2.trans h4) (div_nonneg (phi_pos _).le (den_pos hb z).le) (mul_nonneg (by positivity) (phi_pos _).le)
        have htilt := phi_mul_exp_tilt (z - (rA.toReal + 0.4 * u)) ((wB : ℝ) / S) ((posPartMag ((rA.sub BB.c0).add twoC_uhi) : ℝ) / S)
        have hτ_sub : z - (rA.toReal + 0.4 * u) - (wB : ℝ) / S = τ := by dsimp only [τ]; ring
        rw [hτ_sub] at htilt
        have hexp_arg : ((wB : ℝ) / S) * ((posPartMag ((rA.sub BB.c0).add twoC_uhi) : ℝ) / S) + ((wB : ℝ) / S) ^ 2 / 2 ≤
            ((Nat.add (nmulUp wB (posPartMag ((rA.sub BB.c0).add twoC_uhi))) ((nmulUp wB wB) / 2 + 1) : ℕ) : ℝ) / S := by
          rw [nat_cast_add_div_S]
          have ha1 := le_nmulUp wB (posPartMag ((rA.sub BB.c0).add twoC_uhi))
          have ha2 : ((wB : ℝ) / S) ^ 2 ≤ (nmulUp wB wB : ℝ) / S := by rw [sq]; exact le_nmulUp wB wB
          have ha3 : (nmulUp wB wB : ℝ) / 2 ≤ (((nmulUp wB wB) / 2 + 1 : ℕ) : ℝ) := by
            have hnat : nmulUp wB wB ≤ 2 * (nmulUp wB wB / 2 + 1) := by omega
            have hR : (nmulUp wB wB : ℝ) ≤ 2 * (((nmulUp wB wB / 2 + 1 : ℕ) : ℝ)) := by exact_mod_cast hnat
            linarith only [hR]
          have hS : (0 : ℝ) < S := by unfold S; norm_num
          have ha4 : ((nmulUp wB wB : ℝ) / S) / 2 ≤ (((nmulUp wB wB) / 2 + 1 : ℕ) : ℝ) / S := by
            rw [div_div, mul_comm (S : ℝ) 2, ← div_div]; exact div_le_div_of_nonneg_right ha3 hS.le
          linarith only [ha1, ha2, ha4]
        have hexp_le := le_exp_of_ndivSUp hexp_arg hexpB_pos
        calc _ ≤ (((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S) * (phi (z - (rA.toReal + 0.4 * u)) *
              Real.exp (((wB : ℝ) / S) * ((z - (rA.toReal + 0.4 * u)) + (posPartMag ((rA.sub BB.c0).add twoC_uhi) : ℝ) / S))) := by linarith only [h5]
          _ = (((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S) * (Real.exp (((wB : ℝ) / S) * ((posPartMag ((rA.sub BB.c0).add twoC_uhi) : ℝ) / S) + ((wB : ℝ) / S) ^ 2 / 2) * phi τ) := by rw [htilt]
          _ ≤ ((((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S) * ((ndivSUp S (expNegDn _) : ℝ) / S)) * phi τ := by
              have h6 := mul_le_mul_of_nonneg_right hexp_le (phi_pos τ).le
              have h7 := mul_le_mul_of_nonneg_left h6 (show (0 : ℝ) ≤ ((nmulUp M_hi inv1u_hi : ℕ) : ℝ) / S by positivity)
              linarith only [h7]
          _ ≤ _ := mul_le_mul_of_nonneg_right (le_nmulUp _ _) (phi_pos τ).le
      have hfac_τ : |0.4 * (1 - varSolo a (z - 0.4 * u)) +
          wBB M 0.2 a b u z * (solo b z - 0.4 * u - solo a (z - 0.4 * u)) *
            ((1 + u)⁻¹ - 0.4 * (z - 0.4 * u - solo a (z - 0.4 * u)))| ≤
          ((Nat.add (Nat.add (nmulUp twoC_mag (Nat.add S varA_max))
            (nmulUp gap_max (Nat.add inv1u_hi (nmulUp twoC_mag wA))))
            (nmulUp (nmulUp gap_max twoC_mag) wB) : ℕ) : ℝ) / S + ((nmulUp gap_max twoC_mag : ℕ) : ℝ) / S * τ := by
        have h1 := hdhB_fac_le z (z - (rA.toReal + 0.4 * u)) wA ht hdA
        rw [ht_eq] at h1; rw [nat_cast_add_div_S]
        linarith only [h1, le_nmulUp (nmulUp gap_max twoC_mag) wB]
      have hzb_τ : |z - b s| ≤ τ + ((Nat.add (Nat.add (rA.sub lB).mag (Nat.add c_2c_u wB)) wB : ℕ) : ℝ) / S := by
        have h1 : |z - b s| ≤ |z - (rA.toReal + 0.4 * u)| + |rA.toReal - lB.toReal| + |0.4 * u| + |lB.toReal - b s| := by
          have : z - b s = (z - (rA.toReal + 0.4 * u)) + (rA.toReal - lB.toReal) + 0.4 * u + (lB.toReal - b s) := by ring
          rw [this]
          have a1 := abs_add_le ((z - (rA.toReal + 0.4 * u)) + (rA.toReal - lB.toReal) + 0.4 * u) (lB.toReal - b s)
          have a2 := abs_add_le ((z - (rA.toReal + 0.4 * u)) + (rA.toReal - lB.toReal)) (0.4 * u)
          have a3 := abs_add_le (z - (rA.toReal + 0.4 * u)) (rA.toReal - lB.toReal)
          linarith only [a1, a2, a3]
        have h2 : |lB.toReal - b s| ≤ (wB : ℝ) / S := by
          rw [abs_le, two_mul_div_S]; constructor <;> linarith only [hbs.1, hbs.2, hlB_eq]
        rw [abs_of_nonneg ht, ht_eq, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 0.4)] at h1
        rw [nat_cast_add_div_S, nat_cast_add_div_S, nat_cast_add_div_S]
        linarith only [h1, h2, abs_sub_le_mag (x := rA) (y := lB), h2cu_le]
      have hqp := hquad_prod hτ_nn hfac_τ (hbrB_le z τ _ hτ_nn hzb_τ)
      exact (mul_le_mul hden hqp (abs_nonneg _) (mul_nonneg (by positivity) (phi_pos _).le)).trans_eq (by ring)

end Witsenhausen.Anchor.Discharge.CalLinksCheck


import AnchorSigned
import Discharge.Fix
import Discharge.Series

/-! Stage A `cross` lower bounds:
  * `CenterCells.floor.apart`
  * `CenterCells.incident.next`
  * `CenterCells.pairs.away`
  * `CenterCells.floor.long`

Substituting `z = u + d/2` and folding `u < 0` onto `u > 0` expresses `cross d p q` as
`phi 0 * (d^2 * exp (-d^2/8)) * (p * q) * ∫_{u>0} exp (-u^2/2) * (2(p+q) / ψ(cosh (d u/2)))`,
where `ψ(t) = (p - q)^2 / t + 4 p q t` is convex on `(0, ∞)` and `d^2 * exp (-d^2/8)` is
unimodal with a single peak at `√8`. On `[0, 1]`, `exp (-u^2/2)` is concave (trapezoid lower
bound); on `[1, ∞)`, it is convex (midpoint lower bound). This gives a pure-`ℕ` 40-bit
fixed-point box checker (`crossBoxDn`) that clears `floor.apart` (4 boxes), `incident.next`
(4 boxes), `pairs.away` (12 boxes via symmetry + single-term dominance on `[355/256, 123/32]`),
and `floor.long` on `[1.98, 4.5]` (6 boxes).

On `[4.5, ∞)`, `d ↦ d^2 * exp (-d^2/8) / cosh (d u/2)` is pointwise convex for every `u ≥ 0`,
so the tangent at `d₀ = 5436736 / 2^20 ≈ 5.1848755` reduces `floor.long` on `[4.5, ∞)` to a
single global quadratic minimum, evaluated by Simpson's rule (640 cells) for `cross d₀ 1 1`
and the trapezoid rule (2560 cells) for its `d`-derivative. -/

namespace Witsenhausen.Anchor.Discharge.CrossBounds

open MeasureTheory ProbabilityTheory Real Set Filter Topology Fix

noncomputable section

/-! ### Section 1: Exact folded formula and symmetry for `cross` -/

private theorem cosh_pos_all (x : ℝ) : 0 < cosh x := by
    rw [Real.cosh_eq]; positivity

private theorem folded_integrand_eq (d p q u : ℝ) (hp : 0 < p) (hq : 0 < q) :
        phi (u + d / 2) * inward p (q * tilt d (u + d / 2)) d +
        phi (-u + d / 2) * inward p (q * tilt d (-u + d / 2)) d =
        phi 0 * (d ^ 2 * exp (-(d ^ 2 / 8))) * (p * q) *
            (exp (-(u ^ 2 / 2)) *
                (2 * (p + q) / ((p - q) ^ 2 / cosh (d * u / 2) + 4 * p * q * cosh (d * u / 2)))) := by
    set E := exp (d * u / 2)
    have hE : 0 < E := exp_pos _
    have hEinv : exp (-(d * u / 2)) = E⁻¹ := exp_neg _
    have hE2 : exp (d * u) = E ^ 2 := by
        rw [show d * u = d * u / 2 + d * u / 2 by ring, exp_add, sq]
    have hEm2 : exp (-(d * u)) = (E ^ 2)⁻¹ := by rw [exp_neg, hE2]
    have hcosh : cosh (d * u / 2) = (E + E⁻¹) / 2 := by rw [Real.cosh_eq, hEinv]
    have hphi1 : phi (u + d / 2) = phi 0 * exp (-(d ^ 2 / 8)) * exp (-(u ^ 2 / 2)) * E⁻¹ := by
        rw [phi_exp, ← hEinv]
        simp only [mul_assoc, ← exp_add]
        congr 2; ring
    have hphi2 : phi (-u + d / 2) = phi 0 * exp (-(d ^ 2 / 8)) * exp (-(u ^ 2 / 2)) * E := by
        rw [phi_exp, show E = exp (d * u / 2) from rfl]
        simp only [mul_assoc, ← exp_add]
        congr 2; ring
    have ht1 : tilt d (u + d / 2) = E ^ 2 := by
        unfold tilt; rw [show d * (u + d / 2) - d ^ 2 / 2 = d * u by ring, hE2]
    have ht2 : tilt d (-u + d / 2) = (E ^ 2)⁻¹ := by
        unfold tilt; rw [show d * (-u + d / 2) - d ^ 2 / 2 = -(d * u) by ring, hEm2]
    rw [hphi1, hphi2, ht1, ht2]
    unfold inward
    rw [hcosh]
    have h1 : 0 < p + q * E ^ 2 := by positivity
    have h2 : 0 < p + q * (E ^ 2)⁻¹ := by positivity
    have h3 : 0 < E + E⁻¹ := by positivity
    have h4 : 0 < (p - q) ^ 2 / ((E + E⁻¹) / 2) + 4 * p * q * ((E + E⁻¹) / 2) := by positivity
    field_simp
    ring

private theorem cross_integrable_shift (d p q : ℝ) (hp : 0 < p) (hq : 0 < q) :
        Integrable (fun u => phi (u + d / 2) * inward p (q * tilt d (u + d / 2)) d) := by
    have h0 : Integrable (fun z => phi z * inward p (q * tilt d z) d) := by
        refine (phi_integrable.const_mul (p * d ^ 2)).mono'
            (Measurable.aestronglyMeasurable (by unfold phi inward tilt; fun_prop)) ?_
        filter_upwards with z
        have ht : 0 < tilt d z := exp_pos _
        have h1 : 0 ≤ inward p (q * tilt d z) d := by unfold inward; positivity
        have h2 : inward p (q * tilt d z) d ≤ p * d ^ 2 := by
            unfold inward
            rw [div_le_iff₀ (by positivity)]
            have hpd : 0 ≤ p * p * d ^ 2 := by positivity
            linarith
        rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (phi_pos z).le h1)]
        have := mul_le_mul_of_nonneg_left h2 (phi_pos z).le
        linarith
    exact h0.comp_add_right (d / 2)

private theorem cross_eq_folded (d p q : ℝ) (hp : 0 < p) (hq : 0 < q) :
        cross d p q =
        phi 0 * (d ^ 2 * exp (-(d ^ 2 / 8))) * (p * q) *
            ∫ u in Ioi (0 : ℝ), exp (-(u ^ 2 / 2)) *
                (2 * (p + q) / ((p - q) ^ 2 / cosh (d * u / 2) + 4 * p * q * cosh (d * u / 2))) := by
    unfold cross
    rw [integral_gaussianReal_eq_integral_smul (by norm_num)]
    have e1 : (fun z => gaussianPDFReal 0 1 z • inward p (q * tilt d z) d) =
            fun z => phi z * inward p (q * tilt d z) d := by
        funext z; rfl
    rw [e1, ← MeasureTheory.integral_add_right_eq_self _ (d / 2)]
    set F : ℝ → ℝ := fun u => phi (u + d / 2) * inward p (q * tilt d (u + d / 2)) d
    have hF : Integrable F := cross_integrable_shift d p q hp hq
    have hsplit : ∫ u, F u = (∫ u in Iic (0 : ℝ), F u) + ∫ u in Ioi (0 : ℝ), F u := by
        have h := integral_add_compl (s := Iic (0 : ℝ)) measurableSet_Iic hF
        rw [compl_Iic] at h
        exact h.symm
    have hfold : ∫ u in Iic (0 : ℝ), F u = ∫ u in Ioi (0 : ℝ), F (-u) := by
        rw [integral_Iic_eq_integral_Iio]
        have hmp := (Measure.measurePreserving_neg (volume : Measure ℝ)).setIntegral_preimage_emb
            (MeasurableEquiv.neg ℝ).measurableEmbedding F (Iio (0 : ℝ))
        have hpre : (fun x : ℝ => -x) ⁻¹' Iio (0 : ℝ) = Ioi (0 : ℝ) := by
            ext x; simp
        change ∫ x in (fun x : ℝ => -x) ⁻¹' Iio (0 : ℝ), F (-x) = ∫ x in Iio (0 : ℝ), F x at hmp
        rw [hpre] at hmp
        exact hmp.symm
    have hFn : IntegrableOn (fun u => F (-u)) (Ioi (0 : ℝ)) :=
        (hF.comp_neg).integrableOn
    rw [hsplit, hfold, add_comm, ← integral_add hF.integrableOn hFn, ← integral_const_mul]
    refine setIntegral_congr_fun measurableSet_Ioi fun u _ => ?_
    simpa only [F, mul_assoc] using folded_integrand_eq d p q u hp hq

theorem cross_symm (d p q : ℝ) (hp : 0 < p) (hq : 0 < q) : cross d p q = cross d q p := by
    rw [cross_eq_folded d p q hp hq, cross_eq_folded d q p hq hp]
    congr 1
    · ring
    · refine setIntegral_congr_fun measurableSet_Ioi fun u _ => ?_
      congr 1
      have h1 : (p - q) ^ 2 = (q - p) ^ 2 := by ring
      have h2 : 4 * p * q = 4 * q * p := by ring
      rw [h1, h2, add_comm p q]

theorem cross_zero_left (d q : ℝ) : cross d 0 q = 0 := by
    simp [cross, inward]

theorem cross_zero_right (d p : ℝ) : cross d p 0 = 0 := by
    simp [cross, inward]

theorem cross_one_one (d : ℝ) :
        cross d 1 1 =
        phi 0 * (d ^ 2 * exp (-(d ^ 2 / 8))) *
            ∫ u in Ioi (0 : ℝ), exp (-(u ^ 2 / 2)) / cosh (d * u / 2) := by
    rw [cross_eq_folded d 1 1 one_pos one_pos]
    simp only [mul_one, sub_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
        zero_div, zero_add]
    congr 1
    refine setIntegral_congr_fun measurableSet_Ioi fun u _ => ?_
    have hc : 0 < cosh (d * u / 2) := cosh_pos_all _
    field_simp
    ring

/-! ### Section 2: Pure-`ℕ` fixed-point primitives and soundness -/

def PL0 : ℕ := 438641676112
def PU0 : ℕ := 438641676113

theorem PL0_le : val (PL0 : ℤ) ≤ phi 0 := by
    unfold val PL0; linarith [phi_zero_gt16]

theorem le_PU0 : phi 0 ≤ val (PU0 : ℤ) := by
    unfold val PU0; linarith [phi_zero_lt16]

def nmulDn (a b : ℕ) : ℕ := Nat.div (Nat.mul a b) N1
def nmulUp (a b : ℕ) : ℕ := cdiv (Nat.mul a b) N1
def ndivDn (a b : ℕ) : ℕ := Nat.div (Nat.mul a N1) b
def ndivUp (a b : ℕ) : ℕ := cdiv (Nat.mul a N1) b

def nexpNegDn (a : ℕ) : ℕ := Nat.div (Nat.mul N1 N1) (nexpPosUp a)
def nexpNegUp (a : ℕ) : ℕ := cdiv (Nat.mul N1 N1) (max 1 (nexpPosDn a))

def ncoshDn (a : ℕ) : ℕ := Nat.div (Nat.add (nexpPosDn a) (nexpNegDn a)) 2
def ncoshUp (a : ℕ) : ℕ := cdiv (Nat.add (nexpPosUp a) (nexpNegUp a)) 2

def nsinhDn (a : ℕ) : ℕ := Nat.div (Nat.sub (nexpPosDn a) (nexpNegUp a)) 2
def nsinhUp (a : ℕ) : ℕ := cdiv (Nat.sub (nexpPosUp a) (nexpNegDn a)) 2

theorem val_nat_nonneg (a : ℕ) : 0 ≤ val (a : ℤ) := val_nonneg (Int.natCast_nonneg a)

theorem nmulDn_le (a b : ℕ) : val (nmulDn a b : ℤ) ≤ val (a : ℤ) * val (b : ℤ) := by
    have h : ((nmulDn a b : ℕ) : ℤ) = mulDn a b := by
        show (((a * b) / N1 : ℕ) : ℤ) = _
        unfold mulDn; rw [one_cast, Int.natCast_div]; push_cast; rfl
    rw [h]; exact mulDn_le a b

theorem le_nmulUp (a b : ℕ) : val (a : ℤ) * val (b : ℤ) ≤ val (nmulUp a b : ℤ) := by
    have h : ((nmulUp a b : ℕ) : ℤ) = mulUp a b := by
        show ((cdiv (a * b) N1 : ℕ) : ℤ) = _
        unfold mulUp; rw [← cdiv_cast _ (by norm_num [N1]), one_cast]; push_cast; rfl
    rw [h]; exact le_mulUp a b

theorem ndivDn_le (a : ℕ) {b : ℕ} (hb : 0 < b) :
        val (ndivDn a b : ℤ) ≤ val (a : ℤ) / val (b : ℤ) := by
    have h : ((ndivDn a b : ℕ) : ℤ) = divDn a b := by
        show (((a * N1) / b : ℕ) : ℤ) = _
        unfold divDn; rw [one_cast, Int.natCast_div]; push_cast; rfl
    rw [h]; exact divDn_le a (by exact_mod_cast hb)

theorem le_ndivUp (a : ℕ) {b : ℕ} (hb : 0 < b) :
        val (a : ℤ) / val (b : ℤ) ≤ val (ndivUp a b : ℤ) := by
    have h : ((ndivUp a b : ℕ) : ℤ) = divUp a b := by
        show ((cdiv (a * N1) b : ℕ) : ℤ) = _
        unfold divUp; rw [← cdiv_cast _ hb, one_cast]; push_cast; rfl
    rw [h]; exact le_divUp a (by exact_mod_cast hb)

theorem nexpPosDn_le (a : ℕ) : val (nexpPosDn a : ℤ) ≤ exp (val (a : ℤ)) := by
    rw [nexpPosDn_cast]; exact expPosDn_le (Int.natCast_nonneg a)

theorem le_nexpPosUp (a : ℕ) : exp (val (a : ℤ)) ≤ val (nexpPosUp a : ℤ) := by
    rw [nexpPosUp_cast]; exact le_expPosUp (Int.natCast_nonneg a)

theorem nexpPosUp_pos (a : ℕ) : 0 < nexpPosUp a := by
    have h := (exp_pos (val (a : ℤ))).trans_le (le_nexpPosUp a)
    exact_mod_cast pos_of_val h

theorem nexpNegDn_le (a : ℕ) : val (nexpNegDn a : ℤ) ≤ exp (-val (a : ℤ)) := by
    have hp := nexpPosUp_pos a
    have h : val (nexpNegDn a : ℤ) ≤ val (N1 : ℤ) / val (nexpPosUp a : ℤ) := ndivDn_le N1 hp
    refine h.trans ?_
    have h1 : val (N1 : ℤ) = 1 := by rw [← one_cast, val_one]
    rw [h1, div_le_iff₀ (val_pos (by exact_mod_cast hp))]
    calc (1 : ℝ) = exp (-val (a : ℤ)) * exp (val (a : ℤ)) := by rw [← exp_add]; simp
        _ ≤ exp (-val (a : ℤ)) * val (nexpPosUp a : ℤ) := by
            gcongr; exact le_nexpPosUp a

theorem le_nexpNegUp (a : ℕ) : exp (-val (a : ℤ)) ≤ val (nexpNegUp a : ℤ) := by
    have hp : 0 < max 1 (nexpPosDn a) := lt_max_of_lt_left Nat.one_pos
    have h := le_ndivUp N1 hp
    have h1 : val (N1 : ℤ) = 1 := by rw [← one_cast, val_one]
    refine le_trans ?_ h
    rw [h1, le_div_iff₀ (val_pos (by exact_mod_cast hp))]
    have hm : val ((max 1 (nexpPosDn a) : ℕ) : ℤ) ≤ exp (val (a : ℤ)) := by
        rcases le_total 1 (nexpPosDn a) with c | c
        · rw [max_eq_right c]; exact nexpPosDn_le a
        · rw [max_eq_left c]
          calc val (1 : ℤ) ≤ 1 := by unfold val; norm_num
              _ ≤ exp (val (a : ℤ)) := one_le_exp (val_nat_nonneg a)
    calc exp (-val (a : ℤ)) * val ((max 1 (nexpPosDn a) : ℕ) : ℤ)
            ≤ exp (-val (a : ℤ)) * exp (val (a : ℤ)) := by gcongr
        _ = 1 := by rw [← exp_add]; simp

theorem ncoshDn_le (a : ℕ) : val (ncoshDn a : ℤ) ≤ cosh (val (a : ℤ)) := by
    have h : val (ncoshDn a : ℤ) ≤ val ((nexpPosDn a + nexpNegDn a : ℕ) : ℤ) / 2 := by
        show val (((nexpPosDn a + nexpNegDn a) / 2 : ℕ) : ℤ) ≤ _
        rw [Int.natCast_div]
        exact val_ediv_le _ (by norm_num)
    refine h.trans ?_
    rw [Nat.cast_add, val_add, Real.cosh_eq]
    linarith [nexpPosDn_le a, nexpNegDn_le a]

theorem le_ncoshUp (a : ℕ) : cosh (val (a : ℤ)) ≤ val (ncoshUp a : ℤ) := by
    have h : val ((nexpPosUp a + nexpNegUp a : ℕ) : ℤ) / 2 ≤ val (ncoshUp a : ℤ) := by
        show _ ≤ val ((cdiv (nexpPosUp a + nexpNegUp a) 2 : ℕ) : ℤ)
        rw [← cdiv_cast _ (by norm_num)]
        exact le_val_ediv_up _ (by norm_num)
    refine le_trans ?_ h
    rw [Nat.cast_add, val_add, Real.cosh_eq]
    linarith [le_nexpPosUp a, le_nexpNegUp a]

theorem ncoshUp_pos (a : ℕ) : 0 < ncoshUp a := by
    exact_mod_cast pos_of_val ((cosh_pos_all _).trans_le (le_ncoshUp a))

theorem nsinhDn_le (a : ℕ) : val (nsinhDn a : ℤ) ≤ sinh (val (a : ℤ)) := by
    rcases le_total (nexpPosDn a) (nexpNegUp a) with h | h
    · have : nsinhDn a = 0 := by unfold nsinhDn; simp [Nat.sub_eq_zero_of_le h]
      rw [this, Nat.cast_zero]
      have h0 : val (0 : ℤ) = 0 := by unfold val; norm_num
      rw [h0]
      exact Real.sinh_nonneg_iff.mpr (val_nat_nonneg a)
    · have h1 : val (nsinhDn a : ℤ) ≤ val ((nexpPosDn a - nexpNegUp a : ℕ) : ℤ) / 2 := by
          show val (((nexpPosDn a - nexpNegUp a) / 2 : ℕ) : ℤ) ≤ _
          rw [Int.natCast_div]
          exact val_ediv_le _ (by norm_num)
      refine h1.trans ?_
      rw [Nat.cast_sub h, val_sub, Real.sinh_eq]
      linarith [nexpPosDn_le a, le_nexpNegUp a]

theorem le_nsinhUp (a : ℕ) : sinh (val (a : ℤ)) ≤ val (nsinhUp a : ℤ) := by
    have hge : nexpNegDn a ≤ nexpPosUp a := by
        have h1 : val (nexpNegDn a : ℤ) ≤ val (nexpPosUp a : ℤ) :=
            (nexpNegDn_le a).trans ((exp_le_exp.mpr (by linarith [val_nat_nonneg a])).trans (le_nexpPosUp a))
        unfold val at h1
        have h2 : (nexpNegDn a : ℝ) ≤ nexpPosUp a := by push_cast at h1; linarith
        exact_mod_cast h2
    have h1 : val ((nexpPosUp a - nexpNegDn a : ℕ) : ℤ) / 2 ≤ val (nsinhUp a : ℤ) := by
        show _ ≤ val ((cdiv (nexpPosUp a - nexpNegDn a) 2 : ℕ) : ℤ)
        rw [← cdiv_cast _ (by norm_num)]
        exact le_val_ediv_up _ (by norm_num)
    refine le_trans ?_ h1
    rw [Nat.cast_sub hge, val_sub, Real.sinh_eq]
    linarith [le_nexpPosUp a, nexpNegDn_le a]

theorem val_cdiv_ge (x : ℕ) {d : ℕ} (hd : 0 < d) :
        (x : ℝ) / (d : ℝ) ≤ (cdiv x d : ℝ) := by
    have h := le_ediv_up (x : ℤ) (d := (d : ℤ)) (by exact_mod_cast hd)
    rw [cdiv_cast x hd] at h
    push_cast at h; exact h

theorem val_ndiv_le (x : ℕ) {d : ℕ} (hd : 0 < d) :
        ((x / d : ℕ) : ℝ) ≤ (x : ℝ) / (d : ℝ) := by
    have h := ediv_le (x : ℤ) (d := (d : ℤ)) (by exact_mod_cast hd)
    rw [← Int.natCast_div] at h
    push_cast at h; exact h

/-! ### Section 3: Pure-`ℕ` box checker for `cross` -/

private theorem g_unimodal {d0 d d1 : ℝ} (h0 : 0 ≤ d0) (hl : d0 ≤ d) (hr : d ≤ d1) :
        min (d0 ^ 2 * exp (-(d0 ^ 2 / 8))) (d1 ^ 2 * exp (-(d1 ^ 2 / 8))) ≤
            d ^ 2 * exp (-(d ^ 2 / 8)) := by
    have hderiv : ∀ x : ℝ, HasDerivAt (fun x => x ^ 2 * exp (-(x ^ 2 / 8)))
            (x * (2 - x ^ 2 / 4) * exp (-(x ^ 2 / 8))) x := fun x =>
        ((hasDerivAt_pow 2 x).mul (((hasDerivAt_pow 2 x).div_const 8).neg.exp)).congr_deriv
            (by norm_num; ring)
    rcases le_total (d ^ 2) 8 with hd | hd
    · refine (min_le_left _ _).trans ?_
      exact le_of_deriv_Icc hl (fun x _ _ => hderiv x) (fun x hx1 hx2 => by
          have hx0 : 0 ≤ x := h0.trans hx1
          have hsq : x ^ 2 ≤ 8 := (sq_le_sq' (by linarith) hx2).trans hd
          exact mul_nonneg (mul_nonneg hx0 (by linarith)) (exp_pos _).le)
    · refine (min_le_right _ _).trans ?_
      have hneg := le_of_deriv_Icc hr (fun x _ _ => (hderiv x).neg) (fun x hx1 _ => by
          have hx0 : 0 ≤ x := (h0.trans hl).trans hx1
          have hsq : 8 ≤ x ^ 2 := hd.trans (sq_le_sq' (by linarith) hx1)
          have hpos : 0 ≤ x * (x ^ 2 / 4 - 2) * exp (-(x ^ 2 / 8)) :=
              mul_nonneg (mul_nonneg hx0 (by linarith)) (exp_pos _).le
          linarith)
      change -(d ^ 2 * exp (-(d ^ 2 / 8))) ≤ -(d1 ^ 2 * exp (-(d1 ^ 2 / 8))) at hneg
      linarith

private theorem psi_max_ends {A B t0 t t1 : ℝ} (hA : 0 ≤ A) (_hB : 0 ≤ B)
        (ht0 : 0 < t0) (hl : t0 ≤ t) (hr : t ≤ t1) :
        A / t + B * t ≤ max (A / t0 + B * t0) (A / t1 + B * t1) := by
    have ht : 0 < t := ht0.trans_le hl
    have ht1 : 0 < t1 := ht.trans_le hr
    rcases le_total (B * t * t0) A with h | h
    · refine le_trans ?_ (le_max_left _ _)
      have hsub : A / t0 + B * t0 - (A / t + B * t) = (t - t0) * (A - B * t * t0) / (t * t0) := by
          field_simp; ring
      have : 0 ≤ (t - t0) * (A - B * t * t0) / (t * t0) :=
          div_nonneg (mul_nonneg (by linarith) (by linarith)) (by positivity)
      linarith
    · refine le_trans ?_ (le_max_right _ _)
      have h2 : A ≤ B * t * t1 := h.trans (by nlinarith)
      have hsub : A / t1 + B * t1 - (A / t + B * t) = (t1 - t) * (B * t * t1 - A) / (t * t1) := by
          field_simp; ring
      have : 0 ≤ (t1 - t) * (B * t * t1 - A) / (t * t1) :=
          div_nonneg (mul_nonneg (by linarith) (by linarith)) (by positivity)
      linarith

private theorem exp_half_sq_deriv1 (u : ℝ) :
        HasDerivAt (fun x => exp (-(x ^ 2 / 2))) (-u * exp (-(u ^ 2 / 2))) u :=
    (((hasDerivAt_pow 2 u).div_const 2).neg.exp).congr_deriv (by norm_num; ring)

private theorem exp_half_sq_deriv2 (u : ℝ) :
        HasDerivAt (fun x => -x * exp (-(x ^ 2 / 2))) ((u ^ 2 - 1) * exp (-(u ^ 2 / 2))) u :=
    (((hasDerivAt_id u).neg).mul (exp_half_sq_deriv1 u)).congr_deriv (by simp only [Pi.neg_apply, id_eq]; ring)

private theorem exp_half_sq_chord_le {a b u : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1)
        (hu1 : a ≤ u) (hu2 : u ≤ b) :
        exp (-(a ^ 2 / 2)) + (exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2))) * (u - a) / (b - a) ≤
            exp (-(u ^ 2 / 2)) := by
    rcases eq_or_lt_of_le hu1 with h1 | hau
    · subst h1; simp
    rcases eq_or_lt_of_le hu2 with h2 | hub
    · rw [h2]
      have hba : b - a ≠ 0 := by linarith
      rw [mul_div_cancel_right₀ _ hba]; linarith
    have hanti : AntitoneOn (fun x => -x * exp (-(x ^ 2 / 2))) (Icc a b) := by
        apply antitoneOn_of_deriv_nonpos (convex_Icc a b)
        · exact (by fun_prop : Continuous fun x => -x * exp (-(x ^ 2 / 2))).continuousOn
        · intro x _; exact (exp_half_sq_deriv2 x).differentiableAt.differentiableWithinAt
        · intro x hx
          rw [(exp_half_sq_deriv2 x).deriv]
          have hx1 : 0 ≤ x := ha.trans (interior_subset hx).1
          have hx2 : x ≤ 1 := (interior_subset hx).2.trans hb
          have : x ^ 2 - 1 ≤ 0 := by nlinarith
          exact mul_nonpos_of_nonpos_of_nonneg this (exp_pos _).le
    obtain ⟨c1, hc1, hslope1⟩ := exists_hasDerivAt_eq_slope (fun x => exp (-(x ^ 2 / 2)))
        (fun x => -x * exp (-(x ^ 2 / 2))) hau
        (by fun_prop : Continuous fun x => exp (-(x ^ 2 / 2))).continuousOn
        (fun x _ => exp_half_sq_deriv1 x)
    obtain ⟨c2, hc2, hslope2⟩ := exists_hasDerivAt_eq_slope (fun x => exp (-(x ^ 2 / 2)))
        (fun x => -x * exp (-(x ^ 2 / 2))) hub
        (by fun_prop : Continuous fun x => exp (-(x ^ 2 / 2))).continuousOn
        (fun x _ => exp_half_sq_deriv1 x)
    have hc1_mem : c1 ∈ Icc a b := ⟨hc1.1.le, hc1.2.le.trans hub.le⟩
    have hc2_mem : c2 ∈ Icc a b := ⟨hau.le.trans hc2.1.le, hc2.2.le⟩
    have hge := hanti hc1_mem hc2_mem (hc1.2.trans hc2.1).le
    dsimp only at hge
    rw [hslope1, hslope2] at hge
    have h1 : 0 < u - a := sub_pos.mpr hau
    have h2 : 0 < b - u := sub_pos.mpr hub
    have h3 : 0 < b - a := by linarith
    have hcross : (exp (-(b ^ 2 / 2)) - exp (-(u ^ 2 / 2))) * (u - a) ≤
            (exp (-(u ^ 2 / 2)) - exp (-(a ^ 2 / 2))) * (b - u) := by
        rw [div_le_div_iff₀ h2 h1] at hge; exact hge
    rw [add_comm, ← le_sub_iff_add_le, div_le_iff₀ h3]
    nlinarith

private theorem integral_exp_half_sq_concave {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1) :
        (b - a) / 2 * (exp (-(a ^ 2 / 2)) + exp (-(b ^ 2 / 2))) ≤
            ∫ u in a..b, exp (-(u ^ 2 / 2)) := by
    rcases eq_or_lt_of_le hab with rfl | hlt
    · simp
    let L : ℝ → ℝ := fun u =>
        exp (-(a ^ 2 / 2)) + (exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2))) * (u - a) / (b - a)
    have hL : ∫ u in a..b, L u = (b - a) / 2 * (exp (-(a ^ 2 / 2)) + exp (-(b ^ 2 / 2))) := by
        have hd : ∀ u ∈ uIcc a b, HasDerivAt
                (fun x => exp (-(a ^ 2 / 2)) * (x - a) +
                    (exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2))) * (x - a) ^ 2 / (2 * (b - a)))
                (L u) u := fun u _ => by
            have h1 := ((hasDerivAt_id u).sub_const a).const_mul (exp (-(a ^ 2 / 2)))
            have h2 := ((((hasDerivAt_id u).sub_const a).pow 2).const_mul
                (exp (-(b ^ 2 / 2)) - exp (-(a ^ 2 / 2)))).div_const (2 * (b - a))
            refine (h1.add h2).congr_deriv ?_
            unfold L; simp only [id_eq]; norm_num
            have hba : b - a ≠ 0 := by linarith
            field_simp
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd
            ((by fun_prop : Continuous L).intervalIntegrable a b)]
        field_simp [show b - a ≠ 0 by linarith]; ring
    rw [← hL]
    exact intervalIntegral.integral_mono_on hab
        ((by fun_prop : Continuous L).intervalIntegrable a b)
        ((by fun_prop : Continuous fun x => exp (-(x ^ 2 / 2))).intervalIntegrable a b)
        fun u hu => exp_half_sq_chord_le ha hb hu.1 hu.2

private theorem exp_half_sq_tangent_le {m u : ℝ} (hm : 1 ≤ m) (hu : 1 ≤ u) :
        exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (u - m) ≤ exp (-(u ^ 2 / 2)) := by
    have hmono : MonotoneOn (fun x => -x * exp (-(x ^ 2 / 2))) (Ici 1) := by
        apply monotoneOn_of_deriv_nonneg (convex_Ici 1)
        · exact (by fun_prop : Continuous fun x => -x * exp (-(x ^ 2 / 2))).continuousOn
        · intro x _; exact (exp_half_sq_deriv2 x).differentiableAt.differentiableWithinAt
        · intro x hx
          rw [(exp_half_sq_deriv2 x).deriv]
          have hx1 : 1 ≤ x := interior_subset hx
          exact mul_nonneg (by nlinarith) (exp_pos _).le
    have hderiv : ∀ x : ℝ, HasDerivAt
            (fun x => exp (-(x ^ 2 / 2)) - (exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (x - m)))
            ((-x * exp (-(x ^ 2 / 2))) - (-m * exp (-(m ^ 2 / 2)))) x := fun x => by
        have h1 := exp_half_sq_deriv1 x
        have h2 := (((hasDerivAt_id x).sub_const m).const_mul (-m * exp (-(m ^ 2 / 2)))).const_add
            (exp (-(m ^ 2 / 2)))
        exact (h1.sub h2).congr_deriv (by ring)
    rcases le_total m u with h | h
    · have h0 := le_of_deriv_Icc h (fun x _ _ => hderiv x) (fun x hx1 _ => by
          have := hmono hm (hm.trans hx1) hx1; linarith)
      simp only [sub_self, mul_zero, add_zero] at h0
      linarith
    · have h0 := le_of_deriv_Icc h (fun x _ _ => (hderiv x).neg) (fun x hx1 hx2 => by
          have := hmono (hu.trans hx1) hm hx2
          linarith)
      change -(exp (-(u ^ 2 / 2)) - (exp (-(m ^ 2 / 2)) + -m * exp (-(m ^ 2 / 2)) * (u - m))) ≤
          -(exp (-(m ^ 2 / 2)) - (exp (-(m ^ 2 / 2)) + -m * exp (-(m ^ 2 / 2)) * (m - m))) at h0
      simp only [sub_self, mul_zero, add_zero] at h0
      linarith

private theorem integral_exp_half_sq_convex {a b : ℝ} (ha : 1 ≤ a) (hab : a ≤ b) :
        (b - a) * exp (-(((a + b) / 2) ^ 2 / 2)) ≤ ∫ u in a..b, exp (-(u ^ 2 / 2)) := by
    set m := (a + b) / 2
    have hm : 1 ≤ m := by unfold m; linarith
    let T : ℝ → ℝ := fun u => exp (-(m ^ 2 / 2)) + (-m * exp (-(m ^ 2 / 2))) * (u - m)
    have hT : ∫ u in a..b, T u = (b - a) * exp (-(m ^ 2 / 2)) := by
        have hd : ∀ u ∈ uIcc a b, HasDerivAt
                (fun x => exp (-(m ^ 2 / 2)) * x + (-m * exp (-(m ^ 2 / 2))) * (x - m) ^ 2 / 2)
                (T u) u := fun u _ => by
            have h1 := (hasDerivAt_id u).const_mul (exp (-(m ^ 2 / 2)))
            have h2 := ((((hasDerivAt_id u).sub_const m).pow 2).const_mul
                (-m * exp (-(m ^ 2 / 2)))).div_const 2
            refine (h1.add h2).congr_deriv ?_
            unfold T; simp only [id_eq]; norm_num; ring
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd
            ((by fun_prop : Continuous T).intervalIntegrable a b)]
        unfold m; ring
    rw [← hT]
    exact intervalIntegral.integral_mono_on hab
        ((by fun_prop : Continuous T).intervalIntegrable a b)
        ((by fun_prop : Continuous fun x => exp (-(x ^ 2 / 2))).intervalIntegrable a b)
        fun u hu => exp_half_sq_tangent_le hm (ha.trans hu.1)

/-- One cell contribution in `crossBoxDn`, pure `ℕ` at scale `2^40`. -/
def crossCellDn (d0 d1 pq_fix diff2_fix num_fix m_pow k : ℕ) : ℕ :=
    let u_one := Nat.shiftLeft 1 m_pow
    let mass_dn :=
        if Nat.ble (Nat.add k 1) u_one then
            let s1 := Nat.sub 39 (Nat.mul 2 m_pow)
            let ea := nexpNegDn (Nat.shiftLeft (Nat.mul k k) s1)
            let eb := nexpNegDn (Nat.shiftLeft (Nat.mul (Nat.add k 1) (Nat.add k 1)) s1)
            Nat.shiftRight (Nat.add ea eb) (Nat.add m_pow 1)
        else
            let s2 := Nat.sub 37 (Nat.mul 2 m_pow)
            let t := Nat.add (Nat.mul 2 k) 1
            let em := nexpNegDn (Nat.shiftLeft (Nat.mul t t) s2)
            Nat.shiftRight em m_pow
    let sx := Nat.sub 31 m_pow
    let x0 := Nat.shiftLeft (Nat.mul d0 k) sx
    let x1 := Nat.shiftLeft (Nat.mul d1 (Nat.add k 1)) sx
    let t0_dn := max 1 (ncoshDn x0)
    let t0_up := ncoshUp x0
    let t1_dn := max 1 (ncoshDn x1)
    let t1_up := ncoshUp x1
    let psi0 := Nat.add (ndivUp diff2_fix t0_dn) (Nat.mul 4 (nmulUp pq_fix t0_up))
    let psi1 := Nat.add (ndivUp diff2_fix t1_dn) (Nat.mul 4 (nmulUp pq_fix t1_up))
    nmulDn mass_dn (ndivDn num_fix (max psi0 psi1))

/-- Generic tail-recursive natural-number accumulator (keeps cell functions opaque during proofs). -/
private def sumNatAux (f : ℕ → ℕ) : ℕ → ℕ → ℕ
    | 0, acc => acc
    | n + 1, acc => sumNatAux f n (Nat.add acc (f n))

private def sumPairAux (f g : ℕ → ℕ) : ℕ → ℕ → ℕ → ℕ × ℕ
    | 0, a, b => (a, b)
    | n + 1, a, b => sumPairAux f g n (Nat.add a (f n)) (Nat.add b (g n))

private theorem val_sumNatAux_le {f : ℕ → ℕ} {g : ℕ → ℝ} (K acc : ℕ)
        (hf : ∀ k, val (f k : ℤ) ≤ g k) :
        val (sumNatAux f K acc : ℤ) ≤ val (acc : ℤ) + ∑ k ∈ Finset.range K, g k := by
    induction K generalizing acc with
    | zero => simp [sumNatAux]
    | succ n ih =>
        rw [sumNatAux]
        refine (ih (Nat.add acc (f n))).trans ?_
        rw [show ((Nat.add acc (f n) : ℕ) : ℤ) = (acc : ℤ) + (f n : ℤ) from Nat.cast_add acc (f n),
            val_add, Finset.sum_range_succ]
        linarith only [hf n]

private theorem val_sumPairAux_bounds {f g : ℕ → ℕ} {lo hi : ℕ → ℝ} (K a b : ℕ)
        (hf : ∀ k, val (f k : ℤ) ≤ lo k) (hg : ∀ k, hi k ≤ val (g k : ℤ)) :
        val ((sumPairAux f g K a b).1 : ℤ) ≤ val (a : ℤ) + ∑ k ∈ Finset.range K, lo k ∧
        val (b : ℤ) + ∑ k ∈ Finset.range K, hi k ≤ val ((sumPairAux f g K a b).2 : ℤ) := by
    induction K generalizing a b with
    | zero => simp [sumPairAux]
    | succ n ih =>
        rw [sumPairAux]
        have h := ih (Nat.add a (f n)) (Nat.add b (g n))
        rw [show ((Nat.add a (f n) : ℕ) : ℤ) = (a : ℤ) + (f n : ℤ) from Nat.cast_add a (f n),
            show ((Nat.add b (g n) : ℕ) : ℤ) = (b : ℤ) + (g n : ℤ) from Nat.cast_add b (g n),
            val_add, val_add] at h
        rw [Finset.sum_range_succ, Finset.sum_range_succ]
        exact ⟨by linarith only [h.1, hf n], by linarith only [h.2, hg n]⟩

private theorem sum_integral_step {F : ℝ → ℝ} (hF : Continuous F) (h : ℝ) (K : ℕ) :
        ∑ k ∈ Finset.range K, ∫ u in ((k : ℝ) * h)..(((k + 1 : ℕ) : ℝ) * h), F u =
            ∫ u in (0 : ℝ)..((K : ℝ) * h), F u := by
    induction K with
    | zero => simp
    | succ n ih =>
        rw [Finset.sum_range_succ, ih]
        exact intervalIntegral.integral_add_adjacent_intervals (μ := volume)
            (hF.intervalIntegrable _ _) (hF.intervalIntegrable _ _)

def crossSumAux (d0 d1 pq_fix diff2_fix num_fix m_pow : ℕ) (K acc : ℕ) : ℕ :=
    sumNatAux (crossCellDn d0 d1 pq_fix diff2_fix num_fix m_pow) K acc

/-- Pure-`ℕ` lower bound at scale `2^40` for `cross d (p/256) (q/256)` on `d ∈ [d0/256, d1/256]`. -/
def crossBoxDn (d0 d1 p q m_pow U : ℕ) : ℕ :=
    let g0 := nmulDn (Nat.shiftLeft (Nat.mul d0 d0) 24) (nexpNegDn (Nat.shiftLeft (Nat.mul d0 d0) 21))
    let g1 := nmulDn (Nat.shiftLeft (Nat.mul d1 d1) 24) (nexpNegDn (Nat.shiftLeft (Nat.mul d1 d1) 21))
    let gmin := min g0 g1
    let pq_fix := Nat.shiftLeft (Nat.mul p q) 24
    let diff := if Nat.ble p q then Nat.sub q p else Nat.sub p q
    let diff2_fix := Nat.shiftLeft (Nat.mul diff diff) 24
    let num_fix := Nat.shiftLeft (Nat.mul 2 (Nat.add p q)) 32
    let K := Nat.mul U (Nat.shiftLeft 1 m_pow)
    let s := crossSumAux d0 d1 pq_fix diff2_fix num_fix m_pow K 0
    nmulDn (nmulDn (nmulDn PL0 gmin) pq_fix) s

private theorem val_shiftLeft (n s : ℕ) :
        val ((Nat.shiftLeft n s : ℕ) : ℤ) = (n : ℝ) * (2 : ℝ) ^ s / 2 ^ 40 := by
    change val ((n <<< s : ℕ) : ℤ) = _
    rw [Nat.shiftLeft_eq]; unfold val; push_cast; ring

private theorem val_shiftRight_le (n s : ℕ) :
        val ((Nat.shiftRight n s : ℕ) : ℤ) ≤ val (n : ℤ) / (2 : ℝ) ^ s := by
    change val ((n >>> s : ℕ) : ℤ) ≤ _
    rw [Nat.shiftRight_eq_div_pow]
    have h := val_ndiv_le n (d := 2 ^ s) (by positivity)
    unfold val
    have h2 : (0 : ℝ) < 2 ^ 40 := by positivity
    calc (((n / 2 ^ s : ℕ) : ℤ) : ℝ) / 2 ^ 40 = ((n / 2 ^ s : ℕ) : ℝ) / 2 ^ 40 := by rw [Int.cast_natCast]
        _ ≤ ((n : ℝ) / ((2 ^ s : ℕ) : ℝ)) / 2 ^ 40 := div_le_div_of_nonneg_right h h2.le
        _ = ((n : ℤ) : ℝ) / 2 ^ 40 / (2 : ℝ) ^ s := by push_cast; ring

private theorem diff_sq_eq (p q : ℕ) :
        (((if Nat.ble p q then Nat.sub q p else Nat.sub p q : ℕ) : ℝ) / 256) ^ 2 =
            ((p : ℝ) / 256 - (q : ℝ) / 256) ^ 2 := by
    by_cases h : p ≤ q
    · have hb : Nat.ble p q = true := Nat.ble_eq.mpr h
      rw [if_pos hb]
      change (((q - p : ℕ) : ℝ) / 256) ^ 2 = _
      rw [Nat.cast_sub h]; ring
    · have hb : Nat.ble p q = false := Bool.eq_false_iff.mpr fun hc => h (Nat.ble_eq.mp hc)
      rw [if_neg (by simp [hb])]
      change (((p - q : ℕ) : ℝ) / 256) ^ 2 = _
      rw [Nat.cast_sub (by omega)]; ring

private theorem pow_two_cancel_div (x : ℝ) {s t : ℕ} (ht : t ≤ s) :
        x * (2 : ℝ) ^ (s - t) / 2 ^ 40 = x / (2 : ℝ) ^ t * (2 : ℝ) ^ s / 2 ^ 40 := by
    have h : (2 : ℝ) ^ (s - t) * (2 : ℝ) ^ t = (2 : ℝ) ^ s := by
        rw [← pow_add, Nat.sub_add_cancel ht]
    have hp : (2 : ℝ) ^ t ≠ 0 := by positivity
    field_simp
    linear_combination x * h

private theorem crossCellDn_le {d0 d1 p q m_pow k : ℕ} {d : ℝ}
        (hm : m_pow ≤ 18) (hp : 0 < p) (hq : 0 < q)
        (hd1 : (d0 : ℝ) / 256 ≤ d) (hd2 : d ≤ (d1 : ℝ) / 256) :
        let P : ℝ := (p : ℝ) / 256
        let Q : ℝ := (q : ℝ) / 256
        let pq_fix := Nat.shiftLeft (Nat.mul p q) 24
        let diff := if Nat.ble p q then Nat.sub q p else Nat.sub p q
        let diff2_fix := Nat.shiftLeft (Nat.mul diff diff) 24
        let num_fix := Nat.shiftLeft (Nat.mul 2 (Nat.add p q)) 32
        val (crossCellDn d0 d1 pq_fix diff2_fix num_fix m_pow k : ℤ) ≤
            ∫ u in ((k : ℝ) / (2 : ℝ) ^ m_pow)..(((k + 1 : ℕ) : ℝ) / (2 : ℝ) ^ m_pow),
                exp (-(u ^ 2 / 2)) *
                    (2 * (P + Q) / ((P - Q) ^ 2 / cosh (d * u / 2) + 4 * P * Q * cosh (d * u / 2))) := by
    intro P Q pq_fix diff diff2_fix num_fix
    set a : ℝ := (k : ℝ) / (2 : ℝ) ^ m_pow
    set b : ℝ := ((k + 1 : ℕ) : ℝ) / (2 : ℝ) ^ m_pow
    have hpow : (0 : ℝ) < (2 : ℝ) ^ m_pow := by positivity
    have hab : a ≤ b := by
        unfold a b; gcongr; omega
    have ha0 : 0 ≤ a := by unfold a; positivity
    have hP : 0 < P := by unfold P; positivity
    have hQ : 0 < Q := by unfold Q; positivity
    have hd0_nn : (0 : ℝ) ≤ (d0 : ℝ) / 256 := by positivity
    have hd_nn : 0 ≤ d := hd0_nn.trans hd1
    have hpq_val : val (pq_fix : ℤ) = P * Q := by
        unfold pq_fix P Q; rw [val_shiftLeft]; change ((p * q : ℕ) : ℝ) * 2 ^ 24 / 2 ^ 40 = _; push_cast; norm_num; ring
    have hdiff_val : val (diff2_fix : ℤ) = (P - Q) ^ 2 := by
        unfold diff2_fix diff P Q
        rw [val_shiftLeft, ← diff_sq_eq p q]
        change (((if Nat.ble p q then Nat.sub q p else Nat.sub p q) *
            (if Nat.ble p q then Nat.sub q p else Nat.sub p q) : ℕ) : ℝ) * 2 ^ 24 / 2 ^ 40 = _
        push_cast; ring
    have hnum_val : val (num_fix : ℤ) = 2 * (P + Q) := by
        unfold num_fix P Q; rw [val_shiftLeft]; change ((2 * (p + q) : ℕ) : ℝ) * 2 ^ 32 / 2 ^ 40 = _; push_cast; norm_num; ring
    -- Bound mass_dn ≤ ∫_a^b exp (-u^2/2)
    set u_one := Nat.shiftLeft 1 m_pow
    set mass_dn :=
        if Nat.ble (Nat.add k 1) u_one then
            let s1 := Nat.sub 39 (Nat.mul 2 m_pow)
            let ea := nexpNegDn (Nat.shiftLeft (Nat.mul k k) s1)
            let eb := nexpNegDn (Nat.shiftLeft (Nat.mul (Nat.add k 1) (Nat.add k 1)) s1)
            Nat.shiftRight (Nat.add ea eb) (Nat.add m_pow 1)
        else
            let s2 := Nat.sub 37 (Nat.mul 2 m_pow)
            let t := Nat.add (Nat.mul 2 k) 1
            let em := nexpNegDn (Nat.shiftLeft (Nat.mul t t) s2)
            Nat.shiftRight em m_pow
    have hmass : val (mass_dn : ℤ) ≤ ∫ u in a..b, exp (-(u ^ 2 / 2)) := by
        by_cases hle : k + 1 ≤ u_one
        · have hb_true : Nat.ble (Nat.add k 1) u_one = true := Nat.ble_eq.mpr hle
          have hb1 : b ≤ 1 := by
              unfold b; rw [div_le_one hpow]
              have hu1 : u_one = 2 ^ m_pow := by
                  change 1 <<< m_pow = 2 ^ m_pow; rw [Nat.shiftLeft_eq]; ring
              rw [hu1] at hle; exact_mod_cast hle
          have hba : b - a = 1 / (2 : ℝ) ^ m_pow := by
              unfold a b; push_cast; ring
          have hm1 : mass_dn = Nat.shiftRight
                  (nexpNegDn (Nat.shiftLeft (k * k) (39 - 2 * m_pow)) +
                   nexpNegDn (Nat.shiftLeft ((k + 1) * (k + 1)) (39 - 2 * m_pow))) (m_pow + 1) := by
              simp only [mass_dn, hb_true, ↓reduceIte]; rfl
          rw [hm1]
          refine (val_shiftRight_le _ _).trans ?_
          rw [Nat.cast_add, val_add]
          have hka : val ((Nat.shiftLeft (k * k) (39 - 2 * m_pow) : ℕ) : ℤ) = a ^ 2 / 2 := by
              rw [val_shiftLeft, pow_two_cancel_div _ (by omega : 2 * m_pow ≤ 39)]
              unfold a; push_cast
              have hmp2 : ((2 : ℝ) ^ m_pow) ^ 2 = (2 : ℝ) ^ (2 * m_pow) := by
                  rw [← pow_mul, mul_comm]
              rw [div_pow, hmp2]; ring
          have hkb : val ((Nat.shiftLeft ((k + 1) * (k + 1)) (39 - 2 * m_pow) : ℕ) : ℤ) = b ^ 2 / 2 := by
              rw [val_shiftLeft, pow_two_cancel_div _ (by omega : 2 * m_pow ≤ 39)]
              unfold b; push_cast
              have hmp2 : ((2 : ℝ) ^ m_pow) ^ 2 = (2 : ℝ) ^ (2 * m_pow) := by
                  rw [← pow_mul, mul_comm]
              rw [div_pow, hmp2]; ring
          have hea := nexpNegDn_le (Nat.shiftLeft (k * k) (39 - 2 * m_pow))
          have heb := nexpNegDn_le (Nat.shiftLeft ((k + 1) * (k + 1)) (39 - 2 * m_pow))
          rw [hka] at hea; rw [hkb] at heb
          have hconc := integral_exp_half_sq_concave ha0 hab hb1
          rw [hba] at hconc
          have hdiv : (val (nexpNegDn (Nat.shiftLeft (k * k) (39 - 2 * m_pow)) : ℤ) +
                  val (nexpNegDn (Nat.shiftLeft ((k + 1) * (k + 1)) (39 - 2 * m_pow)) : ℤ)) /
                  (2 : ℝ) ^ (m_pow + 1) ≤
                  1 / (2 : ℝ) ^ m_pow / 2 * (exp (-(a ^ 2 / 2)) + exp (-(b ^ 2 / 2))) := by
              rw [pow_succ, show (1 : ℝ) / (2 : ℝ) ^ m_pow / 2 * (exp (-(a ^ 2 / 2)) + exp (-(b ^ 2 / 2))) =
                  (exp (-(a ^ 2 / 2)) + exp (-(b ^ 2 / 2))) / ((2 : ℝ) ^ m_pow * 2) by ring]
              exact div_le_div_of_nonneg_right (add_le_add hea heb) (by positivity)
          exact hdiv.trans hconc
        · have hb_false : Nat.ble (Nat.add k 1) u_one = false :=
              Bool.eq_false_iff.mpr fun hc => hle (Nat.ble_eq.mp hc)
          have ha1 : 1 ≤ a := by
              unfold a; rw [one_le_div hpow]
              have hu1 : u_one = 2 ^ m_pow := by
                  change 1 <<< m_pow = 2 ^ m_pow; rw [Nat.shiftLeft_eq]; ring
              rw [hu1] at hle
              have hkge : 2 ^ m_pow ≤ k := by omega
              exact_mod_cast hkge
          have hba : b - a = 1 / (2 : ℝ) ^ m_pow := by
              unfold a b; push_cast; ring
          have hm2 : mass_dn = Nat.shiftRight
                  (nexpNegDn (Nat.shiftLeft ((2 * k + 1) * (2 * k + 1)) (37 - 2 * m_pow))) m_pow := by
              simp only [mass_dn, hb_false, Bool.false_eq_true, ↓reduceIte]; rfl
          rw [hm2]
          refine (val_shiftRight_le _ _).trans ?_
          have hkm : val ((Nat.shiftLeft ((2 * k + 1) * (2 * k + 1)) (37 - 2 * m_pow) : ℕ) : ℤ) =
                  ((a + b) / 2) ^ 2 / 2 := by
              rw [val_shiftLeft, pow_two_cancel_div _ (by omega : 2 * m_pow ≤ 37)]
              unfold a b; push_cast
              have hmp2 : ((2 : ℝ) ^ m_pow) ^ 2 = (2 : ℝ) ^ (2 * m_pow) := by
                  rw [← pow_mul, mul_comm]
              rw [← hmp2]; ring
          have hem := nexpNegDn_le (Nat.shiftLeft ((2 * k + 1) * (2 * k + 1)) (37 - 2 * m_pow))
          rw [hkm] at hem
          have hconv := integral_exp_half_sq_convex ha1 hab
          rw [hba] at hconv
          have hdiv : val (nexpNegDn (Nat.shiftLeft ((2 * k + 1) * (2 * k + 1)) (37 - 2 * m_pow)) : ℤ) /
                  (2 : ℝ) ^ m_pow ≤ 1 / (2 : ℝ) ^ m_pow * exp (-(((a + b) / 2) ^ 2 / 2)) := by
              rw [one_div, inv_mul_eq_div]
              exact div_le_div_of_nonneg_right hem hpow.le
          exact hdiv.trans hconv
    -- Bound psi on [a, b]
    set sx := Nat.sub 31 m_pow
    set x0 := Nat.shiftLeft (Nat.mul d0 k) sx
    set x1 := Nat.shiftLeft (Nat.mul d1 (Nat.add k 1)) sx
    set t0_dn := max 1 (ncoshDn x0)
    set t0_up := ncoshUp x0
    set t1_dn := max 1 (ncoshDn x1)
    set t1_up := ncoshUp x1
    set psi0 := Nat.add (ndivUp diff2_fix t0_dn) (Nat.mul 4 (nmulUp pq_fix t0_up))
    set psi1 := Nat.add (ndivUp diff2_fix t1_dn) (Nat.mul 4 (nmulUp pq_fix t1_up))
    have hx0 : val (x0 : ℤ) = (d0 : ℝ) / 256 * a / 2 := by
        unfold x0 sx a; rw [val_shiftLeft]
        change ((d0 * k : ℕ) : ℝ) * (2 : ℝ) ^ (31 - m_pow) / 2 ^ 40 = _
        rw [pow_two_cancel_div _ (by omega : m_pow ≤ 31)]
        push_cast; ring
    have hx1 : val (x1 : ℤ) = (d1 : ℝ) / 256 * b / 2 := by
        unfold x1 sx b; rw [val_shiftLeft]
        change ((d1 * (k + 1) : ℕ) : ℝ) * (2 : ℝ) ^ (31 - m_pow) / 2 ^ 40 = _
        rw [pow_two_cancel_div _ (by omega : m_pow ≤ 31)]
        push_cast; ring
    have ht0_dn_pos : 0 < t0_dn := lt_max_of_lt_left Nat.one_pos
    have ht1_dn_pos : 0 < t1_dn := lt_max_of_lt_left Nat.one_pos
    have ht0_dn_le : val (t0_dn : ℤ) ≤ cosh (val (x0 : ℤ)) := by
        unfold t0_dn
        rcases le_total 1 (ncoshDn x0) with h | h
        · rw [max_eq_right h]; exact ncoshDn_le x0
        · rw [max_eq_left h]
          exact (by unfold val; norm_num : val (1 : ℤ) ≤ 1).trans (one_le_cosh _)
    have ht1_dn_le : val (t1_dn : ℤ) ≤ cosh (val (x1 : ℤ)) := by
        unfold t1_dn
        rcases le_total 1 (ncoshDn x1) with h | h
        · rw [max_eq_right h]; exact ncoshDn_le x1
        · rw [max_eq_left h]
          exact (by unfold val; norm_num : val (1 : ℤ) ≤ 1).trans (one_le_cosh _)
    have hpsi0 : (P - Q) ^ 2 / cosh (val (x0 : ℤ)) + 4 * P * Q * cosh (val (x0 : ℤ)) ≤
            val (psi0 : ℤ) := by
        have hA : (P - Q) ^ 2 / cosh (val (x0 : ℤ)) ≤ val (ndivUp diff2_fix t0_dn : ℤ) := by
            calc (P - Q) ^ 2 / cosh (val (x0 : ℤ))
                    ≤ (P - Q) ^ 2 / val (t0_dn : ℤ) :=
                        div_le_div_of_nonneg_left (sq_nonneg _) (val_pos (by exact_mod_cast ht0_dn_pos)) ht0_dn_le
                _ = val (diff2_fix : ℤ) / val (t0_dn : ℤ) := by rw [hdiff_val]
                _ ≤ val (ndivUp diff2_fix t0_dn : ℤ) := le_ndivUp diff2_fix ht0_dn_pos
        have hB : 4 * P * Q * cosh (val (x0 : ℤ)) ≤ 4 * val (nmulUp pq_fix t0_up : ℤ) := by
            have h1 := le_nmulUp pq_fix t0_up
            rw [hpq_val] at h1
            have h2 := le_ncoshUp x0
            nlinarith [mul_le_mul_of_nonneg_left h2 (mul_pos hP hQ).le]
        unfold psi0
        rw [show ((Nat.add (ndivUp diff2_fix t0_dn) (Nat.mul 4 (nmulUp pq_fix t0_up)) : ℕ) : ℤ) =
            (ndivUp diff2_fix t0_dn : ℤ) + 4 * (nmulUp pq_fix t0_up : ℤ) from by
            change ((ndivUp diff2_fix t0_dn + 4 * nmulUp pq_fix t0_up : ℕ) : ℤ) = _; push_cast; rfl]
        rw [val_add, show val (4 * (nmulUp pq_fix t0_up : ℤ)) = 4 * val (nmulUp pq_fix t0_up : ℤ) by
            unfold val; push_cast; ring]
        linarith
    have hpsi1 : (P - Q) ^ 2 / cosh (val (x1 : ℤ)) + 4 * P * Q * cosh (val (x1 : ℤ)) ≤
            val (psi1 : ℤ) := by
        have hA : (P - Q) ^ 2 / cosh (val (x1 : ℤ)) ≤ val (ndivUp diff2_fix t1_dn : ℤ) := by
            calc (P - Q) ^ 2 / cosh (val (x1 : ℤ))
                    ≤ (P - Q) ^ 2 / val (t1_dn : ℤ) :=
                        div_le_div_of_nonneg_left (sq_nonneg _) (val_pos (by exact_mod_cast ht1_dn_pos)) ht1_dn_le
                _ = val (diff2_fix : ℤ) / val (t1_dn : ℤ) := by rw [hdiff_val]
                _ ≤ val (ndivUp diff2_fix t1_dn : ℤ) := le_ndivUp diff2_fix ht1_dn_pos
        have hB : 4 * P * Q * cosh (val (x1 : ℤ)) ≤ 4 * val (nmulUp pq_fix t1_up : ℤ) := by
            have h1 := le_nmulUp pq_fix t1_up
            rw [hpq_val] at h1
            have h2 := le_ncoshUp x1
            nlinarith [mul_le_mul_of_nonneg_left h2 (mul_pos hP hQ).le]
        unfold psi1
        rw [show ((Nat.add (ndivUp diff2_fix t1_dn) (Nat.mul 4 (nmulUp pq_fix t1_up)) : ℕ) : ℤ) =
            (ndivUp diff2_fix t1_dn : ℤ) + 4 * (nmulUp pq_fix t1_up : ℤ) from by
            change ((ndivUp diff2_fix t1_dn + 4 * nmulUp pq_fix t1_up : ℕ) : ℤ) = _; push_cast; rfl]
        rw [val_add, show val (4 * (nmulUp pq_fix t1_up : ℤ)) = 4 * val (nmulUp pq_fix t1_up : ℤ) by
            unfold val; push_cast; ring]
        linarith
    have hpsi_pos : 0 < max psi0 psi1 := by
        have h0 : 0 < val (psi0 : ℤ) := by
            have : 0 < (P - Q) ^ 2 / cosh (val (x0 : ℤ)) + 4 * P * Q * cosh (val (x0 : ℤ)) := by
                have := cosh_pos_all (val (x0 : ℤ)); positivity
            exact this.trans_le hpsi0
        have hp0 : 0 < psi0 := by exact_mod_cast pos_of_val h0
        exact lt_max_of_lt_left hp0
    have hquot : ∀ u ∈ Icc a b,
            val (ndivDn num_fix (max psi0 psi1) : ℤ) ≤
                2 * (P + Q) / ((P - Q) ^ 2 / cosh (d * u / 2) + 4 * P * Q * cosh (d * u / 2)) := by
        intro u hu
        refine (ndivDn_le num_fix hpsi_pos).trans ?_
        rw [hnum_val]
        have hc_lo : cosh (val (x0 : ℤ)) ≤ cosh (d * u / 2) := by
            rw [hx0]
            have hle : (d0 : ℝ) / 256 * a / 2 ≤ d * u / 2 :=
                div_le_div_of_nonneg_right (mul_le_mul hd1 hu.1 ha0 hd_nn) (by norm_num)
            have hnn1 : 0 ≤ (d0 : ℝ) / 256 * a / 2 :=
                div_nonneg (mul_nonneg hd0_nn ha0) (by norm_num)
            have hnn2 : 0 ≤ d * u / 2 := hnn1.trans hle
            exact Real.cosh_le_cosh.mpr (by rw [abs_of_nonneg hnn1, abs_of_nonneg hnn2]; exact hle)
        have hc_hi : cosh (d * u / 2) ≤ cosh (val (x1 : ℤ)) := by
            rw [hx1]
            have hu0 : 0 ≤ u := ha0.trans hu.1
            have hle : d * u / 2 ≤ (d1 : ℝ) / 256 * b / 2 :=
                div_le_div_of_nonneg_right (mul_le_mul hd2 hu.2 hu0 (hd_nn.trans hd2)) (by norm_num)
            have hnn1 : 0 ≤ d * u / 2 := div_nonneg (mul_nonneg hd_nn hu0) (by norm_num)
            have hnn2 : 0 ≤ (d1 : ℝ) / 256 * b / 2 := hnn1.trans hle
            exact Real.cosh_le_cosh.mpr (by rw [abs_of_nonneg hnn1, abs_of_nonneg hnn2]; exact hle)
        have hpsi_u := psi_max_ends (sq_nonneg (P - Q)) (by linarith only [mul_pos hP hQ] : 0 ≤ 4 * P * Q)
            (cosh_pos_all _) hc_lo hc_hi
        have hmax_le : max ((P - Q) ^ 2 / cosh (val (x0 : ℤ)) + 4 * P * Q * cosh (val (x0 : ℤ)))
                ((P - Q) ^ 2 / cosh (val (x1 : ℤ)) + 4 * P * Q * cosh (val (x1 : ℤ))) ≤
                val ((max psi0 psi1 : ℕ) : ℤ) := by
            refine max_le (hpsi0.trans (val_le (by exact_mod_cast le_max_left psi0 psi1)))
                (hpsi1.trans (val_le (by exact_mod_cast le_max_right psi0 psi1)))
        have hden_pos : 0 < (P - Q) ^ 2 / cosh (d * u / 2) + 4 * P * Q * cosh (d * u / 2) :=
            add_pos_of_nonneg_of_pos (div_nonneg (sq_nonneg _) (cosh_pos_all _).le)
                (mul_pos (mul_pos (mul_pos (by norm_num) hP) hQ) (cosh_pos_all _))
        exact div_le_div_of_nonneg_left (by linarith) hden_pos (hpsi_u.trans hmax_le)
    -- Combine mass_dn and quotient
    have hcell : crossCellDn d0 d1 pq_fix diff2_fix num_fix m_pow k =
            nmulDn mass_dn (ndivDn num_fix (max psi0 psi1)) := rfl
    rw [hcell]
    refine (nmulDn_le _ _).trans ?_
    have hconst : val (mass_dn : ℤ) * val (ndivDn num_fix (max psi0 psi1) : ℤ) ≤
            (∫ u in a..b, exp (-(u ^ 2 / 2))) * val (ndivDn num_fix (max psi0 psi1) : ℤ) :=
        mul_le_mul_of_nonneg_right hmass (val_nat_nonneg _)
    refine hconst.trans ?_
    rw [← intervalIntegral.integral_mul_const]
    refine intervalIntegral.integral_mono_on hab
        ((by fun_prop : Continuous fun u => exp (-(u ^ 2 / 2)) *
            val (ndivDn num_fix (max psi0 psi1) : ℤ)).intervalIntegrable a b)
        (?_) fun u hu => mul_le_mul_of_nonneg_left (hquot u hu) (exp_pos _).le
    have hcont : Continuous (fun u : ℝ => exp (-(u ^ 2 / 2)) *
            (2 * (P + Q) / ((P - Q) ^ 2 / cosh (d * u / 2) + 4 * P * Q * cosh (d * u / 2)))) := by
        apply Continuous.mul (by fun_prop)
        apply Continuous.div continuous_const
        · apply Continuous.add
          · exact Continuous.div continuous_const (by fun_prop) fun u => (cosh_pos_all _).ne'
          · fun_prop
        · intro u; have := cosh_pos_all (d * u / 2); positivity
    exact hcont.intervalIntegrable a b

private theorem crossSumAux_le {d0 d1 p q m_pow : ℕ} {d : ℝ} (K acc : ℕ)
        (hm : m_pow ≤ 18) (hp : 0 < p) (hq : 0 < q)
        (hd1 : (d0 : ℝ) / 256 ≤ d) (hd2 : d ≤ (d1 : ℝ) / 256) :
        let P : ℝ := (p : ℝ) / 256
        let Q : ℝ := (q : ℝ) / 256
        let pq_fix := Nat.shiftLeft (Nat.mul p q) 24
        let diff := if Nat.ble p q then Nat.sub q p else Nat.sub p q
        let diff2_fix := Nat.shiftLeft (Nat.mul diff diff) 24
        let num_fix := Nat.shiftLeft (Nat.mul 2 (Nat.add p q)) 32
        val (crossSumAux d0 d1 pq_fix diff2_fix num_fix m_pow K acc : ℤ) ≤
            val (acc : ℤ) +
            ∫ u in (0 : ℝ)..((K : ℝ) / (2 : ℝ) ^ m_pow),
                exp (-(u ^ 2 / 2)) *
                    (2 * (P + Q) / ((P - Q) ^ 2 / cosh (d * u / 2) + 4 * P * Q * cosh (d * u / 2))) := by
    intro P Q pq_fix diff diff2_fix num_fix
    have hcont : Continuous (fun u : ℝ => exp (-(u ^ 2 / 2)) *
            (2 * (P + Q) / ((P - Q) ^ 2 / cosh (d * u / 2) + 4 * P * Q * cosh (d * u / 2)))) := by
        have hP : 0 < P := by unfold P; positivity
        have hQ : 0 < Q := by unfold Q; positivity
        apply Continuous.mul (by fun_prop)
        apply Continuous.div continuous_const
        · apply Continuous.add
          · exact Continuous.div continuous_const (by fun_prop) fun u => (cosh_pos_all _).ne'
          · fun_prop
        · intro u; have := cosh_pos_all (d * u / 2); positivity
    have hsum := val_sumNatAux_le (f := crossCellDn d0 d1 pq_fix diff2_fix num_fix m_pow)
        (g := fun k => ∫ u in ((k : ℝ) * (1 / (2 : ℝ) ^ m_pow))..(((k + 1 : ℕ) : ℝ) * (1 / (2 : ℝ) ^ m_pow)),
            exp (-(u ^ 2 / 2)) *
                (2 * (P + Q) / ((P - Q) ^ 2 / cosh (d * u / 2) + 4 * P * Q * cosh (d * u / 2))))
        K acc (fun k => by
            have hc := crossCellDn_le (k := k) hm hp hq hd1 hd2
            simpa only [mul_one_div] using hc)
    rw [sum_integral_step hcont (1 / (2 : ℝ) ^ m_pow) K, mul_one_div] at hsum
    exact hsum

private theorem folded_integrable_Ioi (d P Q : ℝ) (hP : 0 < P) (hQ : 0 < Q) :
        IntegrableOn (fun u => exp (-(u ^ 2 / 2)) *
            (2 * (P + Q) / ((P - Q) ^ 2 / cosh (d * u / 2) + 4 * P * Q * cosh (d * u / 2))))
            (Ioi (0 : ℝ)) := by
    have hphi : IntegrableOn (fun u => exp (-(u ^ 2 / 2))) (Ioi (0 : ℝ)) := by
        have h := (phi_integrable.const_mul (phi 0)⁻¹).integrableOn (s := Ioi (0 : ℝ))
        refine h.congr_fun (fun u _ => ?_) measurableSet_Ioi
        rw [phi_exp u, inv_mul_cancel_left₀ (phi_pos 0).ne']
    have hcont : Continuous (fun u : ℝ => exp (-(u ^ 2 / 2)) *
            (2 * (P + Q) / ((P - Q) ^ 2 / cosh (d * u / 2) + 4 * P * Q * cosh (d * u / 2)))) := by
        apply Continuous.mul (by fun_prop)
        apply Continuous.div continuous_const
        · apply Continuous.add
          · exact Continuous.div continuous_const (by fun_prop) fun u => (cosh_pos_all _).ne'
          · fun_prop
        · intro u; have := cosh_pos_all (d * u / 2); positivity
    refine (hphi.const_mul ((P + Q) / (2 * P * Q))).mono' hcont.aestronglyMeasurable ?_
    filter_upwards with u
    have hc : 1 ≤ cosh (d * u / 2) := one_le_cosh _
    have hden : 4 * P * Q ≤ (P - Q) ^ 2 / cosh (d * u / 2) + 4 * P * Q * cosh (d * u / 2) := by
        have h1 : 0 ≤ (P - Q) ^ 2 / cosh (d * u / 2) := div_nonneg (sq_nonneg _) (cosh_pos_all _).le
        nlinarith [mul_pos hP hQ]
    have hpos : 0 ≤ exp (-(u ^ 2 / 2)) *
            (2 * (P + Q) / ((P - Q) ^ 2 / cosh (d * u / 2) + 4 * P * Q * cosh (d * u / 2))) := by
        have := cosh_pos_all (d * u / 2); positivity
    rw [Real.norm_eq_abs, abs_of_nonneg hpos]
    have hq : 2 * (P + Q) / ((P - Q) ^ 2 / cosh (d * u / 2) + 4 * P * Q * cosh (d * u / 2)) ≤
            (P + Q) / (2 * P * Q) := by
        calc 2 * (P + Q) / ((P - Q) ^ 2 / cosh (d * u / 2) + 4 * P * Q * cosh (d * u / 2))
                ≤ 2 * (P + Q) / (4 * P * Q) := div_le_div_of_nonneg_left (by positivity) (by positivity) hden
            _ = (P + Q) / (2 * P * Q) := by field_simp; ring
    have := mul_le_mul_of_nonneg_left hq (exp_pos (-(u ^ 2 / 2))).le
    linarith

theorem crossBoxDn_le {d0 d1 p q m_pow U : ℕ} {d : ℝ}
        (hm : m_pow ≤ 18) (hp : 0 < p) (hq : 0 < q)
        (hd1 : (d0 : ℝ) / 256 ≤ d) (hd2 : d ≤ (d1 : ℝ) / 256) :
        val (crossBoxDn d0 d1 p q m_pow U : ℤ) ≤ cross d ((p : ℝ) / 256) ((q : ℝ) / 256) := by
    set P : ℝ := (p : ℝ) / 256
    set Q : ℝ := (q : ℝ) / 256
    have hP : 0 < P := by unfold P; positivity
    have hQ : 0 < Q := by unfold Q; positivity
    rw [cross_eq_folded d P Q hP hQ]
    unfold crossBoxDn
    set g0 := nmulDn (Nat.shiftLeft (d0 * d0) 24) (nexpNegDn (Nat.shiftLeft (d0 * d0) 21))
    set g1 := nmulDn (Nat.shiftLeft (d1 * d1) 24) (nexpNegDn (Nat.shiftLeft (d1 * d1) 21))
    set gmin := min g0 g1
    set pq_fix := Nat.shiftLeft (p * q) 24
    set diff := if Nat.ble p q then Nat.sub q p else Nat.sub p q
    set diff2_fix := Nat.shiftLeft (diff * diff) 24
    set num_fix := Nat.shiftLeft (2 * (p + q)) 32
    set K := U * Nat.shiftLeft 1 m_pow
    set s := crossSumAux d0 d1 pq_fix diff2_fix num_fix m_pow K 0
    have hg0 : val (g0 : ℤ) ≤ ((d0 : ℝ) / 256) ^ 2 * exp (-(((d0 : ℝ) / 256) ^ 2 / 8)) := by
        refine (nmulDn_le _ _).trans ?_
        have hsq : val ((Nat.shiftLeft (d0 * d0) 24 : ℕ) : ℤ) = ((d0 : ℝ) / 256) ^ 2 := by
            rw [val_shiftLeft]; push_cast; norm_num; ring
        have hsq8 : val ((Nat.shiftLeft (d0 * d0) 21 : ℕ) : ℤ) = ((d0 : ℝ) / 256) ^ 2 / 8 := by
            rw [val_shiftLeft]; push_cast; norm_num; ring
        have he := nexpNegDn_le (Nat.shiftLeft (d0 * d0) 21)
        rw [hsq8] at he; rw [hsq]
        exact mul_le_mul_of_nonneg_left he (sq_nonneg _)
    have hg1 : val (g1 : ℤ) ≤ ((d1 : ℝ) / 256) ^ 2 * exp (-(((d1 : ℝ) / 256) ^ 2 / 8)) := by
        refine (nmulDn_le _ _).trans ?_
        have hsq : val ((Nat.shiftLeft (d1 * d1) 24 : ℕ) : ℤ) = ((d1 : ℝ) / 256) ^ 2 := by
            rw [val_shiftLeft]; push_cast; norm_num; ring
        have hsq8 : val ((Nat.shiftLeft (d1 * d1) 21 : ℕ) : ℤ) = ((d1 : ℝ) / 256) ^ 2 / 8 := by
            rw [val_shiftLeft]; push_cast; norm_num; ring
        have he := nexpNegDn_le (Nat.shiftLeft (d1 * d1) 21)
        rw [hsq8] at he; rw [hsq]
        exact mul_le_mul_of_nonneg_left he (sq_nonneg _)
    have hgmin : val (gmin : ℤ) ≤ d ^ 2 * exp (-(d ^ 2 / 8)) := by
        have h1 : val (gmin : ℤ) ≤ min (val (g0 : ℤ)) (val (g1 : ℤ)) :=
            le_min (val_le (by exact_mod_cast min_le_left g0 g1))
                (val_le (by exact_mod_cast min_le_right g0 g1))
        exact h1.trans ((min_le_min hg0 hg1).trans (g_unimodal (by positivity) hd1 hd2))
    have hpq : val (pq_fix : ℤ) = P * Q := by
        unfold pq_fix P Q; rw [val_shiftLeft]; push_cast; norm_num; ring
    have hs : val (s : ℤ) ≤
            ∫ u in Ioi (0 : ℝ), exp (-(u ^ 2 / 2)) *
                (2 * (P + Q) / ((P - Q) ^ 2 / cosh (d * u / 2) + 4 * P * Q * cosh (d * u / 2))) := by
        have h1 := crossSumAux_le K 0 hm hp hq hd1 hd2
        dsimp only at h1
        have h0 : val ((0 : ℕ) : ℤ) = 0 := by unfold val; norm_num
        rw [h0, zero_add] at h1
        refine h1.trans ?_
        have hK0 : (0 : ℝ) ≤ (K : ℝ) / (2 : ℝ) ^ m_pow :=
            div_nonneg (Nat.cast_nonneg _) (pow_nonneg (by norm_num) _)
        rw [intervalIntegral.integral_of_le hK0]
        refine setIntegral_mono_set (folded_integrable_Ioi d P Q hP hQ) ?_
            (Eventually.of_forall fun u hu => hu.1)
        filter_upwards with u
        exact mul_nonneg (exp_pos _).le (div_nonneg (by change 0 ≤ 2 * (P + Q); linarith only [hP, hQ])
            (add_nonneg (div_nonneg (sq_nonneg _) (cosh_pos_all _).le)
                (mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) hP.le) hQ.le) (cosh_pos_all _).le)))
    have hpre1 : val (nmulDn PL0 gmin : ℤ) ≤ phi 0 * (d ^ 2 * exp (-(d ^ 2 / 8))) :=
        (nmulDn_le _ _).trans (mul_le_mul PL0_le hgmin (val_nat_nonneg _) (phi_pos 0).le)
    have hpre2 : val (nmulDn (nmulDn PL0 gmin) pq_fix : ℤ) ≤
            phi 0 * (d ^ 2 * exp (-(d ^ 2 / 8))) * (P * Q) := by
        refine (nmulDn_le _ _).trans ?_
        rw [hpq]
        exact mul_le_mul_of_nonneg_right hpre1 (mul_pos hP hQ).le
    refine (nmulDn_le _ _).trans ?_
    exact mul_le_mul hpre2 hs (val_nat_nonneg _)
        (mul_nonneg (mul_nonneg (phi_pos 0).le (by positivity)) (mul_pos hP hQ).le)

/-! ### Section 4: `CenterCells.floor.apart`, `incident.next`, `pairs.away`, and `floor.long` on `[1.98, 4.5]` -/

private def apartBoxes : List (ℕ × ℕ) :=
    [(352, 384), (384, 512), (512, 768), (768, 976)]

private def checkApart : Bool :=
    let t := cdiv (61 * N1) 100
    apartBoxes.all fun (d0, d1) => Nat.blt t (crossBoxDn d0 d1 256 256 6 4)

private theorem apart_cert : checkApart = true := by decide +kernel

theorem floor_apart (d : ℝ) (h1 : 11 / 8 ≤ d) (h2 : d ≤ 61 / 16) :
        2 * 0.305 < cross d 1 1 := by
    have hbox : ∃ b ∈ apartBoxes, (b.1 : ℝ) / 256 ≤ d ∧ d ≤ (b.2 : ℝ) / 256 := by
        unfold apartBoxes
        by_cases c1 : d ≤ 384 / 256
        · exact ⟨(352, 384), by simp, by linarith, c1⟩
        by_cases c2 : d ≤ 512 / 256
        · exact ⟨(384, 512), by simp, by linarith, c2⟩
        by_cases c3 : d ≤ 768 / 256
        · exact ⟨(512, 768), by simp, by linarith, c3⟩
        exact ⟨(768, 976), by simp, by linarith, by linarith⟩
    obtain ⟨⟨d0, d1⟩, hmem, hd1, hd2⟩ := hbox
    have hcert := List.all_eq_true.mp apart_cert (d0, d1) hmem
    have hlt : cdiv (61 * N1) 100 < crossBoxDn d0 d1 256 256 6 4 := Nat.blt_eq.mp hcert
    have hval : val (cdiv (61 * N1) 100 : ℤ) < val (crossBoxDn d0 d1 256 256 6 4 : ℤ) :=
        val_lt (by exact_mod_cast hlt)
    have ht : (2 * 0.305 : ℝ) ≤ val (cdiv (61 * N1) 100 : ℤ) := by
        have h := val_cdiv_ge (61 * N1) (d := 100) (by norm_num)
        unfold val
        have hN : (N1 : ℝ) = 2 ^ 40 := by norm_num [N1]
        have : (2 * 0.305 : ℝ) * 2 ^ 40 = ((61 * N1 : ℕ) : ℝ) / 100 := by
            push_cast; rw [hN]; ring
        rw [le_div_iff₀ (by positivity), this]
        exact_mod_cast h
    have hbox_le := crossBoxDn_le (d0 := d0) (d1 := d1) (p := 256) (q := 256) (m_pow := 6) (U := 4)
        (by decide) (by decide) (by decide) hd1 hd2
    norm_num at hbox_le
    linarith

private def incidentBoxes : List (ℕ × ℕ × ℕ) :=
    [(384, 416, 704), (416, 480, 768), (480, 608, 960), (608, 832, 1216)]

private def checkIncident : Bool :=
    incidentBoxes.all fun (d0, d1, p) =>
        let rhs0 := Nat.add (cdiv (145 * N1) 1000) (cdiv (d1 * (2368 - d1) * N1) (25 * 65536))
        let rhs := Nat.add rhs0 (cdiv (145 * p * N1) (1000 * 256))
        Nat.blt rhs (crossBoxDn d0 d1 p 256 5 4)

private theorem incident_cert : checkIncident = true := by decide +kernel

theorem incident_next (d : ℝ) (h1 : 3 / 2 ≤ d) (h2 : d ≤ 13 / 4) :
        ∃ w, 0 ≤ w ∧ 0.145 * w + 0.145 + d * (2 * (37 / 8) - d) / 25 < cross d w 1 := by
    have hbox : ∃ b ∈ incidentBoxes, (b.1 : ℝ) / 256 ≤ d ∧ d ≤ (b.2.1 : ℝ) / 256 := by
        unfold incidentBoxes
        by_cases c1 : d ≤ 416 / 256
        · exact ⟨(384, 416, 704), by simp, by linarith, c1⟩
        by_cases c2 : d ≤ 480 / 256
        · exact ⟨(416, 480, 768), by simp, by linarith, c2⟩
        by_cases c3 : d ≤ 608 / 256
        · exact ⟨(480, 608, 960), by simp, by linarith, c3⟩
        exact ⟨(608, 832, 1216), by simp, by linarith, by linarith⟩
    obtain ⟨⟨d0, d1, p⟩, hmem, hd1, hd2⟩ := hbox
    have hcert := List.all_eq_true.mp incident_cert (d0, d1, p) hmem
    have hp_pos : 0 < p := by
        simp only [incidentBoxes, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hmem
        rcases hmem with ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;> decide
    have hd1_le : d1 ≤ 832 := by
        simp only [incidentBoxes, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hmem
        rcases hmem with ⟨_, rfl, _⟩ | ⟨_, rfl, _⟩ | ⟨_, rfl, _⟩ | ⟨_, rfl, _⟩ <;> decide
    refine ⟨(p : ℝ) / 256, by positivity, ?_⟩
    have hlt : cdiv (145 * N1) 1000 + cdiv (d1 * (2368 - d1) * N1) (25 * 65536) +
            cdiv (145 * p * N1) (1000 * 256) < crossBoxDn d0 d1 p 256 5 4 := Nat.blt_eq.mp hcert
    have hval : val ((cdiv (145 * N1) 1000 + cdiv (d1 * (2368 - d1) * N1) (25 * 65536) +
            cdiv (145 * p * N1) (1000 * 256) : ℕ) : ℤ) < val (crossBoxDn d0 d1 p 256 5 4 : ℤ) :=
        val_lt (by exact_mod_cast hlt)
    have hquad : d * (2 * (37 / 8) - d) / 25 ≤ ((d1 : ℝ) / 256) * (2 * (37 / 8) - (d1 : ℝ) / 256) / 25 := by
        have hd1_r : (d1 : ℝ) ≤ 832 := by exact_mod_cast hd1_le
        have : ((d1 : ℝ) / 256) * (2 * (37 / 8) - (d1 : ℝ) / 256) - d * (2 * (37 / 8) - d) =
            ((d1 : ℝ) / 256 - d) * (9.25 - ((d1 : ℝ) / 256 + d)) := by ring
        nlinarith
    have hN : (N1 : ℝ) = 2 ^ 40 := by norm_num [N1]
    have h_a : (0.145 : ℝ) ≤ val (cdiv (145 * N1) 1000 : ℤ) := by
        have h := val_cdiv_ge (145 * N1) (d := 1000) (by norm_num)
        unfold val; rw [le_div_iff₀ (by positivity)]
        have : (0.145 : ℝ) * 2 ^ 40 = ((145 * N1 : ℕ) : ℝ) / 1000 := by push_cast; rw [hN]; ring
        rw [this]; exact_mod_cast h
    have h_b : ((d1 : ℝ) / 256) * (2 * (37 / 8) - (d1 : ℝ) / 256) / 25 ≤
            val (cdiv (d1 * (2368 - d1) * N1) (25 * 65536) : ℤ) := by
        have h := val_cdiv_ge (d1 * (2368 - d1) * N1) (d := 25 * 65536) (by norm_num)
        unfold val; rw [le_div_iff₀ (by positivity)]
        have hsub : ((2368 - d1 : ℕ) : ℝ) = 2368 - (d1 : ℝ) := Nat.cast_sub (by omega)
        have : ((d1 : ℝ) / 256) * (2 * (37 / 8) - (d1 : ℝ) / 256) / 25 * 2 ^ 40 =
                ((d1 * (2368 - d1) * N1 : ℕ) : ℝ) / ((25 * 65536 : ℕ) : ℝ) := by
            push_cast [hsub]; rw [hN]; ring
        rw [this]; exact_mod_cast h
    have h_c : 0.145 * ((p : ℝ) / 256) ≤ val (cdiv (145 * p * N1) (1000 * 256) : ℤ) := by
        have h := val_cdiv_ge (145 * p * N1) (d := 1000 * 256) (by norm_num)
        unfold val; rw [le_div_iff₀ (by positivity)]
        have : 0.145 * ((p : ℝ) / 256) * 2 ^ 40 =
                ((145 * p * N1 : ℕ) : ℝ) / ((1000 * 256 : ℕ) : ℝ) := by push_cast; rw [hN]; ring
        rw [this]; exact_mod_cast h
    have hbox_le := crossBoxDn_le (d0 := d0) (d1 := d1) (p := p) (q := 256) (m_pow := 5) (U := 4)
        (by decide) hp_pos (by decide) hd1 hd2
    have h256 : ((256 : ℕ) : ℝ) / 256 = 1 := by norm_num
    rw [h256] at hbox_le
    rw [Nat.cast_add, Nat.cast_add, val_add, val_add] at hval
    linarith

private def pairsMidBoxes : List (ℕ × ℕ × ℕ) :=
    [(355, 359, 640), (359, 375, 640), (375, 439, 704),
     (439, 695, 832), (695, 951, 960), (951, 984, 896)]

private def pairsLoBoxes : List (ℕ × ℕ × ℕ) :=
    [(352, 353, 636), (353, 354, 640), (354, 355, 640)]

private def pairsHiBoxes : List (ℕ × ℕ × ℕ) :=
    [(984, 1240, 256), (1240, 1496, 32), (1496, 1560, 16)]

private def checkPairs : Bool :=
    let t59 := cdiv (59 * N1) 100
    let tLo := cdiv (58380 * N1) 100000
    let tHi := cdiv (621 * N1) 100000
    (pairsMidBoxes.all fun (d0, d1, p) =>
        Nat.blt (Nat.add t59 (cdiv (14 * p * N1) (100 * 256))) (crossBoxDn d0 d1 p 256 6 4)) &&
    (pairsLoBoxes.all fun (d0, d1, p) =>
        Nat.blt (Nat.add tLo (cdiv (14 * p * N1) (100 * 256))) (crossBoxDn d0 d1 p 256 7 4)) &&
    (pairsHiBoxes.all fun (d0, d1, p) =>
        Nat.blt (Nat.add tHi (cdiv (14 * p * N1) (100 * 256))) (crossBoxDn d0 d1 p 256 7 4))

private theorem pairs_cert : checkPairs = true := by decide +kernel

private theorem pairs_box_bound {d0 d1 p m_pow num den : ℕ} {d : ℝ}
        (hm : m_pow ≤ 18) (hp : 0 < p) (hden : 0 < den)
        (hd1 : (d0 : ℝ) / 256 ≤ d) (hd2 : d ≤ (d1 : ℝ) / 256)
        (hcert : Nat.blt (Nat.add (cdiv (num * N1) den) (cdiv (14 * p * N1) (100 * 256)))
            (crossBoxDn d0 d1 p 256 m_pow 4) = true) :
        ∃ w, 0 ≤ w ∧ (num : ℝ) / (den : ℝ) + 0.14 * w < cross d w 1 := by
    refine ⟨(p : ℝ) / 256, by positivity, ?_⟩
    have hlt : cdiv (num * N1) den + cdiv (14 * p * N1) (100 * 256) <
            crossBoxDn d0 d1 p 256 m_pow 4 := Nat.blt_eq.mp hcert
    have hval : val ((cdiv (num * N1) den + cdiv (14 * p * N1) (100 * 256) : ℕ) : ℤ) <
            val (crossBoxDn d0 d1 p 256 m_pow 4 : ℤ) := val_lt (by exact_mod_cast hlt)
    have hN : (N1 : ℝ) = 2 ^ 40 := by norm_num [N1]
    have h_a : (num : ℝ) / (den : ℝ) ≤ val (cdiv (num * N1) den : ℤ) := by
        have h := val_cdiv_ge (num * N1) hden
        unfold val; rw [le_div_iff₀ (by positivity)]
        have : (num : ℝ) / (den : ℝ) * 2 ^ 40 = ((num * N1 : ℕ) : ℝ) / (den : ℝ) := by
            push_cast; rw [hN]; ring
        rw [this]; exact_mod_cast h
    have h_b : 0.14 * ((p : ℝ) / 256) ≤ val (cdiv (14 * p * N1) (100 * 256) : ℤ) := by
        have h := val_cdiv_ge (14 * p * N1) (d := 100 * 256) (by norm_num)
        unfold val; rw [le_div_iff₀ (by positivity)]
        have : 0.14 * ((p : ℝ) / 256) * 2 ^ 40 =
                ((14 * p * N1 : ℕ) : ℝ) / ((100 * 256 : ℕ) : ℝ) := by push_cast; rw [hN]; ring
        rw [this]; exact_mod_cast h
    have hbox_le := crossBoxDn_le (d0 := d0) (d1 := d1) (p := p) (q := 256) (m_pow := m_pow) (U := 4)
        hm hp (by decide) hd1 hd2
    have h256 : ((256 : ℕ) : ℝ) / 256 = 1 := by norm_num
    rw [h256] at hbox_le
    rw [Nat.cast_add, val_add] at hval
    linarith

private theorem pairs_mid {d : ℝ} (h1 : 355 / 256 ≤ d) (h2 : d ≤ 984 / 256) :
        ∃ w, 0 ≤ w ∧ 0.59 + 0.14 * w < cross d w 1 := by
    have hall : pairsMidBoxes.all (fun (d0, d1, p) =>
            Nat.blt (Nat.add (cdiv (59 * N1) 100) (cdiv (14 * p * N1) (100 * 256)))
                (crossBoxDn d0 d1 p 256 6 4)) = true := by
        have h := pairs_cert; unfold checkPairs at h; simp only [Bool.and_eq_true] at h; exact h.1.1
    have hbox : ∃ b ∈ pairsMidBoxes, (b.1 : ℝ) / 256 ≤ d ∧ d ≤ (b.2.1 : ℝ) / 256 := by
        unfold pairsMidBoxes
        by_cases c1 : d ≤ 359 / 256; · exact ⟨(355, 359, 640), by simp, h1, c1⟩
        by_cases c2 : d ≤ 375 / 256; · exact ⟨(359, 375, 640), by simp, by linarith, c2⟩
        by_cases c3 : d ≤ 439 / 256; · exact ⟨(375, 439, 704), by simp, by linarith, c3⟩
        by_cases c4 : d ≤ 695 / 256; · exact ⟨(439, 695, 832), by simp, by linarith, c4⟩
        by_cases c5 : d ≤ 951 / 256; · exact ⟨(695, 951, 960), by simp, by linarith, c5⟩
        exact ⟨(951, 984, 896), by simp, by linarith, h2⟩
    obtain ⟨⟨d0, d1, p⟩, hmem, hd1, hd2⟩ := hbox
    have hp : 0 < p := by
        simp only [pairsMidBoxes, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hmem
        rcases hmem with ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;> decide
    have ⟨w, hw, hlt⟩ := pairs_box_bound (by decide) hp (by decide) hd1 hd2
        (List.all_eq_true.mp hall (d0, d1, p) hmem)
    exact ⟨w, hw, by norm_num at hlt; linarith⟩

private theorem pairs_lo {d : ℝ} (h1 : 352 / 256 ≤ d) (h2 : d ≤ 355 / 256) :
        ∃ w, 0 ≤ w ∧ 0.58380 + 0.14 * w < cross d w 1 := by
    have hall : pairsLoBoxes.all (fun (d0, d1, p) =>
            Nat.blt (Nat.add (cdiv (58380 * N1) 100000) (cdiv (14 * p * N1) (100 * 256)))
                (crossBoxDn d0 d1 p 256 7 4)) = true := by
        have h := pairs_cert; unfold checkPairs at h; simp only [Bool.and_eq_true] at h; exact h.1.2
    have hbox : ∃ b ∈ pairsLoBoxes, (b.1 : ℝ) / 256 ≤ d ∧ d ≤ (b.2.1 : ℝ) / 256 := by
        unfold pairsLoBoxes
        by_cases c1 : d ≤ 353 / 256; · exact ⟨(352, 353, 636), by simp, h1, c1⟩
        by_cases c2 : d ≤ 354 / 256; · exact ⟨(353, 354, 640), by simp, by linarith, c2⟩
        exact ⟨(354, 355, 640), by simp, by linarith, h2⟩
    obtain ⟨⟨d0, d1, p⟩, hmem, hd1, hd2⟩ := hbox
    have hp : 0 < p := by
        simp only [pairsLoBoxes, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hmem
        rcases hmem with ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;> decide
    have ⟨w, hw, hlt⟩ := pairs_box_bound (by decide) hp (by decide) hd1 hd2
        (List.all_eq_true.mp hall (d0, d1, p) hmem)
    exact ⟨w, hw, by norm_num at hlt; linarith⟩

private theorem pairs_hi {d : ℝ} (h1 : 984 / 256 ≤ d) (h2 : d ≤ 1560 / 256) :
        ∃ w, 0 ≤ w ∧ 0.00621 + 0.14 * w < cross d w 1 := by
    have hall : pairsHiBoxes.all (fun (d0, d1, p) =>
            Nat.blt (Nat.add (cdiv (621 * N1) 100000) (cdiv (14 * p * N1) (100 * 256)))
                (crossBoxDn d0 d1 p 256 7 4)) = true := by
        have h := pairs_cert; unfold checkPairs at h; simp only [Bool.and_eq_true] at h; exact h.2
    have hbox : ∃ b ∈ pairsHiBoxes, (b.1 : ℝ) / 256 ≤ d ∧ d ≤ (b.2.1 : ℝ) / 256 := by
        unfold pairsHiBoxes
        by_cases c1 : d ≤ 1240 / 256; · exact ⟨(984, 1240, 256), by simp, h1, c1⟩
        by_cases c2 : d ≤ 1496 / 256; · exact ⟨(1240, 1496, 32), by simp, by linarith, c2⟩
        exact ⟨(1496, 1560, 16), by simp, by linarith, h2⟩
    obtain ⟨⟨d0, d1, p⟩, hmem, hd1, hd2⟩ := hbox
    have hp : 0 < p := by
        simp only [pairsHiBoxes, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at hmem
        rcases hmem with ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;> decide
    have ⟨w, hw, hlt⟩ := pairs_box_bound (by decide) hp (by decide) hd1 hd2
        (List.all_eq_true.mp hall (d0, d1, p) hmem)
    exact ⟨w, hw, by norm_num at hlt; linarith⟩

private theorem cross_symm_nonneg (e v : ℝ) (hv : 0 ≤ v) : cross e 1 v = cross e v 1 := by
    rcases hv.eq_or_lt with rfl | hpos
    · rw [cross_zero_right, cross_zero_left]
    · exact cross_symm e 1 v one_pos hpos

theorem pairs_away (d e : ℝ) (hd : 11 / 8 ≤ d) (he : 11 / 8 ≤ e) (hsum : d + e ≤ 239 / 32) :
        ∃ w v, 0 ≤ w ∧ 0 ≤ v ∧ 0.59 + 0.14 * (w + v) < cross d w 1 + cross e 1 v := by
    by_cases hdm : 355 / 256 ≤ d ∧ d ≤ 984 / 256
    · obtain ⟨w, hw, hlt⟩ := pairs_mid hdm.1 hdm.2
      exact ⟨w, 0, hw, le_rfl, by rw [cross_zero_right]; linarith⟩
    by_cases hem : 355 / 256 ≤ e ∧ e ≤ 984 / 256
    · obtain ⟨v, hv, hlt⟩ := pairs_mid hem.1 hem.2
      exact ⟨0, v, le_rfl, hv, by rw [cross_zero_left, cross_symm_nonneg e v hv]; linarith⟩
    have hd_cases : d ≤ 355 / 256 ∨ 984 / 256 ≤ d := by
        by_contra h; push_neg at h; exact hdm ⟨h.1.le, h.2.le⟩
    have he_cases : e ≤ 355 / 256 ∨ 984 / 256 ≤ e := by
        by_contra h; push_neg at h; exact hem ⟨h.1.le, h.2.le⟩
    rcases hd_cases with hd_lo | hd_hi <;> rcases he_cases with he_lo | he_hi
    · obtain ⟨w, hw, h1⟩ := pairs_lo (by linarith) hd_lo
      obtain ⟨v, hv, h2⟩ := pairs_lo (by linarith) he_lo
      exact ⟨w, v, hw, hv, by rw [cross_symm_nonneg e v hv]; linarith⟩
    · obtain ⟨w, hw, h1⟩ := pairs_lo (by linarith) hd_lo
      obtain ⟨v, hv, h2⟩ := pairs_hi he_hi (by linarith)
      exact ⟨w, v, hw, hv, by rw [cross_symm_nonneg e v hv]; linarith⟩
    · obtain ⟨w, hw, h1⟩ := pairs_hi hd_hi (by linarith)
      obtain ⟨v, hv, h2⟩ := pairs_lo (by linarith) he_lo
      exact ⟨w, v, hw, hv, by rw [cross_symm_nonneg e v hv]; linarith⟩
    · linarith

private def longLoBoxes : List (ℕ × ℕ) :=
    [(506, 762), (762, 890), (890, 1018), (1018, 1082), (1082, 1114), (1114, 1152)]

private def checkLongLo : Bool :=
    let t := cdiv (36672788 * N1) 100000000
    longLoBoxes.all fun (d0, d1) =>
        let d2 := Nat.div (Nat.mul (Nat.mul d0 d0) N1) (100 * 65536)
        Nat.blt t (Nat.add d2 (Nat.div (crossBoxDn d0 d1 256 256 5 4) 2))

private theorem longLo_cert : checkLongLo = true := by decide +kernel

private theorem floor_long_lo {d : ℝ} (h1 : 1.98 ≤ d) (h2 : d ≤ 4.5) :
        0.36672788 < d ^ 2 / 100 + cross d 1 1 / 2 := by
    have hbox : ∃ b ∈ longLoBoxes, (b.1 : ℝ) / 256 ≤ d ∧ d ≤ (b.2 : ℝ) / 256 := by
        unfold longLoBoxes
        by_cases c1 : d ≤ 762 / 256; · exact ⟨(506, 762), by simp, by linarith, c1⟩
        by_cases c2 : d ≤ 890 / 256; · exact ⟨(762, 890), by simp, by linarith, c2⟩
        by_cases c3 : d ≤ 1018 / 256; · exact ⟨(890, 1018), by simp, by linarith, c3⟩
        by_cases c4 : d ≤ 1082 / 256; · exact ⟨(1018, 1082), by simp, by linarith, c4⟩
        by_cases c5 : d ≤ 1114 / 256; · exact ⟨(1082, 1114), by simp, by linarith, c5⟩
        exact ⟨(1114, 1152), by simp, by linarith, by linarith⟩
    obtain ⟨⟨d0, d1⟩, hmem, hd1, hd2⟩ := hbox
    have hcert := List.all_eq_true.mp longLo_cert (d0, d1) hmem
    have hlt : cdiv (36672788 * N1) 100000000 <
            d0 * d0 * N1 / (100 * 65536) + crossBoxDn d0 d1 256 256 5 4 / 2 := Nat.blt_eq.mp hcert
    have hval : val (cdiv (36672788 * N1) 100000000 : ℤ) <
            val ((d0 * d0 * N1 / (100 * 65536) + crossBoxDn d0 d1 256 256 5 4 / 2 : ℕ) : ℤ) :=
        val_lt (by exact_mod_cast hlt)
    have hN : (N1 : ℝ) = 2 ^ 40 := by norm_num [N1]
    have ht : (0.36672788 : ℝ) ≤ val (cdiv (36672788 * N1) 100000000 : ℤ) := by
        have h := val_cdiv_ge (36672788 * N1) (d := 100000000) (by norm_num)
        unfold val; rw [le_div_iff₀ (by positivity)]
        have : (0.36672788 : ℝ) * 2 ^ 40 = ((36672788 * N1 : ℕ) : ℝ) / 100000000 := by
            push_cast; rw [hN]; ring
        rw [this]; exact_mod_cast h
    have hd2_le : val ((d0 * d0 * N1 / (100 * 65536) : ℕ) : ℤ) ≤ d ^ 2 / 100 := by
        have h := val_ndiv_le (d0 * d0 * N1) (d := 100 * 65536) (by norm_num)
        have h1' : val ((d0 * d0 * N1 / (100 * 65536) : ℕ) : ℤ) ≤ ((d0 : ℝ) / 256) ^ 2 / 100 := by
            unfold val
            have : ((d0 * d0 * N1 : ℕ) : ℝ) / ((100 * 65536 : ℕ) : ℝ) / 2 ^ 40 =
                    ((d0 : ℝ) / 256) ^ 2 / 100 := by push_cast; rw [hN]; ring
            rw [← this, Int.cast_natCast]
            exact div_le_div_of_nonneg_right h (by positivity)
        have hsq : ((d0 : ℝ) / 256) ^ 2 ≤ d ^ 2 := by
            have hnn : (0 : ℝ) ≤ (d0 : ℝ) / 256 := by positivity
            nlinarith
        linarith
    have hc_le : val ((crossBoxDn d0 d1 256 256 5 4 / 2 : ℕ) : ℤ) ≤ cross d 1 1 / 2 := by
        have h1' : val ((crossBoxDn d0 d1 256 256 5 4 / 2 : ℕ) : ℤ) ≤
                val (crossBoxDn d0 d1 256 256 5 4 : ℤ) / 2 := by
            rw [Int.natCast_div]; exact val_ediv_le (crossBoxDn d0 d1 256 256 5 4 : ℤ) (d := 2) (by norm_num)
        have h2' := crossBoxDn_le (d0 := d0) (d1 := d1) (p := 256) (q := 256) (m_pow := 5) (U := 4)
            (by decide) (by decide) (by decide) hd1 hd2
        norm_num at h2'
        linarith
    rw [Nat.cast_add, val_add] at hval
    linarith

/-! ### Section 5: Convexity + Simpson + Trapezoid for `floor.long` on `[4.5, ∞)` -/

private theorem deriv_sech (a u : ℝ) :
        HasDerivAt (fun x => (cosh (a * x))⁻¹) (-a * sinh (a * u) / cosh (a * u) ^ 2) u := by
    have h1 : HasDerivAt (fun x => cosh (a * x)) (a * sinh (a * u)) u :=
        (((hasDerivAt_id u).const_mul a).cosh).congr_deriv (by simp only [id_eq]; ring)
    exact (h1.inv (cosh_pos_all _).ne').congr_deriv (by ring)

private theorem H_deriv1 (u d : ℝ) :
        HasDerivAt (fun x => x ^ 2 * exp (-(x ^ 2 / 8)) / cosh (x * u / 2))
            (exp (-(d ^ 2 / 8)) / cosh (d * u / 2) *
                (d * (2 - d ^ 2 / 4) - (d ^ 2 / 2) * u * (sinh (d * u / 2) / cosh (d * u / 2)))) d := by
    have hg : HasDerivAt (fun x => x ^ 2 * exp (-(x ^ 2 / 8)))
            (d * (2 - d ^ 2 / 4) * exp (-(d ^ 2 / 8))) d :=
        ((hasDerivAt_pow 2 d).mul (((hasDerivAt_pow 2 d).div_const 8).neg.exp)).congr_deriv
            (by norm_num; ring)
    have hc : HasDerivAt (fun x => cosh (x * u / 2)) (sinh (d * u / 2) * (u / 2)) d :=
        ((((hasDerivAt_id d).mul_const u).div_const 2).cosh).congr_deriv (by simp only [id_eq]; ring)
    refine (hg.div hc (cosh_pos_all _).ne').congr_deriv ?_
    have hcp := (cosh_pos_all (d * u / 2)).ne'
    field_simp

private theorem H_deriv2 (u d : ℝ) :
        HasDerivAt
            (fun x => exp (-(x ^ 2 / 8)) / cosh (x * u / 2) *
                (x * (2 - x ^ 2 / 4) - (x ^ 2 / 2) * u * (sinh (x * u / 2) / cosh (x * u / 2))))
            (exp (-(d ^ 2 / 8)) / cosh (d * u / 2) *
                ((2 - 5 * d ^ 2 / 4 + d ^ 4 / 16) +
                 (d ^ 2 / 2 - 4) * (d * u / 2) * (sinh (d * u / 2) / cosh (d * u / 2)) +
                 (d * u / 2) ^ 2 * (2 * (sinh (d * u / 2) / cosh (d * u / 2)) ^ 2 - 1))) d := by
    have he : HasDerivAt (fun x => exp (-(x ^ 2 / 8))) (-(d / 4) * exp (-(d ^ 2 / 8))) d :=
        (((hasDerivAt_pow 2 d).div_const 8).neg.exp).congr_deriv (by norm_num; ring)
    have hc : HasDerivAt (fun x => cosh (x * u / 2)) (sinh (d * u / 2) * (u / 2)) d :=
        ((((hasDerivAt_id d).mul_const u).div_const 2).cosh).congr_deriv (by simp only [id_eq]; ring)
    have hs : HasDerivAt (fun x => sinh (x * u / 2)) (cosh (d * u / 2) * (u / 2)) d :=
        ((((hasDerivAt_id d).mul_const u).div_const 2).sinh).congr_deriv (by simp only [id_eq]; ring)
    have hf1 := he.div hc (cosh_pos_all _).ne'
    have hpoly : HasDerivAt (fun x => x * (2 - x ^ 2 / 4)) (2 - 3 * d ^ 2 / 4) d :=
        ((hasDerivAt_id d).mul (((hasDerivAt_pow 2 d).div_const 4).const_sub 2)).congr_deriv
            (by simp only [id_eq]; norm_num; ring)
    have hth := hs.div hc (cosh_pos_all _).ne'
    have hsq : HasDerivAt (fun x => (x ^ 2 / 2) * u) (d * u) d :=
        (((hasDerivAt_pow 2 d).div_const 2).mul_const u).congr_deriv (by simp)
    have hf2 := hpoly.sub (hsq.mul hth)
    refine (hf1.mul hf2).congr_deriv ?_
    have hcp : cosh (d * u / 2) ≠ 0 := (cosh_pos_all _).ne'
    simp only [Pi.div_apply, Pi.sub_apply, Pi.mul_apply]
    field_simp
    ring_nf

private theorem H_deriv2_nonneg {u d : ℝ} (hu : 0 ≤ u) (hd : 4.5 ≤ d) :
        0 ≤ exp (-(d ^ 2 / 8)) / cosh (d * u / 2) *
            ((2 - 5 * d ^ 2 / 4 + d ^ 4 / 16) +
             (d ^ 2 / 2 - 4) * (d * u / 2) * (sinh (d * u / 2) / cosh (d * u / 2)) +
             (d * u / 2) ^ 2 * (2 * (sinh (d * u / 2) / cosh (d * u / 2)) ^ 2 - 1)) := by
    set x := d * u / 2
    have hx : 0 ≤ x := by unfold x; positivity
    have hcp : 0 < cosh x := cosh_pos_all x
    have hsh : 0 ≤ sinh x := Real.sinh_nonneg_iff.mpr hx
    set T := sinh x / cosh x
    have hT0 : 0 ≤ T := div_nonneg hsh hcp.le
    have hc0 : 2 ≤ 2 - 5 * d ^ 2 / 4 + d ^ 4 / 16 := by
        have hd2 : 20.25 ≤ d ^ 2 := by nlinarith
        nlinarith
    have hc1 : 0 ≤ d ^ 2 / 2 - 4 := by nlinarith
    apply mul_nonneg (div_nonneg (exp_pos _).le hcp.le)
    rcases le_total x 1 with hx1 | hx1
    · have h1 : -1 ≤ x ^ 2 * (2 * T ^ 2 - 1) := by nlinarith [sq_nonneg x, sq_nonneg T]
      nlinarith [mul_nonneg (mul_nonneg hc1 hx) hT0]
    · -- For x ≥ 1, e^{2x} ≥ e^2 > 7, so T = (e^{2x} - 1)/(e^{2x} + 1) ≥ 3/4, hence 2T^2 - 1 > 0
      have he : (7 : ℝ) ≤ exp (2 * x) := by
          have h1 : (2.7 : ℝ) ≤ exp 1 := by linarith [Real.exp_one_gt_d9]
          have h2 : (7 : ℝ) ≤ exp 2 := by
              rw [show (2 : ℝ) = 1 + 1 by ring, exp_add]; nlinarith
          exact h2.trans (exp_le_exp.mpr (by linarith))
      have hT_eq : T = (exp (2 * x) - 1) / (exp (2 * x) + 1) := by
          unfold T; rw [Real.sinh_eq, Real.cosh_eq]
          have h2x : exp (2 * x) = exp x * exp x := by
              rw [show 2 * x = x + x by ring, exp_add]
          have hne : exp (-x) = (exp x)⁻¹ := exp_neg x
          rw [h2x, hne]
          have hep := (exp_pos x).ne'
          have h1 : 0 < exp x + (exp x)⁻¹ := by positivity
          have h2 : 0 < exp x * exp x + 1 := by positivity
          field_simp
      have hT34 : (3 / 4 : ℝ) ≤ T := by
          rw [hT_eq, le_div_iff₀ (by linarith)]; linarith
      have hpos : 0 ≤ 2 * T ^ 2 - 1 := by nlinarith
      nlinarith [mul_nonneg (mul_nonneg hc1 hx) hT0, mul_nonneg (sq_nonneg x) hpos]

private theorem H_tangent {u d0 d : ℝ} (hu : 0 ≤ u) (hd0 : 4.5 ≤ d0) (hd : 4.5 ≤ d) :
        d0 ^ 2 * exp (-(d0 ^ 2 / 8)) / cosh (d0 * u / 2) +
            exp (-(d0 ^ 2 / 8)) / cosh (d0 * u / 2) *
                (d0 * (2 - d0 ^ 2 / 4) - (d0 ^ 2 / 2) * u * (sinh (d0 * u / 2) / cosh (d0 * u / 2))) *
                (d - d0) ≤
            d ^ 2 * exp (-(d ^ 2 / 8)) / cosh (d * u / 2) := by
    let H := fun x => x ^ 2 * exp (-(x ^ 2 / 8)) / cosh (x * u / 2)
    let H1 := fun x => exp (-(x ^ 2 / 8)) / cosh (x * u / 2) *
        (x * (2 - x ^ 2 / 4) - (x ^ 2 / 2) * u * (sinh (x * u / 2) / cosh (x * u / 2)))
    have hmono : MonotoneOn H1 (Ici 4.5) := by
        apply monotoneOn_of_deriv_nonneg (convex_Ici 4.5)
        · have hc : Continuous H1 := by
              unfold H1
              refine Continuous.mul (Continuous.div (by fun_prop) (by fun_prop) fun x => (cosh_pos_all _).ne') ?_
              refine Continuous.sub (by fun_prop) (Continuous.mul (by fun_prop)
                  (Continuous.div (by fun_prop) (by fun_prop) fun x => (cosh_pos_all _).ne'))
          exact hc.continuousOn
        · intro x _; exact (H_deriv2 u x).differentiableAt.differentiableWithinAt
        · intro x hx
          rw [(H_deriv2 u x).deriv]
          exact H_deriv2_nonneg hu (interior_subset hx)
    have hdiff : ∀ x : ℝ, HasDerivAt (fun x => H x - (H d0 + H1 d0 * (x - d0))) (H1 x - H1 d0) x :=
        fun x => by
            have h1 := H_deriv1 u x
            have h2 := (((hasDerivAt_id x).sub_const d0).const_mul (H1 d0)).const_add (H d0)
            exact (h1.sub h2).congr_deriv (by ring)
    rcases le_total d0 d with h | h
    · have h0 := le_of_deriv_Icc h (fun x _ _ => hdiff x) (fun x hx1 _ => by
          have := hmono hd0 (hd0.trans hx1) hx1; linarith)
      dsimp only [H, H1] at h0
      simp only [sub_self, mul_zero, add_zero] at h0
      linarith
    · have h0 := le_of_deriv_Icc h (fun x _ _ => (hdiff x).neg) (fun x hx1 hx2 => by
          have := hmono (hd.trans hx1) hd0 hx2; linarith)
      change -(H d - (H d0 + H1 d0 * (d - d0))) ≤ -(H d0 - (H d0 + H1 d0 * (d0 - d0))) at h0
      dsimp only [H, H1] at h0
      simp only [sub_self, mul_zero, add_zero] at h0
      linarith

/-- Symmetric trapezoid error: `|∫_a^b f - (b-a)/2*(f a + f b)| ≤ M * (b-a)^3 / 12`. -/
private theorem trapezoid_error {f f1 f2 : ℝ → ℝ} {a b M : ℝ} (hab : a ≤ b) (_hM : 0 ≤ M)
        (h1 : ∀ x, HasDerivAt f (f1 x) x)
        (h2 : ∀ x, HasDerivAt f1 (f2 x) x)
        (hb2 : ∀ x ∈ Icc a b, |f2 x| ≤ M) :
        |(∫ x in a..b, f x) - (b - a) / 2 * (f a + f b)| ≤ M * (b - a) ^ 3 / 12 := by
    rcases eq_or_lt_of_le hab with rfl | hlt
    · simp
    have hcf : Continuous f := continuous_iff_continuousAt.mpr fun x => (h1 x).continuousAt
    set m := (a + b) / 2
    set R := (b - a) / 2
    have hR : 0 < R := by unfold R; linarith
    let T := fun r => (∫ x in (m - r)..(m + r), f x) - r * (f (m - r) + f (m + r))
    have hT0 : T 0 = 0 := by simp [T]
    have hTR : T R = (∫ x in a..b, f x) - (b - a) / 2 * (f a + f b) := by
        unfold T m R; ring_nf
    have hI : ∀ r, HasDerivAt (fun t => ∫ x in (m - t)..(m + t), f x) (f (m + r) + f (m - r)) r := by
        intro r
        have hp : HasDerivAt (fun t => ∫ x in m..(m + t), f x) (f (m + r)) r := by
            have hd := intervalIntegral.integral_hasDerivAt_right
                (hcf.intervalIntegrable m (m + r))
                (hcf.stronglyMeasurableAtFilter volume _) hcf.continuousAt
            exact (hd.comp r ((hasDerivAt_id r).const_add m)).congr_deriv (by ring)
        have hm' : HasDerivAt (fun t => ∫ x in m..(m - t), f x) (-f (m - r)) r := by
            have hd := intervalIntegral.integral_hasDerivAt_right
                (hcf.intervalIntegrable m (m - r))
                (hcf.stronglyMeasurableAtFilter volume _) hcf.continuousAt
            exact (hd.comp r ((hasDerivAt_id r).const_sub m)).congr_deriv (by ring)
        have heq : (fun t => ∫ x in (m - t)..(m + t), f x) =
                fun t => (∫ x in m..(m + t), f x) - (∫ x in m..(m - t), f x) := by
            funext t
            have hjoin := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
                (hcf.intervalIntegrable m (m - t)) (hcf.intervalIntegrable (m - t) (m + t))
            linarith
        rw [heq]
        exact (hp.sub hm').congr_deriv (by ring)
    have hderivT : ∀ r, HasDerivAt T (-r * (f1 (m + r) - f1 (m - r))) r := by
        intro r
        have hfm : HasDerivAt (fun t => f (m - t)) (-f1 (m - r)) r :=
            ((h1 (m - r)).comp r ((hasDerivAt_id r).const_sub m)).congr_deriv (by ring)
        have hfp : HasDerivAt (fun t => f (m + t)) (f1 (m + r)) r :=
            ((h1 (m + r)).comp r ((hasDerivAt_id r).const_add m)).congr_deriv (by ring)
        have hprod := (hasDerivAt_id r).mul (hfm.add hfp)
        exact ((hI r).sub hprod).congr_deriv (by simp only [Pi.add_apply, id_eq]; ring)
    have hbound : ∀ r ∈ Icc (0 : ℝ) R, |(-r * (f1 (m + r) - f1 (m - r)))| ≤ 2 * M * r ^ 2 := by
        intro r hr
        have hsub : m - r ≤ m + r := by linarith [hr.1]
        have hinc : Icc (m - r) (m + r) ⊆ Icc a b := fun x hx =>
            ⟨by unfold m R at *; linarith [hx.1, hr.2], by unfold m R at *; linarith [hx.2, hr.2]⟩
        have hdiff1 : f1 (m + r) - f1 (m - r) ≤ M * ((m + r) - (m - r)) := by
            have h := le_of_deriv_Icc hsub (fun x _ _ => ((hasDerivAt_id x).const_mul M).sub (h2 x))
                (fun x hx1 hx2 => by
                    have := (abs_le.mp (hb2 x (hinc ⟨hx1, hx2⟩))).2; linarith)
            simp only [Pi.sub_apply, id_eq] at h
            linarith
        have hdiff2 : -(M * ((m + r) - (m - r))) ≤ f1 (m + r) - f1 (m - r) := by
            have h := le_of_deriv_Icc hsub (fun x _ _ => (h2 x).add ((hasDerivAt_id x).const_mul M))
                (fun x hx1 hx2 => by
                    have := (abs_le.mp (hb2 x (hinc ⟨hx1, hx2⟩))).1; linarith)
            simp only [Pi.add_apply, id_eq] at h
            linarith
        have habs : |f1 (m + r) - f1 (m - r)| ≤ 2 * M * r := by
            rw [abs_le]; constructor <;> linarith
        rw [abs_mul, abs_neg, abs_of_nonneg hr.1]
        calc r * |f1 (m + r) - f1 (m - r)| ≤ r * (2 * M * r) := mul_le_mul_of_nonneg_left habs hr.1
            _ = 2 * M * r ^ 2 := by ring
    have hup : T R ≤ 2 / 3 * M * R ^ 3 := by
        have h := le_of_deriv_Icc hR.le
            (fun r _ _ => ((((hasDerivAt_pow 3 r).const_mul (2 / 3 * M))).sub (hderivT r)).congr_deriv
                (by norm_num; ring : 2 / 3 * M * (↑3 * r ^ (3 - 1)) - -r * (f1 (m + r) - f1 (m - r)) =
                    2 * M * r ^ 2 - (-r * (f1 (m + r) - f1 (m - r)))))
            (fun r hr1 hr2 => by
                have hb := (abs_le.mp (hbound r ⟨hr1, hr2⟩)).2; linarith)
        simp only [Pi.sub_apply, hT0, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
            mul_zero, sub_zero] at h
        linarith
    have hlo : -(2 / 3 * M * R ^ 3) ≤ T R := by
        have h := le_of_deriv_Icc hR.le
            (fun r _ _ => ((hderivT r).add ((hasDerivAt_pow 3 r).const_mul (2 / 3 * M))).congr_deriv
                (by norm_num; ring : -r * (f1 (m + r) - f1 (m - r)) + 2 / 3 * M * (↑3 * r ^ (3 - 1)) =
                    (-r * (f1 (m + r) - f1 (m - r))) + 2 * M * r ^ 2))
            (fun r hr1 hr2 => by
                have hb := (abs_le.mp (hbound r ⟨hr1, hr2⟩)).1; linarith)
        simp only [Pi.add_apply, hT0, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
            mul_zero, add_zero] at h
        linarith
    rw [← hTR, abs_le]
    have hEq : 2 / 3 * M * R ^ 3 = M * (b - a) ^ 3 / 12 := by unfold R; ring
    constructor <;> linarith

/-- Symmetric Simpson error: `|∫_a^b f - (b-a)/6*(f a + 4*f ((a+b)/2) + f b)| ≤ M * (b-a)^5 / 2880`. -/
private theorem simpson_error {f f1 f2 f3 f4 : ℝ → ℝ} {a b M : ℝ} (hab : a ≤ b) (_hM : 0 ≤ M)
        (h1 : ∀ x, HasDerivAt f (f1 x) x)
        (h2 : ∀ x, HasDerivAt f1 (f2 x) x)
        (h3 : ∀ x, HasDerivAt f2 (f3 x) x)
        (h4 : ∀ x, HasDerivAt f3 (f4 x) x)
        (hb4 : ∀ x ∈ Icc a b, |f4 x| ≤ M) :
        |(∫ x in a..b, f x) - (b - a) / 6 * (f a + 4 * f ((a + b) / 2) + f b)| ≤
            M * (b - a) ^ 5 / 2880 := by
    rcases eq_or_lt_of_le hab with rfl | hlt
    · simp
    have hcf : Continuous f := continuous_iff_continuousAt.mpr fun x => (h1 x).continuousAt
    set m := (a + b) / 2
    set R := (b - a) / 2
    have hR : 0 < R := by unfold R; linarith
    let S := fun r => (∫ x in (m - r)..(m + r), f x) - r / 3 * (f (m - r) + 4 * f m + f (m + r))
    let S1 := fun r => 2 / 3 * (f (m + r) + f (m - r) - 2 * f m) - r / 3 * (f1 (m + r) - f1 (m - r))
    let S2 := fun r => 1 / 3 * (f1 (m + r) - f1 (m - r)) - r / 3 * (f2 (m + r) + f2 (m - r))
    let S3 := fun r => -(r / 3) * (f3 (m + r) - f3 (m - r))
    have hI : ∀ r, HasDerivAt (fun t => ∫ x in (m - t)..(m + t), f x) (f (m + r) + f (m - r)) r := by
        intro r
        have hp : HasDerivAt (fun t => ∫ x in m..(m + t), f x) (f (m + r)) r := by
            have hd := intervalIntegral.integral_hasDerivAt_right
                (hcf.intervalIntegrable m (m + r))
                (hcf.stronglyMeasurableAtFilter volume _) hcf.continuousAt
            exact (hd.comp r ((hasDerivAt_id r).const_add m)).congr_deriv (by ring)
        have hm' : HasDerivAt (fun t => ∫ x in m..(m - t), f x) (-f (m - r)) r := by
            have hd := intervalIntegral.integral_hasDerivAt_right
                (hcf.intervalIntegrable m (m - r))
                (hcf.stronglyMeasurableAtFilter volume _) hcf.continuousAt
            exact (hd.comp r ((hasDerivAt_id r).const_sub m)).congr_deriv (by ring)
        have heq : (fun t => ∫ x in (m - t)..(m + t), f x) =
                fun t => (∫ x in m..(m + t), f x) - (∫ x in m..(m - t), f x) := by
            funext t
            have hjoin := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
                (hcf.intervalIntegrable m (m - t)) (hcf.intervalIntegrable (m - t) (m + t))
            linarith
        rw [heq]; exact (hp.sub hm').congr_deriv (by ring)
    have hdS : ∀ r, HasDerivAt S (S1 r) r := fun r => by
        have hfm : HasDerivAt (fun t => f (m - t)) (-f1 (m - r)) r :=
            ((h1 (m - r)).comp r ((hasDerivAt_id r).const_sub m)).congr_deriv (by ring)
        have hfp : HasDerivAt (fun t => f (m + t)) (f1 (m + r)) r :=
            ((h1 (m + r)).comp r ((hasDerivAt_id r).const_add m)).congr_deriv (by ring)
        have hterm := ((hasDerivAt_id r).div_const 3).mul ((hfm.add_const (4 * f m)).add hfp)
        exact ((hI r).sub hterm).congr_deriv (by unfold S1; simp only [Pi.add_apply, id_eq]; ring)
    have hdS1 : ∀ r, HasDerivAt S1 (S2 r) r := fun r => by
        have hfm : HasDerivAt (fun t => f (m - t)) (-f1 (m - r)) r :=
            ((h1 (m - r)).comp r ((hasDerivAt_id r).const_sub m)).congr_deriv (by ring)
        have hfp : HasDerivAt (fun t => f (m + t)) (f1 (m + r)) r :=
            ((h1 (m + r)).comp r ((hasDerivAt_id r).const_add m)).congr_deriv (by ring)
        have h1m : HasDerivAt (fun t => f1 (m - t)) (-f2 (m - r)) r :=
            ((h2 (m - r)).comp r ((hasDerivAt_id r).const_sub m)).congr_deriv (by ring)
        have h1p : HasDerivAt (fun t => f1 (m + t)) (f2 (m + r)) r :=
            ((h2 (m + r)).comp r ((hasDerivAt_id r).const_add m)).congr_deriv (by ring)
        have ha := ((hfp.add hfm).sub_const (2 * f m)).const_mul (2 / 3)
        have hb := ((hasDerivAt_id r).div_const 3).mul (h1p.sub h1m)
        exact (ha.sub hb).congr_deriv (by unfold S2; simp only [Pi.sub_apply, id_eq]; ring)
    have hdS2 : ∀ r, HasDerivAt S2 (S3 r) r := fun r => by
        have h1m : HasDerivAt (fun t => f1 (m - t)) (-f2 (m - r)) r :=
            ((h2 (m - r)).comp r ((hasDerivAt_id r).const_sub m)).congr_deriv (by ring)
        have h1p : HasDerivAt (fun t => f1 (m + t)) (f2 (m + r)) r :=
            ((h2 (m + r)).comp r ((hasDerivAt_id r).const_add m)).congr_deriv (by ring)
        have h2m : HasDerivAt (fun t => f2 (m - t)) (-f3 (m - r)) r :=
            ((h3 (m - r)).comp r ((hasDerivAt_id r).const_sub m)).congr_deriv (by ring)
        have h2p : HasDerivAt (fun t => f2 (m + t)) (f3 (m + r)) r :=
            ((h3 (m + r)).comp r ((hasDerivAt_id r).const_add m)).congr_deriv (by ring)
        have ha := (h1p.sub h1m).const_mul (1 / 3)
        have hb := ((hasDerivAt_id r).div_const 3).mul (h2p.add h2m)
        exact (ha.sub hb).congr_deriv (by unfold S3; simp only [Pi.add_apply, id_eq]; ring)
    have hbS3 : ∀ r ∈ Icc (0 : ℝ) R, |S3 r| ≤ 2 / 3 * M * r ^ 2 := by
        intro r hr
        have hsub : m - r ≤ m + r := by linarith [hr.1]
        have hinc : Icc (m - r) (m + r) ⊆ Icc a b := fun x hx =>
            ⟨by unfold m R at *; linarith [hx.1, hr.2], by unfold m R at *; linarith [hx.2, hr.2]⟩
        have hdiff1 : f3 (m + r) - f3 (m - r) ≤ M * ((m + r) - (m - r)) := by
            have h := le_of_deriv_Icc hsub (fun x _ _ => ((hasDerivAt_id x).const_mul M).sub (h4 x))
                (fun x hx1 hx2 => by
                    have := (abs_le.mp (hb4 x (hinc ⟨hx1, hx2⟩))).2; linarith)
            simp only [Pi.sub_apply, id_eq] at h
            linarith
        have hdiff2 : -(M * ((m + r) - (m - r))) ≤ f3 (m + r) - f3 (m - r) := by
            have h := le_of_deriv_Icc hsub (fun x _ _ => (h4 x).add ((hasDerivAt_id x).const_mul M))
                (fun x hx1 hx2 => by
                    have := (abs_le.mp (hb4 x (hinc ⟨hx1, hx2⟩))).1; linarith)
            simp only [Pi.add_apply, id_eq] at h
            linarith
        have habs : |f3 (m + r) - f3 (m - r)| ≤ 2 * M * r := by
            rw [abs_le]; constructor <;> linarith
        unfold S3; rw [abs_mul, abs_neg, abs_of_nonneg (by linarith [hr.1])]
        calc r / 3 * |f3 (m + r) - f3 (m - r)| ≤ r / 3 * (2 * M * r) :=
                mul_le_mul_of_nonneg_left habs (by linarith [hr.1])
            _ = 2 / 3 * M * r ^ 2 := by ring
    have hbS2 : ∀ r ∈ Icc (0 : ℝ) R, |S2 r| ≤ 2 / 9 * M * r ^ 3 := by
        intro r hr
        have h0 : S2 0 = 0 := by simp [S2]
        rw [abs_le]; constructor
        · have h := le_of_deriv_Icc hr.1
              (fun t _ _ => ((hdS2 t).add ((hasDerivAt_pow 3 t).const_mul (2 / 9 * M))).congr_deriv
                  (by norm_num; ring : S3 t + 2 / 9 * M * (↑3 * t ^ (3 - 1)) = S3 t + 2 / 3 * M * t ^ 2))
              (fun t ht1 ht2 => by
                  have hb := (abs_le.mp (hbS3 t ⟨ht1, ht2.trans hr.2⟩)).1; linarith)
          simp only [Pi.add_apply, h0, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
              mul_zero, add_zero] at h
          linarith
        · have h := le_of_deriv_Icc hr.1
              (fun t _ _ => (((hasDerivAt_pow 3 t).const_mul (2 / 9 * M)).sub (hdS2 t)).congr_deriv
                  (by norm_num; ring : 2 / 9 * M * (↑3 * t ^ (3 - 1)) - S3 t = 2 / 3 * M * t ^ 2 - S3 t))
              (fun t ht1 ht2 => by
                  have hb := (abs_le.mp (hbS3 t ⟨ht1, ht2.trans hr.2⟩)).2; linarith)
          simp only [Pi.sub_apply, h0, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
              mul_zero, sub_zero] at h
          linarith
    have hbS1 : ∀ r ∈ Icc (0 : ℝ) R, |S1 r| ≤ 1 / 18 * M * r ^ 4 := by
        intro r hr
        have h0 : S1 0 = 0 := by simp [S1]; ring
        rw [abs_le]; constructor
        · have h := le_of_deriv_Icc hr.1
              (fun t _ _ => ((hdS1 t).add ((hasDerivAt_pow 4 t).const_mul (1 / 18 * M))).congr_deriv
                  (by norm_num; ring : S2 t + 1 / 18 * M * (↑4 * t ^ (4 - 1)) = S2 t + 2 / 9 * M * t ^ 3))
              (fun t ht1 ht2 => by
                  have hb := (abs_le.mp (hbS2 t ⟨ht1, ht2.trans hr.2⟩)).1; linarith)
          simp only [Pi.add_apply, h0, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
              mul_zero, add_zero] at h
          linarith
        · have h := le_of_deriv_Icc hr.1
              (fun t _ _ => (((hasDerivAt_pow 4 t).const_mul (1 / 18 * M)).sub (hdS1 t)).congr_deriv
                  (by norm_num; ring : 1 / 18 * M * (↑4 * t ^ (4 - 1)) - S2 t = 2 / 9 * M * t ^ 3 - S2 t))
              (fun t ht1 ht2 => by
                  have hb := (abs_le.mp (hbS2 t ⟨ht1, ht2.trans hr.2⟩)).2; linarith)
          simp only [Pi.sub_apply, h0, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
              mul_zero, sub_zero] at h
          linarith
    have hS0 : S 0 = 0 := by simp [S]
    have hSR : S R = (∫ x in a..b, f x) - (b - a) / 6 * (f a + 4 * f ((a + b) / 2) + f b) := by
        unfold S m R; ring_nf
    have hup : S R ≤ 1 / 90 * M * R ^ 5 := by
        have h := le_of_deriv_Icc hR.le
            (fun t _ _ => (((hasDerivAt_pow 5 t).const_mul (1 / 90 * M)).sub (hdS t)).congr_deriv
                (by norm_num; ring : 1 / 90 * M * (↑5 * t ^ (5 - 1)) - S1 t = 1 / 18 * M * t ^ 4 - S1 t))
            (fun t ht1 ht2 => by
                have hb := (abs_le.mp (hbS1 t ⟨ht1, ht2⟩)).2; linarith)
        simp only [Pi.sub_apply, hS0, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
            mul_zero, sub_zero] at h
        linarith
    have hlo : -(1 / 90 * M * R ^ 5) ≤ S R := by
        have h := le_of_deriv_Icc hR.le
            (fun t _ _ => ((hdS t).add ((hasDerivAt_pow 5 t).const_mul (1 / 90 * M))).congr_deriv
                (by norm_num; ring : S1 t + 1 / 90 * M * (↑5 * t ^ (5 - 1)) = S1 t + 1 / 18 * M * t ^ 4))
            (fun t ht1 ht2 => by
                have hb := (abs_le.mp (hbS1 t ⟨ht1, ht2⟩)).1; linarith)
        simp only [Pi.add_apply, hS0, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
            mul_zero, add_zero] at h
        linarith
    rw [← hSR, abs_le]
    have hEq : 1 / 90 * M * R ^ 5 = M * (b - a) ^ 5 / 2880 := by unfold R; ring
    constructor <;> linarith

/-! #### Elementary derivative bounds for `F(u) = exp(-u²/2) / cosh(a u)` and `G(u) = u exp(-u²/2) sinh(a u) / cosh(a u)²` -/

private theorem exp_ge_poly3 {t : ℝ} (ht : 0 ≤ t) :
        1 + t + t ^ 2 / 2 + t ^ 3 / 6 ≤ exp t := by
    have h0 : ∀ x, 0 ≤ x → 1 + x ≤ exp x := fun x _ => by linarith [Real.add_one_le_exp x]
    have h1 : ∀ x, 0 ≤ x → 1 + x + x ^ 2 / 2 ≤ exp x := fun x hx => by
        have hd := le_of_deriv_Icc hx
            (fun y _ _ => ((Real.hasDerivAt_exp y).sub
                (((hasDerivAt_const y (1:ℝ)).add (hasDerivAt_id y)).add ((hasDerivAt_pow 2 y).div_const 2))).congr_deriv
                (by simp : exp y - (0 + 1 + ↑2 * y ^ (2 - 1) / 2) = exp y - (1 + y)))
            (fun y hy _ => by have := h0 y hy; linarith)
        simp at hd; linarith
    have hd := le_of_deriv_Icc ht
        (fun y _ _ => ((Real.hasDerivAt_exp y).sub
            ((((hasDerivAt_const y (1:ℝ)).add (hasDerivAt_id y)).add
                ((hasDerivAt_pow 2 y).div_const 2)).add ((hasDerivAt_pow 3 y).div_const 6))).congr_deriv
            (by simp; ring : exp y - (0 + 1 + ↑2 * y ^ (2 - 1) / 2 + ↑3 * y ^ (3 - 1) / 6) =
                exp y - (1 + y + y ^ 2 / 2)))
        (fun y hy _ => by have := h1 y hy; linarith)
    simp only [Pi.sub_apply, Pi.add_apply, id_eq, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
        zero_pow, zero_div, add_zero, exp_zero, sub_self] at hd
    linarith

private theorem gauss_deriv_bounds (u : ℝ) (hu : 0 ≤ u) :
        |exp (-(u ^ 2 / 2))| ≤ 1 ∧
        |-u * exp (-(u ^ 2 / 2))| ≤ 1 ∧
        |(u ^ 2 - 1) * exp (-(u ^ 2 / 2))| ≤ 1 ∧
        |(-u ^ 3 + 3 * u) * exp (-(u ^ 2 / 2))| ≤ 2 ∧
        |(u ^ 4 - 6 * u ^ 2 + 3) * exp (-(u ^ 2 / 2))| ≤ 3 := by
    set E := exp (u ^ 2 / 2)
    have hE : 0 < E := exp_pos _
    have hinv : exp (-(u ^ 2 / 2)) = E⁻¹ := exp_neg _
    have hpoly : 1 + u ^ 2 / 2 + u ^ 4 / 8 + u ^ 6 / 48 ≤ E := by
        have h := exp_ge_poly3 (t := u ^ 2 / 2) (by positivity)
        linarith
    have h1E : 1 ≤ E := by nlinarith [sq_nonneg u, sq_nonneg (u ^ 2), sq_nonneg (u ^ 3)]
    have hdiv (x C : ℝ) (hC : 0 ≤ C) (h1 : -(C * E) ≤ x) (h2 : x ≤ C * E) :
            |x * exp (-(u ^ 2 / 2))| ≤ C := by
        rw [hinv, abs_mul, abs_of_pos (inv_pos.mpr hE), ← div_eq_mul_inv, div_le_iff₀ hE, abs_le]
        exact ⟨h1, h2⟩
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · rw [abs_of_pos (exp_pos _), hinv, inv_le_one_iff₀]; exact Or.inr h1E
    · exact hdiv (-u) 1 zero_le_one (by nlinarith [sq_nonneg (u - 1), sq_nonneg (u ^ 2), sq_nonneg (u ^ 3)])
          (by nlinarith)
    · exact hdiv (u ^ 2 - 1) 1 zero_le_one (by nlinarith)
          (by nlinarith [sq_nonneg (u ^ 2 - 2), sq_nonneg (u ^ 3)])
    · exact hdiv (-u ^ 3 + 3 * u) 2 (by norm_num)
          (by nlinarith [sq_nonneg (u ^ 2 - 2 * u), sq_nonneg (u ^ 3)])
          (by nlinarith [sq_nonneg (u - 1), sq_nonneg (u ^ 2), sq_nonneg (u ^ 3),
              mul_nonneg hu (sq_nonneg (u - 1))])
    · exact hdiv (u ^ 4 - 6 * u ^ 2 + 3) 3 (by norm_num)
          (by nlinarith [sq_nonneg (u ^ 2 - 3), sq_nonneg (u ^ 3)])
          (by nlinarith [sq_nonneg (u ^ 3 - 8 * u), sq_nonneg (u ^ 2 - 4), sq_nonneg u])

private theorem F_deriv4_bound {a : ℝ} (ha : 0 < a) (ha_hi : a ≤ 2.593) :
        ∃ f1 f2 f3 f4 : ℝ → ℝ,
            (∀ u, HasDerivAt (fun x => exp (-(x ^ 2 / 2)) / cosh (a * x)) (f1 u) u) ∧
            (∀ u, HasDerivAt f1 (f2 u) u) ∧
            (∀ u, HasDerivAt f2 (f3 u) u) ∧
            (∀ u, HasDerivAt f3 (f4 u) u) ∧
            (∀ u, 0 ≤ u → |f4 u| ≤ 639) := by
    let g0 := fun u : ℝ => exp (-(u ^ 2 / 2))
    let g1 := fun u : ℝ => -u * exp (-(u ^ 2 / 2))
    let g2 := fun u : ℝ => (u ^ 2 - 1) * exp (-(u ^ 2 / 2))
    let g3 := fun u : ℝ => (-u ^ 3 + 3 * u) * exp (-(u ^ 2 / 2))
    let g4 := fun u : ℝ => (u ^ 4 - 6 * u ^ 2 + 3) * exp (-(u ^ 2 / 2))
    let S := fun u : ℝ => (cosh (a * u))⁻¹
    let T := fun u : ℝ => sinh (a * u) / cosh (a * u)
    let s0 := fun u : ℝ => S u
    let s1 := fun u : ℝ => -a * S u * T u
    let s2 := fun u : ℝ => a ^ 2 * S u * (2 * T u ^ 2 - 1)
    let s3 := fun u : ℝ => a ^ 3 * S u * T u * (5 - 6 * T u ^ 2)
    let s4 := fun u : ℝ => a ^ 4 * S u * (5 - 28 * T u ^ 2 + 24 * T u ^ 4)
    have hST : ∀ u, S u ^ 2 + T u ^ 2 = 1 := fun u => by
        unfold S T
        have hc := (cosh_pos_all (a * u)).ne'
        have hid := Real.cosh_sq_sub_sinh_sq (a * u)
        field_simp; linarith
    have hdS : ∀ u, HasDerivAt S (-a * S u * T u) u := fun u =>
        (deriv_sech a u).congr_deriv (by unfold S T; ring)
    have hdT : ∀ u, HasDerivAt T (a * (1 - T u ^ 2)) u := fun u => by
        have hs : HasDerivAt (fun x => sinh (a * x)) (a * cosh (a * u)) u :=
            (((hasDerivAt_id u).const_mul a).sinh).congr_deriv (by simp only [id_eq]; ring)
        have hc : HasDerivAt (fun x => cosh (a * x)) (a * sinh (a * u)) u :=
            (((hasDerivAt_id u).const_mul a).cosh).congr_deriv (by simp only [id_eq]; ring)
        refine (hs.div hc (cosh_pos_all _).ne').congr_deriv ?_
        unfold T
        have hcp := (cosh_pos_all (a * u)).ne'
        field_simp
    have hdg0 : ∀ u, HasDerivAt g0 (g1 u) u := exp_half_sq_deriv1
    have hdg1 : ∀ u, HasDerivAt g1 (g2 u) u := exp_half_sq_deriv2
    have hdg2 : ∀ u, HasDerivAt g2 (g3 u) u := fun u =>
        (((hasDerivAt_pow 2 u).sub_const 1).mul (hdg0 u)).congr_deriv (by unfold g1 g3; norm_num; ring)
    have hdg3 : ∀ u, HasDerivAt g3 (g4 u) u := fun u =>
        ((((hasDerivAt_pow 3 u).neg).add ((hasDerivAt_id u).const_mul 3)).mul (hdg0 u)).congr_deriv
            (by unfold g1 g4; norm_num; ring)
    have hds0 : ∀ u, HasDerivAt s0 (s1 u) u := hdS
    have hds1 : ∀ u, HasDerivAt s1 (s2 u) u := fun u =>
        (((hdS u).const_mul (-a)).mul (hdT u)).congr_deriv (by unfold s2; ring)
    have hds2 : ∀ u, HasDerivAt s2 (s3 u) u := fun u =>
        (((hdS u).const_mul (a ^ 2)).mul ((((hdT u).pow 2).const_mul 2).sub_const 1)).congr_deriv
            (by unfold s3; norm_num; ring)
    have hds3 : ∀ u, HasDerivAt s3 (s4 u) u := fun u => by
        have h1 := ((hdS u).const_mul (a ^ 3)).mul (hdT u)
        have h2 := ((((hdT u).pow 2).const_mul 6).const_sub 5)
        exact (h1.mul h2).congr_deriv (by unfold s4; simp only [Pi.mul_apply, Pi.pow_apply]; norm_num; ring)
    refine ⟨fun u => g1 u * s0 u + g0 u * s1 u,
        fun u => g2 u * s0 u + 2 * g1 u * s1 u + g0 u * s2 u,
        fun u => g3 u * s0 u + 3 * g2 u * s1 u + 3 * g1 u * s2 u + g0 u * s3 u,
        fun u => g4 u * s0 u + 4 * g3 u * s1 u + 6 * g2 u * s2 u + 4 * g1 u * s3 u + g0 u * s4 u,
        ?_, ?_, ?_, ?_, ?_⟩
    · intro u
      have heq : (fun x => exp (-(x ^ 2 / 2)) / cosh (a * x)) = fun x => g0 x * s0 x := by
          funext x; unfold g0 s0 S; rw [div_eq_mul_inv]
      rw [heq]; exact (hdg0 u).mul (hds0 u)
    · intro u
      exact (((hdg1 u).mul (hds0 u)).add ((hdg0 u).mul (hds1 u))).congr_deriv (by ring)
    · intro u
      exact ((((hdg2 u).mul (hds0 u)).add (((hdg1 u).const_mul 2).mul (hds1 u))).add
          ((hdg0 u).mul (hds2 u))).congr_deriv (by ring)
    · intro u
      exact (((((hdg3 u).mul (hds0 u)).add (((hdg2 u).const_mul 3).mul (hds1 u))).add
          (((hdg1 u).const_mul 3).mul (hds2 u))).add ((hdg0 u).mul (hds3 u))).congr_deriv (by ring)
    · intro u hu
      obtain ⟨bg0, bg1, bg2, bg3, bg4⟩ := gauss_deriv_bounds u hu
      have hS0 : 0 < S u := inv_pos.mpr (cosh_pos_all _)
      have hS1 : S u ≤ 1 := by unfold S; rw [inv_le_one_iff₀]; exact Or.inr (one_le_cosh _)
      have hT2 : T u ^ 2 ≤ 1 := by nlinarith [hST u, sq_nonneg (S u)]
      have hT_abs : |T u| ≤ 1 := abs_le.mpr ⟨by nlinarith, by nlinarith⟩
      have hST1 : S u * |T u| ≤ 1 := by nlinarith [hS0, hS1, hT_abs, abs_nonneg (T u)]
      have bs0 : |s0 u| ≤ 1 := by unfold s0; rw [abs_of_pos hS0]; exact hS1
      have bs1 : |s1 u| ≤ a := by
          unfold s1; rw [abs_mul, abs_mul, abs_neg, abs_of_pos ha, abs_of_pos hS0, mul_assoc]
          nlinarith [ha, hST1]
      have bs2 : |s2 u| ≤ a ^ 2 := by
          unfold s2; rw [abs_mul, abs_mul, abs_of_pos (sq_pos_of_pos ha), abs_of_pos hS0, mul_assoc]
          have h2T : |2 * T u ^ 2 - 1| ≤ 1 := by rw [abs_le]; constructor <;> nlinarith [sq_nonneg (T u), hT2]
          have hprod : S u * |2 * T u ^ 2 - 1| ≤ 1 := by nlinarith [hS0, hS1, h2T, abs_nonneg (2 * T u ^ 2 - 1)]
          nlinarith [sq_pos_of_pos ha, hprod]
      have bs3 : |s3 u| ≤ 5 * a ^ 3 := by
          unfold s3; rw [abs_mul, abs_mul, abs_mul, abs_of_pos (pow_pos ha 3), abs_of_pos hS0]
          have h56 : |5 - 6 * T u ^ 2| ≤ 5 := by rw [abs_le]; constructor <;> nlinarith [sq_nonneg (T u), hT2]
          have hprod : (S u * |T u|) * |5 - 6 * T u ^ 2| ≤ 5 := by
              nlinarith [hST1, h56, abs_nonneg (5 - 6 * T u ^ 2), mul_nonneg hS0.le (abs_nonneg (T u))]
          have : a ^ 3 * S u * |T u| * |5 - 6 * T u ^ 2| = a ^ 3 * ((S u * |T u|) * |5 - 6 * T u ^ 2|) := by ring
          rw [this]; nlinarith [pow_pos ha 3, hprod]
      have bs4 : |s4 u| ≤ 5 * a ^ 4 := by
          unfold s4; rw [abs_mul, abs_mul, abs_of_pos (pow_pos ha 4), abs_of_pos hS0, mul_assoc]
          have hpoly : |5 - 28 * T u ^ 2 + 24 * T u ^ 4| ≤ 5 := by
              rw [abs_le]; constructor
              · nlinarith only [sq_nonneg (12 * T u ^ 2 - 7)]
              · nlinarith only [sq_nonneg (T u), hT2, mul_nonneg (sq_nonneg (T u)) (sub_nonneg.mpr hT2)]
          have hprod : S u * |5 - 28 * T u ^ 2 + 24 * T u ^ 4| ≤ 5 := by
              have h1 := mul_le_mul hS1 hpoly (abs_nonneg _) zero_le_one
              linarith only [h1]
          have h2 := mul_le_mul_of_nonneg_left hprod (pow_pos ha 4).le
          linarith only [h2]
      have t0 : |g4 u * s0 u| ≤ 3 := by
          rw [abs_mul]; have h := mul_le_mul bg4 bs0 (abs_nonneg _) (by norm_num); linarith only [h]
      have t1 : |4 * g3 u * s1 u| ≤ 8 * a := by
          rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 4)]
          have h : |g3 u| * |s1 u| ≤ 2 * a := mul_le_mul bg3 bs1 (abs_nonneg _) (by norm_num)
          linarith only [h]
      have t2 : |6 * g2 u * s2 u| ≤ 6 * a ^ 2 := by
          rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 6)]
          have h : |g2 u| * |s2 u| ≤ 1 * a ^ 2 := mul_le_mul bg2 bs2 (abs_nonneg _) (by norm_num)
          linarith only [h]
      have t3 : |4 * g1 u * s3 u| ≤ 20 * a ^ 3 := by
          rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 4)]
          have h : |g1 u| * |s3 u| ≤ 1 * (5 * a ^ 3) := mul_le_mul bg1 bs3 (abs_nonneg _) (by norm_num)
          linarith only [h]
      have t4 : |g0 u * s4 u| ≤ 5 * a ^ 4 := by
          rw [abs_mul]
          have h : |g0 u| * |s4 u| ≤ 1 * (5 * a ^ 4) := mul_le_mul bg0 bs4 (abs_nonneg _) (by norm_num)
          linarith only [h]
      have hsum := (abs_add_le _ _).trans (add_le_add
          ((abs_add_le _ _).trans (add_le_add
              ((abs_add_le _ _).trans (add_le_add
                  ((abs_add_le _ _).trans (add_le_add t0 t1)) t2)) t3)) t4)
      have ha2 : a ^ 2 ≤ 2.593 ^ 2 := pow_le_pow_left₀ ha.le ha_hi 2
      have ha3 : a ^ 3 ≤ 2.593 ^ 3 := pow_le_pow_left₀ ha.le ha_hi 3
      have ha4 : a ^ 4 ≤ 2.593 ^ 4 := pow_le_pow_left₀ ha.le ha_hi 4
      linarith only [hsum, ha_hi, ha2, ha3, ha4]

private theorem G_deriv2_bound {a : ℝ} (ha : 0 < a) (ha_hi : a ≤ 2.593) :
        ∃ g1' g2' : ℝ → ℝ,
            (∀ u, HasDerivAt (fun x => x * exp (-(x ^ 2 / 2)) * sinh (a * x) / cosh (a * x) ^ 2) (g1' u) u) ∧
            (∀ u, HasDerivAt g1' (g2' u) u) ∧
            (∀ u, 0 ≤ u → |g2' u| ≤ 23) := by
    let p0 := fun u : ℝ => u * exp (-(u ^ 2 / 2))
    let p1 := fun u : ℝ => (1 - u ^ 2) * exp (-(u ^ 2 / 2))
    let p2 := fun u : ℝ => (u ^ 3 - 3 * u) * exp (-(u ^ 2 / 2))
    let S := fun u : ℝ => (cosh (a * u))⁻¹
    let T := fun u : ℝ => sinh (a * u) / cosh (a * u)
    let q0 := fun u : ℝ => S u * T u
    let q1 := fun u : ℝ => a * S u * (1 - 2 * T u ^ 2)
    let q2 := fun u : ℝ => a ^ 2 * S u * T u * (6 * T u ^ 2 - 5)
    have hST : ∀ u, S u ^ 2 + T u ^ 2 = 1 := fun u => by
        unfold S T
        have hc := (cosh_pos_all (a * u)).ne'
        have hid := Real.cosh_sq_sub_sinh_sq (a * u)
        field_simp; linarith
    have hdS : ∀ u, HasDerivAt S (-a * S u * T u) u := fun u =>
        (deriv_sech a u).congr_deriv (by unfold S T; ring)
    have hdT : ∀ u, HasDerivAt T (a * (1 - T u ^ 2)) u := fun u => by
        have hs : HasDerivAt (fun x => sinh (a * x)) (a * cosh (a * u)) u :=
            (((hasDerivAt_id u).const_mul a).sinh).congr_deriv (by simp only [id_eq]; ring)
        have hc : HasDerivAt (fun x => cosh (a * x)) (a * sinh (a * u)) u :=
            (((hasDerivAt_id u).const_mul a).cosh).congr_deriv (by simp only [id_eq]; ring)
        refine (hs.div hc (cosh_pos_all _).ne').congr_deriv ?_
        unfold T
        have hcp := (cosh_pos_all (a * u)).ne'
        field_simp
    have hdp0 : ∀ u, HasDerivAt p0 (p1 u) u := fun u =>
        ((hasDerivAt_id u).mul (exp_half_sq_deriv1 u)).congr_deriv (by unfold p1; simp only [id_eq]; ring)
    have hdp1 : ∀ u, HasDerivAt p1 (p2 u) u := fun u =>
        (((hasDerivAt_pow 2 u).const_sub 1).mul (exp_half_sq_deriv1 u)).congr_deriv
            (by unfold p2; norm_num; ring)
    have hdq0 : ∀ u, HasDerivAt q0 (q1 u) u := fun u =>
        ((hdS u).mul (hdT u)).congr_deriv (by unfold q1; ring)
    have hdq1 : ∀ u, HasDerivAt q1 (q2 u) u := fun u =>
        (((hdS u).const_mul a).mul ((((hdT u).pow 2).const_mul 2).const_sub 1)).congr_deriv
            (by unfold q2; norm_num; ring)
    refine ⟨fun u => p1 u * q0 u + p0 u * q1 u,
        fun u => p2 u * q0 u + 2 * p1 u * q1 u + p0 u * q2 u, ?_, ?_, ?_⟩
    · intro u
      have heq : (fun x => x * exp (-(x ^ 2 / 2)) * sinh (a * x) / cosh (a * x) ^ 2) =
              fun x => p0 x * q0 x := by
          funext x; unfold p0 q0 S T; ring
      rw [heq]; exact (hdp0 u).mul (hdq0 u)
    · intro u
      exact (((hdp1 u).mul (hdq0 u)).add ((hdp0 u).mul (hdq1 u))).congr_deriv (by ring)
    · intro u hu
      obtain ⟨_, bg1, bg2, bg3, _⟩ := gauss_deriv_bounds u hu
      have bp0 : |p0 u| ≤ 1 := by
          have : p0 u = -(-u * exp (-(u ^ 2 / 2))) := by unfold p0; ring
          rw [this, abs_neg]; exact bg1
      have bp1 : |p1 u| ≤ 1 := by
          have : p1 u = -((u ^ 2 - 1) * exp (-(u ^ 2 / 2))) := by unfold p1; ring
          rw [this, abs_neg]; exact bg2
      have bp2 : |p2 u| ≤ 2 := by
          have : p2 u = -((-u ^ 3 + 3 * u) * exp (-(u ^ 2 / 2))) := by unfold p2; ring
          rw [this, abs_neg]; exact bg3
      have hS0 : 0 < S u := inv_pos.mpr (cosh_pos_all _)
      have hS1 : S u ≤ 1 := by unfold S; rw [inv_le_one_iff₀]; exact Or.inr (one_le_cosh _)
      have hT2 : T u ^ 2 ≤ 1 := by nlinarith [hST u, sq_nonneg (S u)]
      have hST_half : |S u * T u| ≤ 1 / 2 := by
          rw [abs_le]; constructor
          · nlinarith [sq_nonneg (S u + T u), hST u]
          · nlinarith [sq_nonneg (S u - T u), hST u]
      have bq0 : |q0 u| ≤ 1 / 2 := hST_half
      have bq1 : |q1 u| ≤ a := by
          unfold q1; rw [abs_mul, abs_mul, abs_of_pos ha, abs_of_pos hS0, mul_assoc]
          have h2T : |1 - 2 * T u ^ 2| ≤ 1 := by rw [abs_le]; constructor <;> nlinarith [sq_nonneg (T u), hT2]
          have hprod : S u * |1 - 2 * T u ^ 2| ≤ 1 := by nlinarith [hS0, hS1, h2T, abs_nonneg (1 - 2 * T u ^ 2)]
          nlinarith [ha, hprod]
      have bq2 : |q2 u| ≤ 5 / 2 * a ^ 2 := by
          unfold q2; rw [show a ^ 2 * S u * T u * (6 * T u ^ 2 - 5) =
              a ^ 2 * (S u * T u) * (6 * T u ^ 2 - 5) by ring, abs_mul, abs_mul,
              abs_of_pos (sq_pos_of_pos ha), mul_assoc]
          have h56 : |6 * T u ^ 2 - 5| ≤ 5 := by rw [abs_le]; constructor <;> nlinarith [sq_nonneg (T u), hT2]
          have hprod : |S u * T u| * |6 * T u ^ 2 - 5| ≤ 5 / 2 := by
              nlinarith [hST_half, h56, abs_nonneg (S u * T u), abs_nonneg (6 * T u ^ 2 - 5)]
          nlinarith [sq_pos_of_pos ha, hprod]
      have t0 : |p2 u * q0 u| ≤ 1 := by
          rw [abs_mul]; have h := mul_le_mul bp2 bq0 (abs_nonneg _) (by norm_num); linarith only [h]
      have t1 : |2 * p1 u * q1 u| ≤ 2 * a := by
          rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
          have h := mul_le_mul bp1 bq1 (abs_nonneg _) (by norm_num); linarith only [h]
      have t2 : |p0 u * q2 u| ≤ 5 / 2 * a ^ 2 := by
          rw [abs_mul]; have h := mul_le_mul bp0 bq2 (abs_nonneg _) (by norm_num); linarith only [h]
      have hsum := (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans (add_le_add t0 t1)) t2)
      have ha2 : a ^ 2 ≤ 2.593 ^ 2 := pow_le_pow_left₀ ha.le ha_hi 2
      linarith only [hsum, ha_hi, ha2]

/-! #### Tail bounds past `U = 5` -/

private theorem integral_tail_u_exp :
        ∫ u in Ioi (5 : ℝ), u * exp (-(u ^ 2 / 2)) = exp (-(25 / 2)) := by
    have h := integral_Ioi_of_hasDerivAt_of_nonneg'
        (g := fun u => -exp (-(u ^ 2 / 2)))
        (g' := fun u => u * exp (-(u ^ 2 / 2)))
        (a := 5) (l := 0)
        (fun x _ => by simpa using (exp_half_sq_deriv1 x).neg)
        (fun x hx => mul_nonneg (by linarith [mem_Ioi.mp hx]) (exp_pos _).le)
        (by
            have q : Tendsto (fun x : ℝ => -(x ^ 2 / 2)) atTop atBot :=
                tendsto_neg_atTop_atBot.comp ((tendsto_pow_atTop two_ne_zero).atTop_div_const two_pos)
            simpa using (Real.tendsto_exp_atBot.comp q).neg)
    rw [h]; norm_num

private theorem integrable_abs_mul_exp : Integrable (fun u : ℝ => |u| * exp (-(u ^ 2 / 2))) := by
    have h1 : Integrable (fun u : ℝ => exp (-(u ^ 2 / 4))) := by
        have h := phi_integrable.comp_mul_left' (show (1 / Real.sqrt 2 : ℝ) ≠ 0 by positivity)
        refine (h.const_mul (phi 0)⁻¹).congr (Eventually.of_forall fun u => ?_)
        dsimp only
        rw [phi_exp (1 / Real.sqrt 2 * u), inv_mul_cancel_left₀ (phi_pos 0).ne']
        congr 1
        have hs : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
        field_simp; nlinarith [hs]
    refine (h1.const_mul 2).mono'
        (by fun_prop : Continuous fun u : ℝ => |u| * exp (-(u ^ 2 / 2))).aestronglyMeasurable ?_
    filter_upwards with u
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (abs_nonneg _) (exp_pos _).le)]
    have hpoly : |u| ≤ 2 * exp (u ^ 2 / 4) := by
        have := Real.add_one_le_exp (u ^ 2 / 4)
        nlinarith [sq_nonneg (|u| - 2), sq_abs u]
    have hexp : exp (-(u ^ 2 / 2)) = exp (-(u ^ 2 / 4)) * (exp (u ^ 2 / 4))⁻¹ := by
        rw [← exp_neg, ← exp_add]; congr 1; ring
    rw [hexp, ← mul_assoc]
    have hdiv : |u| * (exp (u ^ 2 / 4))⁻¹ ≤ 2 := by
        rw [← div_eq_mul_inv, div_le_iff₀ (exp_pos _)]; exact hpoly
    nlinarith [exp_pos (-(u ^ 2 / 4))]

private theorem integral_tail_exp_le :
        ∫ u in Ioi (5 : ℝ), exp (-(u ^ 2 / 2)) ≤ exp (-(25 / 2)) / 5 := by
    have hint1 : IntegrableOn (fun u => exp (-(u ^ 2 / 2))) (Ioi (5 : ℝ)) := by
        have h := (phi_integrable.const_mul (phi 0)⁻¹).integrableOn (s := Ioi (5 : ℝ))
        refine h.congr_fun (fun u _ => ?_) measurableSet_Ioi
        rw [phi_exp u, inv_mul_cancel_left₀ (phi_pos 0).ne']
    have hint2 : IntegrableOn (fun u => (u / 5) * exp (-(u ^ 2 / 2))) (Ioi (5 : ℝ)) := by
        have h2 := (integrable_abs_mul_exp.const_mul (1 / 5 : ℝ)).integrableOn (s := Ioi (5 : ℝ))
        refine h2.congr_fun (fun u hu => ?_) measurableSet_Ioi
        rw [abs_of_pos (by linarith [mem_Ioi.mp hu])]; ring
    have hle : ∫ u in Ioi (5 : ℝ), exp (-(u ^ 2 / 2)) ≤
            ∫ u in Ioi (5 : ℝ), (u / 5) * exp (-(u ^ 2 / 2)) := by
        refine setIntegral_mono_on hint1 hint2 measurableSet_Ioi fun u hu => ?_
        have h5 : (1 : ℝ) ≤ u / 5 := by linarith [mem_Ioi.mp hu]
        nlinarith [exp_pos (-(u ^ 2 / 2))]
    have hmul : ∫ u in Ioi (5 : ℝ), (u / 5) * exp (-(u ^ 2 / 2)) =
            (∫ u in Ioi (5 : ℝ), u * exp (-(u ^ 2 / 2))) / 5 := by
        rw [← integral_div]
        refine setIntegral_congr_fun measurableSet_Ioi fun u _ => by ring
    rw [hmul, integral_tail_u_exp] at hle
    exact hle

/-! #### Pure-`ℕ` Simpson and Trapezoid evaluators at `d₀ = 5436736 / 2^20` -/

private def d0Num : ℕ := 5436736

private def simpTermDn (j : ℕ) : ℕ :=
    let u2_up := cdiv (Nat.mul (Nat.mul j j) N1) (Nat.shiftLeft 1 17)
    let au_up := cdiv (Nat.mul (Nat.mul d0Num j) N1) (Nat.shiftLeft 1 29)
    ndivDn (nexpNegDn u2_up) (ncoshUp au_up)

private def simpTermUp (j : ℕ) : ℕ :=
    let u2_dn := Nat.div (Nat.mul (Nat.mul j j) N1) (Nat.shiftLeft 1 17)
    let au_dn := Nat.div (Nat.mul (Nat.mul d0Num j) N1) (Nat.shiftLeft 1 29)
    ndivUp (nexpNegUp u2_dn) (max 1 (ncoshDn au_dn))

private def simpStepDn (k : ℕ) : ℕ :=
    let j0 := Nat.mul 2 k
    let j1 := Nat.add j0 1
    let j2 := Nat.add j0 2
    Nat.add (simpTermDn j0) (Nat.add (Nat.mul 4 (simpTermDn j1)) (simpTermDn j2))

private def simpStepUp (k : ℕ) : ℕ :=
    let j0 := Nat.mul 2 k
    let j1 := Nat.add j0 1
    let j2 := Nat.add j0 2
    Nat.add (simpTermUp j0) (Nat.add (Nat.mul 4 (simpTermUp j1)) (simpTermUp j2))

private def simpSumAux (K accDn accUp : ℕ) : ℕ × ℕ :=
    sumPairAux simpStepDn simpStepUp K accDn accUp

private def trapTermDn (j : ℕ) : ℕ :=
    let u_fix := Nat.shiftLeft j 31
    let u2_up := cdiv (Nat.mul (Nat.mul j j) N1) (Nat.shiftLeft 1 19)
    let au_dn := Nat.div (Nat.mul (Nat.mul d0Num j) N1) (Nat.shiftLeft 1 30)
    let au_up := cdiv (Nat.mul (Nat.mul d0Num j) N1) (Nat.shiftLeft 1 30)
    let c_up := ncoshUp au_up
    let c2_up := nmulUp c_up c_up
    let num_dn := nmulDn (nmulDn u_fix (nexpNegDn u2_up)) (nsinhDn au_dn)
    ndivDn num_dn c2_up

private def trapTermUp (j : ℕ) : ℕ :=
    let u_fix := Nat.shiftLeft j 31
    let u2_dn := Nat.div (Nat.mul (Nat.mul j j) N1) (Nat.shiftLeft 1 19)
    let au_dn := Nat.div (Nat.mul (Nat.mul d0Num j) N1) (Nat.shiftLeft 1 30)
    let au_up := cdiv (Nat.mul (Nat.mul d0Num j) N1) (Nat.shiftLeft 1 30)
    let c_dn := max 1 (ncoshDn au_dn)
    let c2_dn := max 1 (nmulDn c_dn c_dn)
    let num_up := nmulUp (nmulUp u_fix (nexpNegUp u2_dn)) (nsinhUp au_up)
    ndivUp num_up c2_dn

private def trapStepDn (k : ℕ) : ℕ :=
    Nat.add (trapTermDn k) (trapTermDn (Nat.add k 1))

private def trapStepUp (k : ℕ) : ℕ :=
    Nat.add (trapTermUp k) (trapTermUp (Nat.add k 1))

private def trapSumAux (K accDn accUp : ℕ) : ℕ × ℕ :=
    sumPairAux trapStepDn trapStepUp K accDn accUp

private def longHiData : ℕ × ℕ × ℕ × ℕ × ℕ :=
    let (sDn, sUp) := simpSumAux 640 0 0
    let errI := cdiv (Nat.mul 3195 N1) (Nat.mul 2880 (Nat.shiftLeft 1 28))
    let tailI := cdiv (nexpNegUp (cdiv (Nat.mul 25 N1) 2)) 5
    let iDn := Nat.sub (Nat.div sDn 768) errI
    let iUp := Nat.add (Nat.add (cdiv sUp 768) errI) tailI
    let (tDn, tUp) := trapSumAux 2560 0 0
    let errJ := cdiv (Nat.mul 115 N1) (Nat.mul 12 (Nat.shiftLeft 1 18))
    let tailJ := nexpNegUp (cdiv (Nat.mul 25 N1) 2)
    let jDn := Nat.sub (Nat.div tDn 1024) errJ
    let jUp := Nat.add (Nat.add (cdiv tUp 1024) errJ) tailJ
    let d0sqDn := Nat.div (Nat.mul (Nat.mul d0Num d0Num) N1) (Nat.shiftLeft 1 40)
    let d0sqUp := cdiv (Nat.mul (Nat.mul d0Num d0Num) N1) (Nat.shiftLeft 1 40)
    let d0sq8Dn := Nat.div (Nat.mul (Nat.mul d0Num d0Num) N1) (Nat.shiftLeft 1 43)
    let d0sq8Up := cdiv (Nat.mul (Nat.mul d0Num d0Num) N1) (Nat.shiftLeft 1 43)
    let d0Fix := Nat.shiftLeft d0Num 20
    let c1Dn := nmulDn d0Fix (Nat.sub (Nat.div d0sqDn 4) (Nat.mul 2 N1))
    let c1Up := nmulUp d0Fix (Nat.sub (cdiv d0sqUp 4) (Nat.mul 2 N1))
    let c2Dn := Nat.div d0sqDn 2
    let c2Up := cdiv d0sqUp 2
    let pHalfDn := Nat.div (nmulDn (nmulDn PL0 (nexpNegDn d0sq8Up))
        (Nat.add (nmulDn c1Dn iDn) (nmulDn c2Dn jDn))) 2
    let pHalfUp := cdiv (nmulUp (nmulUp PU0 (nexpNegUp d0sq8Dn))
        (Nat.add (nmulUp c1Up iUp) (nmulUp c2Up jUp))) 2
    let d050Dn := Nat.div d0Fix 50
    let d050Up := cdiv d0Fix 50
    let errDeriv := max (Nat.sub pHalfUp d050Dn) (Nat.sub d050Up pHalfDn)
    let quadLossUp := Nat.mul 25 (nmulUp errDeriv errDeriv)
    let prefDn := nmulDn (nmulDn PL0 d0sqDn) (nexpNegDn d0sq8Up)
    let fDn := Nat.add (Nat.div (Nat.mul (Nat.mul d0Num d0Num) N1) (Nat.mul 100 (Nat.shiftLeft 1 40)))
        (Nat.div (nmulDn prefDn iDn) 2)
    (iDn, iUp, jDn, jUp, if Nat.blt (Nat.add (cdiv (36672788 * N1) 100000000) quadLossUp) fDn then 1 else 0)

private def checkLongHi : Bool :=
    let (_, _, _, _, ok) := longHiData
    Nat.beq ok 1

private theorem longHi_cert : checkLongHi = true := by decide +kernel

private theorem simpTerm_bounds (j : ℕ) :
        let d0 : ℝ := (d0Num : ℝ) / 2 ^ 20
        let u : ℝ := (j : ℝ) / 256
        val (simpTermDn j : ℤ) ≤ exp (-(u ^ 2 / 2)) / cosh (d0 * u / 2) ∧
        exp (-(u ^ 2 / 2)) / cosh (d0 * u / 2) ≤ val (simpTermUp j : ℤ) := by
    intro d0 u
    have hN : (N1 : ℝ) = 2 ^ 40 := by norm_num [N1]
    have h17 : ((Nat.shiftLeft 1 17 : ℕ) : ℝ) = 2 ^ 17 := by
        change ((1 <<< 17 : ℕ) : ℝ) = _; rw [Nat.shiftLeft_eq]; norm_num
    have h29 : ((Nat.shiftLeft 1 29 : ℕ) : ℝ) = 2 ^ 29 := by
        change ((1 <<< 29 : ℕ) : ℝ) = _; rw [Nat.shiftLeft_eq]; norm_num
    have hu2_up : u ^ 2 / 2 ≤ val (cdiv (j * j * N1) (Nat.shiftLeft 1 17) : ℤ) := by
        have h := val_cdiv_ge (j * j * N1) (d := Nat.shiftLeft 1 17) (by decide)
        unfold val; rw [le_div_iff₀ (by positivity)]
        have : u ^ 2 / 2 * 2 ^ 40 = ((j * j * N1 : ℕ) : ℝ) / ((Nat.shiftLeft 1 17 : ℕ) : ℝ) := by
            unfold u; push_cast; rw [hN, h17]; ring
        rw [this]; exact_mod_cast h
    have hu2_dn : val ((j * j * N1 / Nat.shiftLeft 1 17 : ℕ) : ℤ) ≤ u ^ 2 / 2 := by
        have h := val_ndiv_le (j * j * N1) (d := Nat.shiftLeft 1 17) (by decide)
        unfold val; rw [div_le_iff₀ (by positivity)]
        have : u ^ 2 / 2 * 2 ^ 40 = ((j * j * N1 : ℕ) : ℝ) / ((Nat.shiftLeft 1 17 : ℕ) : ℝ) := by
            unfold u; push_cast; rw [hN, h17]; ring
        rw [this, Int.cast_natCast]; exact h
    have hau_up : d0 * u / 2 ≤ val (cdiv (d0Num * j * N1) (Nat.shiftLeft 1 29) : ℤ) := by
        have h := val_cdiv_ge (d0Num * j * N1) (d := Nat.shiftLeft 1 29) (by decide)
        unfold val; rw [le_div_iff₀ (by positivity)]
        have : d0 * u / 2 * 2 ^ 40 = ((d0Num * j * N1 : ℕ) : ℝ) / ((Nat.shiftLeft 1 29 : ℕ) : ℝ) := by
            unfold d0 u; push_cast; rw [hN, h29]; ring
        rw [this, Int.cast_natCast]; exact h
    have hau_dn : val ((d0Num * j * N1 / Nat.shiftLeft 1 29 : ℕ) : ℤ) ≤ d0 * u / 2 := by
        have h := val_ndiv_le (d0Num * j * N1) (d := Nat.shiftLeft 1 29) (by decide)
        unfold val; rw [div_le_iff₀ (by positivity)]
        have : d0 * u / 2 * 2 ^ 40 = ((d0Num * j * N1 : ℕ) : ℝ) / ((Nat.shiftLeft 1 29 : ℕ) : ℝ) := by
            unfold d0 u; push_cast; rw [hN, h29]; ring
        rw [this, Int.cast_natCast]; exact h
    constructor
    · unfold simpTermDn
      refine (ndivDn_le _ (ncoshUp_pos _)).trans ?_
      have he : val (nexpNegDn (cdiv (j * j * N1) (Nat.shiftLeft 1 17)) : ℤ) ≤ exp (-(u ^ 2 / 2)) :=
          (nexpNegDn_le _).trans (exp_le_exp.mpr (by linarith))
      have hc : cosh (d0 * u / 2) ≤ val (ncoshUp (cdiv (d0Num * j * N1) (Nat.shiftLeft 1 29)) : ℤ) := by
          have h0 : 0 ≤ d0 * u / 2 := by unfold d0 u; positivity
          exact (Real.cosh_le_cosh.mpr (by
              rw [abs_of_nonneg h0, abs_of_nonneg (h0.trans hau_up)]; exact hau_up)).trans (le_ncoshUp _)
      exact div_le_div₀ (exp_pos _).le he (cosh_pos_all _) hc
    · unfold simpTermUp
      have hpos : 0 < max 1 (ncoshDn (d0Num * j * N1 / Nat.shiftLeft 1 29)) :=
          lt_max_of_lt_left Nat.one_pos
      refine le_trans ?_ (le_ndivUp _ hpos)
      have he : exp (-(u ^ 2 / 2)) ≤ val (nexpNegUp (j * j * N1 / Nat.shiftLeft 1 17) : ℤ) :=
          (exp_le_exp.mpr (by linarith)).trans (le_nexpNegUp _)
      have hc : val ((max 1 (ncoshDn (d0Num * j * N1 / Nat.shiftLeft 1 29)) : ℕ) : ℤ) ≤
              cosh (d0 * u / 2) := by
          rcases le_total 1 (ncoshDn (d0Num * j * N1 / Nat.shiftLeft 1 29)) with h | h
          · rw [max_eq_right h]
            exact (ncoshDn_le _).trans (Real.cosh_le_cosh.mpr (by
                rw [abs_of_nonneg (val_nat_nonneg _), abs_of_nonneg (by unfold d0 u; positivity)]
                exact hau_dn))
          · rw [max_eq_left h]
            exact (by unfold val; norm_num : val (1 : ℤ) ≤ 1).trans (one_le_cosh _)
      exact div_le_div₀ (val_nat_nonneg _) he (val_pos (by exact_mod_cast hpos)) hc

private theorem trapTerm_bounds (j : ℕ) :
        let d0 : ℝ := (d0Num : ℝ) / 2 ^ 20
        let u : ℝ := (j : ℝ) / 512
        val (trapTermDn j : ℤ) ≤ u * exp (-(u ^ 2 / 2)) * sinh (d0 * u / 2) / cosh (d0 * u / 2) ^ 2 ∧
        u * exp (-(u ^ 2 / 2)) * sinh (d0 * u / 2) / cosh (d0 * u / 2) ^ 2 ≤ val (trapTermUp j : ℤ) := by
    intro d0 u
    have hN : (N1 : ℝ) = 2 ^ 40 := by norm_num [N1]
    have h19 : ((Nat.shiftLeft 1 19 : ℕ) : ℝ) = 2 ^ 19 := by
        change ((1 <<< 19 : ℕ) : ℝ) = _; rw [Nat.shiftLeft_eq]; norm_num
    have h30 : ((Nat.shiftLeft 1 30 : ℕ) : ℝ) = 2 ^ 30 := by
        change ((1 <<< 30 : ℕ) : ℝ) = _; rw [Nat.shiftLeft_eq]; norm_num
    have hufix : val ((Nat.shiftLeft j 31 : ℕ) : ℤ) = u := by
        rw [val_shiftLeft]; unfold u; norm_num; ring
    have hu2_up : u ^ 2 / 2 ≤ val (cdiv (j * j * N1) (Nat.shiftLeft 1 19) : ℤ) := by
        have h := val_cdiv_ge (j * j * N1) (d := Nat.shiftLeft 1 19) (by decide)
        unfold val; rw [le_div_iff₀ (by positivity)]
        have : u ^ 2 / 2 * 2 ^ 40 = ((j * j * N1 : ℕ) : ℝ) / ((Nat.shiftLeft 1 19 : ℕ) : ℝ) := by
            unfold u; push_cast; rw [hN, h19]; ring
        rw [this, Int.cast_natCast]; exact h
    have hu2_dn : val ((j * j * N1 / Nat.shiftLeft 1 19 : ℕ) : ℤ) ≤ u ^ 2 / 2 := by
        have h := val_ndiv_le (j * j * N1) (d := Nat.shiftLeft 1 19) (by decide)
        unfold val; rw [div_le_iff₀ (by positivity)]
        have : u ^ 2 / 2 * 2 ^ 40 = ((j * j * N1 : ℕ) : ℝ) / ((Nat.shiftLeft 1 19 : ℕ) : ℝ) := by
            unfold u; push_cast; rw [hN, h19]; ring
        rw [this, Int.cast_natCast]; exact h
    have hau_up : d0 * u / 2 ≤ val (cdiv (d0Num * j * N1) (Nat.shiftLeft 1 30) : ℤ) := by
        have h := val_cdiv_ge (d0Num * j * N1) (d := Nat.shiftLeft 1 30) (by decide)
        unfold val; rw [le_div_iff₀ (by positivity)]
        have : d0 * u / 2 * 2 ^ 40 = ((d0Num * j * N1 : ℕ) : ℝ) / ((Nat.shiftLeft 1 30 : ℕ) : ℝ) := by
            unfold d0 u; push_cast; rw [hN, h30]; ring
        rw [this, Int.cast_natCast]; exact h
    have hau_dn : val ((d0Num * j * N1 / Nat.shiftLeft 1 30 : ℕ) : ℤ) ≤ d0 * u / 2 := by
        have h := val_ndiv_le (d0Num * j * N1) (d := Nat.shiftLeft 1 30) (by decide)
        unfold val; rw [div_le_iff₀ (by positivity)]
        have : d0 * u / 2 * 2 ^ 40 = ((d0Num * j * N1 : ℕ) : ℝ) / ((Nat.shiftLeft 1 30 : ℕ) : ℝ) := by
            unfold d0 u; push_cast; rw [hN, h30]; ring
        rw [this, Int.cast_natCast]; exact h
    have hu0 : 0 ≤ u := by unfold u; positivity
    have hdu0 : 0 ≤ d0 * u / 2 := by
        have hd0_nn : 0 ≤ d0 := by unfold d0 d0Num; positivity
        exact div_nonneg (mul_nonneg hd0_nn hu0) (by norm_num)
    constructor
    · unfold trapTermDn
      set c_up := ncoshUp (cdiv (d0Num * j * N1) (Nat.shiftLeft 1 30))
      have hc_le : cosh (d0 * u / 2) ≤ val (c_up : ℤ) :=
          (Real.cosh_le_cosh.mpr (by rw [abs_of_nonneg hdu0, abs_of_nonneg (hdu0.trans hau_up)]; exact hau_up)).trans
              (le_ncoshUp _)
      have hc2_le : cosh (d0 * u / 2) ^ 2 ≤ val (nmulUp c_up c_up : ℤ) := by
          have hsq : cosh (d0 * u / 2) ^ 2 ≤ val (c_up : ℤ) * val (c_up : ℤ) := by
              rw [sq]; exact mul_le_mul hc_le hc_le (cosh_pos_all _).le (val_nat_nonneg _)
          exact hsq.trans (le_nmulUp c_up c_up)
      have hc2_pos : 0 < nmulUp c_up c_up := by
          exact_mod_cast pos_of_val ((sq_pos_of_pos (cosh_pos_all _)).trans_le hc2_le)
      refine (ndivDn_le _ hc2_pos).trans ?_
      have he : val (nexpNegDn (cdiv (j * j * N1) (Nat.shiftLeft 1 19)) : ℤ) ≤ exp (-(u ^ 2 / 2)) :=
          (nexpNegDn_le _).trans (exp_le_exp.mpr (by linarith))
      have hsh : val (nsinhDn (d0Num * j * N1 / Nat.shiftLeft 1 30) : ℤ) ≤ sinh (d0 * u / 2) :=
          (nsinhDn_le _).trans (Real.sinh_le_sinh.mpr hau_dn)
      have hnum : val (nmulDn (nmulDn (Nat.shiftLeft j 31)
              (nexpNegDn (cdiv (j * j * N1) (Nat.shiftLeft 1 19))))
              (nsinhDn (d0Num * j * N1 / Nat.shiftLeft 1 30)) : ℤ) ≤
              u * exp (-(u ^ 2 / 2)) * sinh (d0 * u / 2) := by
          have h1 : val (nmulDn (Nat.shiftLeft j 31)
                  (nexpNegDn (cdiv (j * j * N1) (Nat.shiftLeft 1 19))) : ℤ) ≤ u * exp (-(u ^ 2 / 2)) := by
              refine (nmulDn_le _ _).trans ?_; rw [hufix]
              exact mul_le_mul_of_nonneg_left he hu0
          exact (nmulDn_le _ _).trans (mul_le_mul h1 hsh (val_nat_nonneg _) (mul_nonneg hu0 (exp_pos _).le))
      exact div_le_div₀ (mul_nonneg (mul_nonneg hu0 (exp_pos _).le) (Real.sinh_nonneg_iff.mpr hdu0))
          hnum (sq_pos_of_pos (cosh_pos_all _)) hc2_le
    · unfold trapTermUp
      set c_dn := max 1 (ncoshDn (d0Num * j * N1 / Nat.shiftLeft 1 30))
      have hc_le : val (c_dn : ℤ) ≤ cosh (d0 * u / 2) := by
          unfold c_dn
          rcases le_total 1 (ncoshDn (d0Num * j * N1 / Nat.shiftLeft 1 30)) with h | h
          · rw [max_eq_right h]
            exact (ncoshDn_le _).trans (Real.cosh_le_cosh.mpr (by
                rw [abs_of_nonneg (val_nat_nonneg _), abs_of_nonneg hdu0]; exact hau_dn))
          · rw [max_eq_left h]
            exact (by unfold val; norm_num : val (1 : ℤ) ≤ 1).trans (one_le_cosh _)
      have hc2_pos : 0 < max 1 (nmulDn c_dn c_dn) := lt_max_of_lt_left Nat.one_pos
      have hc2_le : val ((max 1 (nmulDn c_dn c_dn) : ℕ) : ℤ) ≤ cosh (d0 * u / 2) ^ 2 := by
          rcases le_total 1 (nmulDn c_dn c_dn) with h | h
          · rw [max_eq_right h]
            exact (nmulDn_le _ _).trans (by rw [sq]; exact mul_le_mul hc_le hc_le (val_nat_nonneg _) (cosh_pos_all _).le)
          · rw [max_eq_left h]
            have h1 : 1 ≤ cosh (d0 * u / 2) := one_le_cosh _
            have h2 : val (1 : ℤ) ≤ 1 := by unfold val; norm_num
            nlinarith
      refine le_trans ?_ (le_ndivUp _ hc2_pos)
      have he : exp (-(u ^ 2 / 2)) ≤ val (nexpNegUp (j * j * N1 / Nat.shiftLeft 1 19) : ℤ) :=
          (exp_le_exp.mpr (by linarith)).trans (le_nexpNegUp _)
      have hsh : sinh (d0 * u / 2) ≤ val (nsinhUp (cdiv (d0Num * j * N1) (Nat.shiftLeft 1 30)) : ℤ) :=
          (Real.sinh_le_sinh.mpr hau_up).trans (le_nsinhUp _)
      have hnum : u * exp (-(u ^ 2 / 2)) * sinh (d0 * u / 2) ≤
              val (nmulUp (nmulUp (Nat.shiftLeft j 31)
                  (nexpNegUp (j * j * N1 / Nat.shiftLeft 1 19)))
                  (nsinhUp (cdiv (d0Num * j * N1) (Nat.shiftLeft 1 30))) : ℤ) := by
          have h1 : u * exp (-(u ^ 2 / 2)) ≤ val (nmulUp (Nat.shiftLeft j 31)
                  (nexpNegUp (j * j * N1 / Nat.shiftLeft 1 19)) : ℤ) := by
              refine le_trans ?_ (le_nmulUp _ _); rw [hufix]
              exact mul_le_mul_of_nonneg_left he hu0
          exact (mul_le_mul h1 hsh (Real.sinh_nonneg_iff.mpr hdu0) (val_nat_nonneg _)).trans (le_nmulUp _ _)
      exact div_le_div₀ (val_nat_nonneg _) hnum (val_pos (by exact_mod_cast hc2_pos)) hc2_le

private theorem simpSum_bounds (K accDn accUp : ℕ) :
        let d0 : ℝ := (d0Num : ℝ) / 2 ^ 20
        let F := fun u : ℝ => exp (-(u ^ 2 / 2)) / cosh (d0 * u / 2)
        let res := simpSumAux K accDn accUp
        (val (res.1 : ℤ) - val (accDn : ℤ)) / 768 - (K : ℝ) * 639 / (2880 * 128 ^ 5) ≤
            ∫ u in (0 : ℝ)..((K : ℝ) / 128), F u ∧
        ∫ u in (0 : ℝ)..((K : ℝ) / 128), F u ≤
            (val (res.2 : ℤ) - val (accUp : ℤ)) / 768 + (K : ℝ) * 639 / (2880 * 128 ^ 5) := by
    intro d0 F
    have hd0 : 0 < d0 / 2 := by unfold d0 d0Num; positivity
    have hd0_hi : d0 / 2 ≤ 2.593 := by unfold d0 d0Num; norm_num
    obtain ⟨f1, f2, f3, f4, hf1, hf2, hf3, hf4, hbf4⟩ := F_deriv4_bound hd0 hd0_hi
    have hFeq : ∀ x : ℝ, exp (-(x ^ 2 / 2)) / cosh (d0 / 2 * x) = F x := fun x => by
        unfold F; congr 2; ring
    have hFfun : F = fun x => exp (-(x ^ 2 / 2)) / cosh (d0 / 2 * x) := funext fun x => (hFeq x).symm
    have hcont : Continuous F := by
        rw [hFfun]; exact continuous_iff_continuousAt.mpr fun x => (hf1 x).continuousAt
    have hstep : ∀ k : ℕ,
            val (simpStepDn k : ℤ) ≤ 768 * ((∫ x in ((k : ℝ) * (1 / 128))..(((k + 1 : ℕ) : ℝ) * (1 / 128)), F x) + 639 / (2880 * 128 ^ 5)) ∧
            768 * ((∫ x in ((k : ℝ) * (1 / 128))..(((k + 1 : ℕ) : ℝ) * (1 / 128)), F x) - 639 / (2880 * 128 ^ 5)) ≤ val (simpStepUp k : ℤ) := by
        intro k
        set a : ℝ := (k : ℝ) * (1 / 128)
        set b : ℝ := ((k + 1 : ℕ) : ℝ) * (1 / 128)
        have hab : a ≤ b := by unfold a b; push_cast; linarith
        have ha0 : 0 ≤ a := by unfold a; positivity
        have hsimp := simpson_error (M := 639) hab (by norm_num) hf1 hf2 hf3 hf4
            fun x hx => hbf4 x (ha0.trans hx.1)
        simp only [hFeq] at hsimp
        have hba : b - a = 1 / 128 := by unfold a b; push_cast; ring
        have ha_eq : a = ((2 * k : ℕ) : ℝ) / 256 := by unfold a; push_cast; ring
        have hmid : (a + b) / 2 = ((2 * k + 1 : ℕ) : ℝ) / 256 := by unfold a b; push_cast; ring
        have hb_eq : b = ((2 * k + 2 : ℕ) : ℝ) / 256 := by unfold b; push_cast; ring
        have h0 := simpTerm_bounds (2 * k); dsimp only at h0
        have h1 := simpTerm_bounds (2 * k + 1); dsimp only at h1
        have h2 := simpTerm_bounds (2 * k + 2); dsimp only at h2
        have hF0 : F a = exp (-((((2 * k : ℕ) : ℝ) / 256) ^ 2 / 2)) / cosh ((d0Num : ℝ) / 2 ^ 20 * (((2 * k : ℕ) : ℝ) / 256) / 2) := by
            unfold F d0; rw [ha_eq]
        have hF1 : F ((a + b) / 2) = exp (-((((2 * k + 1 : ℕ) : ℝ) / 256) ^ 2 / 2)) / cosh ((d0Num : ℝ) / 2 ^ 20 * (((2 * k + 1 : ℕ) : ℝ) / 256) / 2) := by
            unfold F d0; rw [hmid]
        have hF2 : F b = exp (-((((2 * k + 2 : ℕ) : ℝ) / 256) ^ 2 / 2)) / cosh ((d0Num : ℝ) / 2 ^ 20 * (((2 * k + 2 : ℕ) : ℝ) / 256) / 2) := by
            unfold F d0; rw [hb_eq]
        have hd_val : val (simpStepDn k : ℤ) ≤ F a + 4 * F ((a + b) / 2) + F b := by
            unfold simpStepDn
            rw [show ((Nat.add (simpTermDn (Nat.mul 2 k)) (Nat.add (Nat.mul 4 (simpTermDn (Nat.add (Nat.mul 2 k) 1)))
                (simpTermDn (Nat.add (Nat.mul 2 k) 2))) : ℕ) : ℤ) =
                (simpTermDn (2 * k) : ℤ) + (4 * (simpTermDn (2 * k + 1) : ℤ) + (simpTermDn (2 * k + 2) : ℤ)) from by
                change ((simpTermDn (2 * k) + (4 * simpTermDn (2 * k + 1) + simpTermDn (2 * k + 2)) : ℕ) : ℤ) = _
                push_cast; rfl]
            rw [val_add, val_add, show val (4 * (simpTermDn (2 * k + 1) : ℤ)) = 4 * val (simpTermDn (2 * k + 1) : ℤ) by
                unfold val; push_cast; ring, hF0, hF1, hF2]
            linarith only [h0.1, h1.1, h2.1]
        have hu_val : F a + 4 * F ((a + b) / 2) + F b ≤ val (simpStepUp k : ℤ) := by
            unfold simpStepUp
            rw [show ((Nat.add (simpTermUp (Nat.mul 2 k)) (Nat.add (Nat.mul 4 (simpTermUp (Nat.add (Nat.mul 2 k) 1)))
                (simpTermUp (Nat.add (Nat.mul 2 k) 2))) : ℕ) : ℤ) =
                (simpTermUp (2 * k) : ℤ) + (4 * (simpTermUp (2 * k + 1) : ℤ) + (simpTermUp (2 * k + 2) : ℤ)) from by
                change ((simpTermUp (2 * k) + (4 * simpTermUp (2 * k + 1) + simpTermUp (2 * k + 2)) : ℕ) : ℤ) = _
                push_cast; rfl]
            rw [val_add, val_add, show val (4 * (simpTermUp (2 * k + 1) : ℤ)) = 4 * val (simpTermUp (2 * k + 1) : ℤ) by
                unfold val; push_cast; ring, hF0, hF1, hF2]
            linarith only [h0.2, h1.2, h2.2]
        rw [hba] at hsimp
        have ⟨hs1, hs2⟩ := abs_le.mp hsimp
        have h768 : (1 / 128 : ℝ) / 6 = 1 / 768 := by norm_num
        have h128 : (1 / 128 : ℝ) ^ 5 = 1 / 128 ^ 5 := by norm_num
        rw [h768, h128] at hs1 hs2
        exact ⟨by linarith only [hd_val, hs1], by linarith only [hu_val, hs2]⟩
    have hsum := val_sumPairAux_bounds K accDn accUp (fun k => (hstep k).1) (fun k => (hstep k).2)
    have hsi := sum_integral_step hcont (1 / 128) K
    have hsum1 : val ((simpSumAux K accDn accUp).1 : ℤ) ≤
            val (accDn : ℤ) + (768 * (∫ u in (0 : ℝ)..((K : ℝ) * (1 / 128)), F u) + 768 * ((K : ℝ) * (639 / (2880 * 128 ^ 5)))) := by
        have h1 := hsum.1
        rw [← Finset.mul_sum, Finset.sum_add_distrib, hsi, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_add] at h1
        simpa [simpSumAux] using h1
    have hsum2 : val (accUp : ℤ) +
            (768 * (∫ u in (0 : ℝ)..((K : ℝ) * (1 / 128)), F u) - 768 * ((K : ℝ) * (639 / (2880 * 128 ^ 5)))) ≤
            val ((simpSumAux K accDn accUp).2 : ℤ) := by
        have h2 := hsum.2
        rw [← Finset.mul_sum, Finset.sum_sub_distrib, hsi, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_sub] at h2
        simpa [simpSumAux] using h2
    rw [mul_one_div] at hsum1 hsum2
    exact ⟨by linarith only [hsum1], by linarith only [hsum2]⟩

private theorem trapSum_bounds (K accDn accUp : ℕ) :
        let d0 : ℝ := (d0Num : ℝ) / 2 ^ 20
        let G := fun u : ℝ => u * exp (-(u ^ 2 / 2)) * sinh (d0 * u / 2) / cosh (d0 * u / 2) ^ 2
        let res := trapSumAux K accDn accUp
        (val (res.1 : ℤ) - val (accDn : ℤ)) / 1024 - (K : ℝ) * 23 / (12 * 512 ^ 3) ≤
            ∫ u in (0 : ℝ)..((K : ℝ) / 512), G u ∧
        ∫ u in (0 : ℝ)..((K : ℝ) / 512), G u ≤
            (val (res.2 : ℤ) - val (accUp : ℤ)) / 1024 + (K : ℝ) * 23 / (12 * 512 ^ 3) := by
    intro d0 G
    have hd0 : 0 < d0 / 2 := by unfold d0 d0Num; positivity
    have hd0_hi : d0 / 2 ≤ 2.593 := by unfold d0 d0Num; norm_num
    obtain ⟨g1', g2', hg1, hg2, hbg2⟩ := G_deriv2_bound hd0 hd0_hi
    have hGeq : ∀ x : ℝ, x * exp (-(x ^ 2 / 2)) * sinh (d0 / 2 * x) / cosh (d0 / 2 * x) ^ 2 = G x := fun x => by
        unfold G; rw [show d0 / 2 * x = d0 * x / 2 by ring]
    have hGfun : G = fun x => x * exp (-(x ^ 2 / 2)) * sinh (d0 / 2 * x) / cosh (d0 / 2 * x) ^ 2 :=
        funext fun x => (hGeq x).symm
    have hcont : Continuous G := by
        rw [hGfun]; exact continuous_iff_continuousAt.mpr fun x => (hg1 x).continuousAt
    have hstep : ∀ k : ℕ,
            val (trapStepDn k : ℤ) ≤ 1024 * ((∫ x in ((k : ℝ) * (1 / 512))..(((k + 1 : ℕ) : ℝ) * (1 / 512)), G x) + 23 / (12 * 512 ^ 3)) ∧
            1024 * ((∫ x in ((k : ℝ) * (1 / 512))..(((k + 1 : ℕ) : ℝ) * (1 / 512)), G x) - 23 / (12 * 512 ^ 3)) ≤ val (trapStepUp k : ℤ) := by
        intro k
        set a : ℝ := (k : ℝ) * (1 / 512)
        set b : ℝ := ((k + 1 : ℕ) : ℝ) * (1 / 512)
        have hab : a ≤ b := by unfold a b; push_cast; linarith
        have ha0 : 0 ≤ a := by unfold a; positivity
        have htrap := trapezoid_error (M := 23) hab (by norm_num) hg1 hg2
            fun x hx => hbg2 x (ha0.trans hx.1)
        simp only [hGeq] at htrap
        have hba : b - a = 1 / 512 := by unfold a b; push_cast; ring
        have ha_eq : a = (k : ℝ) / 512 := by unfold a; ring
        have hb_eq : b = ((k + 1 : ℕ) : ℝ) / 512 := by unfold b; ring
        have h0 := trapTerm_bounds k; dsimp only at h0
        have h1 := trapTerm_bounds (k + 1); dsimp only at h1
        have hG0 : G a = ((k : ℝ) / 512) * exp (-(((k : ℝ) / 512) ^ 2 / 2)) *
                sinh ((d0Num : ℝ) / 2 ^ 20 * ((k : ℝ) / 512) / 2) / cosh ((d0Num : ℝ) / 2 ^ 20 * ((k : ℝ) / 512) / 2) ^ 2 := by
            unfold G d0; rw [ha_eq]
        have hG1 : G b = (((k + 1 : ℕ) : ℝ) / 512) * exp (-((((k + 1 : ℕ) : ℝ) / 512) ^ 2 / 2)) *
                sinh ((d0Num : ℝ) / 2 ^ 20 * (((k + 1 : ℕ) : ℝ) / 512) / 2) / cosh ((d0Num : ℝ) / 2 ^ 20 * (((k + 1 : ℕ) : ℝ) / 512) / 2) ^ 2 := by
            unfold G d0; rw [hb_eq]
        have hd_val : val (trapStepDn k : ℤ) ≤ G a + G b := by
            unfold trapStepDn
            rw [show ((Nat.add (trapTermDn k) (trapTermDn (Nat.add k 1)) : ℕ) : ℤ) =
                (trapTermDn k : ℤ) + (trapTermDn (k + 1) : ℤ) from Nat.cast_add _ _, val_add, hG0, hG1]
            linarith only [h0.1, h1.1]
        have hu_val : G a + G b ≤ val (trapStepUp k : ℤ) := by
            unfold trapStepUp
            rw [show ((Nat.add (trapTermUp k) (trapTermUp (Nat.add k 1)) : ℕ) : ℤ) =
                (trapTermUp k : ℤ) + (trapTermUp (k + 1) : ℤ) from Nat.cast_add _ _, val_add, hG0, hG1]
            linarith only [h0.2, h1.2]
        rw [hba] at htrap
        have ⟨ht1, ht2⟩ := abs_le.mp htrap
        have h1024 : (1 / 512 : ℝ) / 2 = 1 / 1024 := by norm_num
        have h512 : (1 / 512 : ℝ) ^ 3 = 1 / 512 ^ 3 := by norm_num
        rw [h1024, h512] at ht1 ht2
        exact ⟨by linarith only [hd_val, ht1], by linarith only [hu_val, ht2]⟩
    have hsum := val_sumPairAux_bounds K accDn accUp (fun k => (hstep k).1) (fun k => (hstep k).2)
    have hsi := sum_integral_step hcont (1 / 512) K
    have hsum1 : val ((trapSumAux K accDn accUp).1 : ℤ) ≤
            val (accDn : ℤ) + (1024 * (∫ u in (0 : ℝ)..((K : ℝ) * (1 / 512)), G u) + 1024 * ((K : ℝ) * (23 / (12 * 512 ^ 3)))) := by
        have h1 := hsum.1
        rw [← Finset.mul_sum, Finset.sum_add_distrib, hsi, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_add] at h1
        simpa [trapSumAux] using h1
    have hsum2 : val (accUp : ℤ) +
            (1024 * (∫ u in (0 : ℝ)..((K : ℝ) * (1 / 512)), G u) - 1024 * ((K : ℝ) * (23 / (12 * 512 ^ 3)))) ≤
            val ((trapSumAux K accDn accUp).2 : ℤ) := by
        have h2 := hsum.2
        rw [← Finset.mul_sum, Finset.sum_sub_distrib, hsi, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_sub] at h2
        simpa [trapSumAux] using h2
    rw [mul_one_div] at hsum1 hsum2
    exact ⟨by linarith only [hsum1], by linarith only [hsum2]⟩

private theorem val_natDiv_le (a d : ℕ) (hd : 0 < d) :
        val ((a / d : ℕ) : ℤ) ≤ val (a : ℤ) / (d : ℝ) := by
    rw [Int.natCast_div]
    exact val_ediv_le (a : ℤ) (by exact_mod_cast hd)

private theorem le_val_cdiv (a d : ℕ) (hd : 0 < d) :
        val (a : ℤ) / (d : ℝ) ≤ val (cdiv a d : ℤ) := by
    rw [← cdiv_cast a hd]
    exact le_val_ediv_up (a : ℤ) (by exact_mod_cast hd)

set_option maxHeartbeats 800000 in
private theorem floor_long_hi {d : ℝ} (hd : 4.5 ≤ d) :
        0.36672788 < d ^ 2 / 100 + cross d 1 1 / 2 := by
    set d0 : ℝ := (d0Num : ℝ) / 2 ^ 20
    have hd0_45 : 4.5 ≤ d0 := by unfold d0 d0Num; norm_num
    let F := fun u : ℝ => exp (-(u ^ 2 / 2)) / cosh (d0 * u / 2)
    let G := fun u : ℝ => u * exp (-(u ^ 2 / 2)) * sinh (d0 * u / 2) / cosh (d0 * u / 2) ^ 2
    have hF_int : IntegrableOn F (Ioi (0 : ℝ)) := by
        have h := folded_integrable_Ioi d0 1 1 one_pos one_pos
        refine h.congr_fun (fun u _ => ?_) measurableSet_Ioi
        unfold F; have hc := (cosh_pos_all (d0 * u / 2)).ne'; field_simp; ring
    have hG_int : IntegrableOn G (Ioi (0 : ℝ)) := by
        have h2 := integrable_abs_mul_exp.integrableOn (s := Ioi (0 : ℝ))
        have hcont : Continuous G := by
            unfold G
            exact Continuous.div (by fun_prop) (by fun_prop) fun x => (sq_pos_of_pos (cosh_pos_all _)).ne'
        refine h2.mono' hcont.aestronglyMeasurable ?_
        filter_upwards [ae_restrict_mem measurableSet_Ioi] with u hu
        have hu0 : 0 < u := mem_Ioi.mp hu
        have hdu0 : 0 ≤ d0 * u / 2 := by positivity
        have hsh0 : 0 ≤ sinh (d0 * u / 2) := Real.sinh_nonneg_iff.mpr hdu0
        have hG0 : 0 ≤ G u := div_nonneg (mul_nonneg (mul_nonneg hu0.le (exp_pos _).le) hsh0)
            (sq_nonneg _)
        rw [Real.norm_eq_abs, abs_of_nonneg hG0, abs_of_pos hu0]
        have hsh_le : sinh (d0 * u / 2) ≤ cosh (d0 * u / 2) ^ 2 := by
            have h1' : sinh (d0 * u / 2) ≤ cosh (d0 * u / 2) := by
                rw [Real.sinh_eq, Real.cosh_eq]; linarith [exp_pos (-(d0 * u / 2))]
            have h2' : 1 ≤ cosh (d0 * u / 2) := one_le_cosh _
            nlinarith
        have hq : sinh (d0 * u / 2) / cosh (d0 * u / 2) ^ 2 ≤ 1 :=
            (div_le_one (sq_pos_of_pos (cosh_pos_all _))).mpr hsh_le
        unfold G; rw [mul_div_assoc]
        exact mul_le_of_le_one_right (mul_nonneg hu0.le (exp_pos _).le) hq
    -- Apply pointwise convexity H_tangent and integrate over u ∈ (0, ∞)
    set I := ∫ u in Ioi (0 : ℝ), F u
    set J := ∫ u in Ioi (0 : ℝ), G u
    set P := phi 0 * exp (-(d0 ^ 2 / 8)) * (d0 * (d0 ^ 2 / 4 - 2) * I + d0 ^ 2 / 2 * J)
    have htan : cross d0 1 1 - P * (d - d0) ≤ cross d 1 1 := by
        rw [cross_one_one d, cross_one_one d0]
        have hd_int : IntegrableOn (fun u => exp (-(u ^ 2 / 2)) / cosh (d * u / 2)) (Ioi (0 : ℝ)) := by
            have h := folded_integrable_Ioi d 1 1 one_pos one_pos
            refine h.congr_fun (fun u _ => ?_) measurableSet_Ioi
            have hc := (cosh_pos_all (d * u / 2)).ne'; field_simp; ring
        have hL_eq : phi 0 * (d0 ^ 2 * exp (-(d0 ^ 2 / 8))) * I - P * (d - d0) =
                phi 0 * ∫ u in Ioi (0 : ℝ),
                    exp (-(u ^ 2 / 2)) * (d0 ^ 2 * exp (-(d0 ^ 2 / 8)) / cosh (d0 * u / 2) +
                        exp (-(d0 ^ 2 / 8)) / cosh (d0 * u / 2) *
                            (d0 * (2 - d0 ^ 2 / 4) - (d0 ^ 2 / 2) * u *
                                (sinh (d0 * u / 2) / cosh (d0 * u / 2))) * (d - d0)) := by
            have hcomb : IntegrableOn (fun u =>
                    (d0 ^ 2 * exp (-(d0 ^ 2 / 8)) + exp (-(d0 ^ 2 / 8)) * d0 * (2 - d0 ^ 2 / 4) * (d - d0)) * F u +
                    (-(exp (-(d0 ^ 2 / 8)) * (d0 ^ 2 / 2) * (d - d0))) * G u) (Ioi (0 : ℝ)) :=
                (hF_int.const_mul _).add (hG_int.const_mul _)
            have heq_fn : ∀ u ∈ Ioi (0 : ℝ),
                    exp (-(u ^ 2 / 2)) * (d0 ^ 2 * exp (-(d0 ^ 2 / 8)) / cosh (d0 * u / 2) +
                        exp (-(d0 ^ 2 / 8)) / cosh (d0 * u / 2) *
                            (d0 * (2 - d0 ^ 2 / 4) - (d0 ^ 2 / 2) * u *
                                (sinh (d0 * u / 2) / cosh (d0 * u / 2))) * (d - d0)) =
                    (d0 ^ 2 * exp (-(d0 ^ 2 / 8)) + exp (-(d0 ^ 2 / 8)) * d0 * (2 - d0 ^ 2 / 4) * (d - d0)) * F u +
                    (-(exp (-(d0 ^ 2 / 8)) * (d0 ^ 2 / 2) * (d - d0))) * G u := fun u _ => by
                unfold F G; ring
            rw [setIntegral_congr_fun measurableSet_Ioi heq_fn,
                integral_add (hF_int.const_mul _) (hG_int.const_mul _),
                integral_const_mul, integral_const_mul]
            unfold P; ring
        have hR_eq : phi 0 * (d ^ 2 * exp (-(d ^ 2 / 8))) *
                ∫ u in Ioi (0 : ℝ), exp (-(u ^ 2 / 2)) / cosh (d * u / 2) =
                phi 0 * ∫ u in Ioi (0 : ℝ), exp (-(u ^ 2 / 2)) *
                    (d ^ 2 * exp (-(d ^ 2 / 8)) / cosh (d * u / 2)) := by
            rw [mul_assoc, ← integral_const_mul]
            congr 1; refine setIntegral_congr_fun measurableSet_Ioi fun u _ => by ring
        rw [hL_eq, hR_eq]
        apply mul_le_mul_of_nonneg_left _ (phi_pos 0).le
        have hL_int : IntegrableOn (fun u =>
                exp (-(u ^ 2 / 2)) * (d0 ^ 2 * exp (-(d0 ^ 2 / 8)) / cosh (d0 * u / 2) +
                    exp (-(d0 ^ 2 / 8)) / cosh (d0 * u / 2) *
                        (d0 * (2 - d0 ^ 2 / 4) - (d0 ^ 2 / 2) * u *
                            (sinh (d0 * u / 2) / cosh (d0 * u / 2))) * (d - d0))) (Ioi (0 : ℝ)) := by
            have hbase : IntegrableOn (fun u =>
                    (d0 ^ 2 * exp (-(d0 ^ 2 / 8)) + exp (-(d0 ^ 2 / 8)) * d0 * (2 - d0 ^ 2 / 4) * (d - d0)) * F u +
                    (-(exp (-(d0 ^ 2 / 8)) * (d0 ^ 2 / 2) * (d - d0))) * G u) (Ioi (0 : ℝ)) :=
                (hF_int.const_mul _).add (hG_int.const_mul _)
            exact hbase.congr_fun (fun u _ => by unfold F G; ring) measurableSet_Ioi
        have hR_int : IntegrableOn (fun u => exp (-(u ^ 2 / 2)) *
                (d ^ 2 * exp (-(d ^ 2 / 8)) / cosh (d * u / 2))) (Ioi (0 : ℝ)) := by
            have hbase : IntegrableOn (fun u => (d ^ 2 * exp (-(d ^ 2 / 8))) *
                    (exp (-(u ^ 2 / 2)) / cosh (d * u / 2))) (Ioi (0 : ℝ)) :=
                hd_int.const_mul (d ^ 2 * exp (-(d ^ 2 / 8)))
            exact hbase.congr_fun (fun u _ => by ring) measurableSet_Ioi
        refine setIntegral_mono_on hL_int hR_int measurableSet_Ioi fun u hu => ?_
        exact mul_le_mul_of_nonneg_left (H_tangent (mem_Ioi.mp hu).le hd0_45 hd) (exp_pos _).le
    -- Complete the square: d^2/100 + cross d 1 1 / 2 ≥ d0^2/100 + cross d0 1 1 / 2 - 25*(d0/50 - P/2)^2
    have hquad : d0 ^ 2 / 100 + cross d0 1 1 / 2 - 25 * (d0 / 50 - P / 2) ^ 2 ≤
            d ^ 2 / 100 + cross d 1 1 / 2 := by
        have hsq : 0 ≤ ((d - d0) / 10 + 5 * (d0 / 50 - P / 2)) ^ 2 := sq_nonneg _
        linarith
    -- Unpack integer bounds from longHiData
    set s := simpSumAux 640 0 0
    set errI := cdiv (3195 * N1) (2880 * Nat.shiftLeft 1 28)
    set tailI := cdiv (nexpNegUp (cdiv (25 * N1) 2)) 5
    set iDn := Nat.sub (s.1 / 768) errI
    set iUp := cdiv s.2 768 + errI + tailI
    set t := trapSumAux 2560 0 0
    set errJ := cdiv (115 * N1) (12 * Nat.shiftLeft 1 18)
    set tailJ := nexpNegUp (cdiv (25 * N1) 2)
    set jDn := Nat.sub (t.1 / 1024) errJ
    set jUp := cdiv t.2 1024 + errJ + tailJ
    set d0sqDn := d0Num * d0Num * N1 / Nat.shiftLeft 1 40
    set d0sqUp := cdiv (d0Num * d0Num * N1) (Nat.shiftLeft 1 40)
    set d0sq8Dn := d0Num * d0Num * N1 / Nat.shiftLeft 1 43
    set d0sq8Up := cdiv (d0Num * d0Num * N1) (Nat.shiftLeft 1 43)
    set d0Fix := Nat.shiftLeft d0Num 20
    set c1Dn := nmulDn d0Fix (Nat.sub (d0sqDn / 4) (2 * N1))
    set c1Up := nmulUp d0Fix (Nat.sub (cdiv d0sqUp 4) (2 * N1))
    set c2Dn := d0sqDn / 2
    set c2Up := cdiv d0sqUp 2
    set pHalfDn := nmulDn (nmulDn PL0 (nexpNegDn d0sq8Up)) (nmulDn c1Dn iDn + nmulDn c2Dn jDn) / 2
    set pHalfUp := cdiv (nmulUp (nmulUp PU0 (nexpNegUp d0sq8Dn)) (nmulUp c1Up iUp + nmulUp c2Up jUp)) 2
    set d050Dn := d0Fix / 50
    set d050Up := cdiv d0Fix 50
    set errDeriv := max (Nat.sub pHalfUp d050Dn) (Nat.sub d050Up pHalfDn)
    set quadLossUp := 25 * nmulUp errDeriv errDeriv
    set prefDn := nmulDn (nmulDn PL0 d0sqDn) (nexpNegDn d0sq8Up)
    set fDn := d0Num * d0Num * N1 / (100 * Nat.shiftLeft 1 40) + nmulDn prefDn iDn / 2
    have hcert : cdiv (36672788 * N1) 100000000 + quadLossUp < fDn := by
        have h := longHi_cert
        unfold checkLongHi longHiData at h
        dsimp only at h
        split_ifs at h with hlt
        · exact Nat.blt_eq.mp hlt
    have hN : (N1 : ℝ) = 2 ^ 40 := by norm_num [N1]
    have h40 : ((Nat.shiftLeft 1 40 : ℕ) : ℝ) = 2 ^ 40 := by
        change ((1 <<< 40 : ℕ) : ℝ) = _; rw [Nat.shiftLeft_eq]; norm_num
    have h43 : ((Nat.shiftLeft 1 43 : ℕ) : ℝ) = 2 ^ 43 := by
        change ((1 <<< 43 : ℕ) : ℝ) = _; rw [Nat.shiftLeft_eq]; norm_num
    have h28 : ((Nat.shiftLeft 1 28 : ℕ) : ℝ) = 2 ^ 28 := by
        change ((1 <<< 28 : ℕ) : ℝ) = _; rw [Nat.shiftLeft_eq]; norm_num
    have h18 : ((Nat.shiftLeft 1 18 : ℕ) : ℝ) = 2 ^ 18 := by
        change ((1 <<< 18 : ℕ) : ℝ) = _; rw [Nat.shiftLeft_eq]; norm_num
    have h50 : Ioi (5 : ℝ) ⊆ Ioi (0 : ℝ) := fun u hu => lt_trans (by norm_num : (0 : ℝ) < 5) hu
    -- Split integrals at U = 5
    have hI_split : I = (∫ u in (0 : ℝ)..5, F u) + ∫ u in Ioi (5 : ℝ), F u := by
        have h := setIntegral_union (Ioc_disjoint_Ioi le_rfl) measurableSet_Ioi
            (hF_int.mono_set fun u hu => hu.1) (hF_int.mono_set h50)
        rw [Ioc_union_Ioi_eq_Ioi (by norm_num : (0 : ℝ) ≤ 5)] at h
        rw [← intervalIntegral.integral_of_le (by norm_num : (0 : ℝ) ≤ 5)] at h
        exact h
    have hJ_split : J = (∫ u in (0 : ℝ)..5, G u) + ∫ u in Ioi (5 : ℝ), G u := by
        have h := setIntegral_union (Ioc_disjoint_Ioi le_rfl) measurableSet_Ioi
            (hG_int.mono_set fun u hu => hu.1) (hG_int.mono_set h50)
        rw [Ioc_union_Ioi_eq_Ioi (by norm_num : (0 : ℝ) ≤ 5)] at h
        rw [← intervalIntegral.integral_of_le (by norm_num : (0 : ℝ) ≤ 5)] at h
        exact h
    have hI_tail_nn : 0 ≤ ∫ u in Ioi (5 : ℝ), F u :=
        setIntegral_nonneg measurableSet_Ioi fun u _ => div_nonneg (exp_pos _).le (cosh_pos_all _).le
    have hJ_tail_nn : 0 ≤ ∫ u in Ioi (5 : ℝ), G u :=
        setIntegral_nonneg measurableSet_Ioi fun u hu =>
            div_nonneg (mul_nonneg (mul_nonneg (by linarith [mem_Ioi.mp hu]) (exp_pos _).le)
                (Real.sinh_nonneg_iff.mpr (by
                    have : 0 < u := by linarith [mem_Ioi.mp hu]
                    linarith [mul_pos (by linarith : (0 : ℝ) < d0) this]))) (sq_nonneg _)
    have h252_cdiv : val (cdiv (25 * N1) 2 : ℤ) = 25 / 2 := by
        have h : cdiv (25 * N1) 2 = 25 * 2 ^ 39 := by decide
        rw [h]; unfold val; norm_num
    have hI_tail_up : ∫ u in Ioi (5 : ℝ), F u ≤ val (tailI : ℤ) := by
        have h1 : ∫ u in Ioi (5 : ℝ), F u ≤ ∫ u in Ioi (5 : ℝ), exp (-(u ^ 2 / 2)) := by
            refine setIntegral_mono_on (hF_int.mono_set h50) ?_
                measurableSet_Ioi fun u _ => ?_
            · have h := (phi_integrable.const_mul (phi 0)⁻¹).integrableOn (s := Ioi (5 : ℝ))
              refine h.congr_fun (fun u _ => ?_) measurableSet_Ioi
              rw [phi_exp u, inv_mul_cancel_left₀ (phi_pos 0).ne']
            · unfold F; exact div_le_self (exp_pos _).le (one_le_cosh _)
        have h2 := h1.trans integral_tail_exp_le
        have h3 : exp (-(25 / 2)) ≤ val (nexpNegUp (cdiv (25 * N1) 2) : ℤ) := by
            rw [← h252_cdiv]; exact le_nexpNegUp _
        have h4 : val (nexpNegUp (cdiv (25 * N1) 2) : ℤ) / 5 ≤ val (tailI : ℤ) := by
            simpa only [tailI, Nat.cast_ofNat] using le_val_cdiv (nexpNegUp (cdiv (25 * N1) 2)) 5 (by norm_num)
        linarith only [h2, h3, h4]
    have hJ_tail_up : ∫ u in Ioi (5 : ℝ), G u ≤ val (tailJ : ℤ) := by
        have h1 : ∫ u in Ioi (5 : ℝ), G u ≤ ∫ u in Ioi (5 : ℝ), u * exp (-(u ^ 2 / 2)) := by
            have hint : IntegrableOn (fun u => u * exp (-(u ^ 2 / 2))) (Ioi (5 : ℝ)) := by
                refine integrable_abs_mul_exp.integrableOn.congr_fun (fun u hu => ?_) measurableSet_Ioi
                rw [abs_of_pos (by linarith only [mem_Ioi.mp hu])]
            refine setIntegral_mono_on (hG_int.mono_set h50)
                hint measurableSet_Ioi fun u hu => ?_
            unfold G; rw [mul_div_assoc]
            have hsh_le : sinh (d0 * u / 2) ≤ cosh (d0 * u / 2) ^ 2 := by
                have h1' : sinh (d0 * u / 2) ≤ cosh (d0 * u / 2) := by
                    rw [Real.sinh_eq, Real.cosh_eq]; linarith only [exp_pos (-(d0 * u / 2))]
                have h2' : 1 ≤ cosh (d0 * u / 2) := one_le_cosh _
                nlinarith only [h1', h2']
            exact mul_le_of_le_one_right (mul_nonneg (by linarith only [mem_Ioi.mp hu]) (exp_pos _).le)
                ((div_le_one (sq_pos_of_pos (cosh_pos_all _))).mpr hsh_le)
        have h2 := h1.trans (le_of_eq integral_tail_u_exp)
        have h3 : exp (-(25 / 2)) ≤ val (tailJ : ℤ) := by
            unfold tailJ; rw [← h252_cdiv]; exact le_nexpNegUp _
        exact h2.trans h3
    -- Bounds on I and J from simpSum_bounds and trapSum_bounds
    have hI_simp := simpSum_bounds 640 0 0; dsimp only at hI_simp
    have hJ_trap := trapSum_bounds 2560 0 0; dsimp only at hJ_trap
    have h640 : ((640 : ℕ) : ℝ) / 128 = 5 := by norm_num
    have h2560 : ((2560 : ℕ) : ℝ) / 512 = 5 := by norm_num
    have h0v : val ((0 : ℕ) : ℤ) = 0 := by unfold val; norm_num
    rw [h640, h0v, sub_zero, sub_zero] at hI_simp
    rw [h2560, h0v, sub_zero, sub_zero] at hJ_trap
    have hI_simp1 : val (s.1 : ℤ) / 768 - (640 : ℝ) * 639 / (2880 * 128 ^ 5) ≤ ∫ u in (0 : ℝ)..5, F u := by
        simpa only [s, F, d0, Nat.cast_ofNat] using hI_simp.1
    have hI_simp2 : ∫ u in (0 : ℝ)..5, F u ≤ val (s.2 : ℤ) / 768 + (640 : ℝ) * 639 / (2880 * 128 ^ 5) := by
        simpa only [s, F, d0, Nat.cast_ofNat] using hI_simp.2
    have hJ_trap1 : val (t.1 : ℤ) / 1024 - (2560 : ℝ) * 23 / (12 * 512 ^ 3) ≤ ∫ u in (0 : ℝ)..5, G u := by
        simpa only [t, G, d0, Nat.cast_ofNat] using hJ_trap.1
    have hJ_trap2 : ∫ u in (0 : ℝ)..5, G u ≤ val (t.2 : ℤ) / 1024 + (2560 : ℝ) * 23 / (12 * 512 ^ 3) := by
        simpa only [t, G, d0, Nat.cast_ofNat] using hJ_trap.2
    have herrI : (640 : ℝ) * 639 / (2880 * 128 ^ 5) ≤ val (errI : ℤ) := by
        have h := val_cdiv_ge (3195 * N1) (d := 2880 * Nat.shiftLeft 1 28) (by decide)
        unfold errI val; rw [le_div_iff₀ (by positivity)]
        have : (640 : ℝ) * 639 / (2880 * 128 ^ 5) * 2 ^ 40 =
                ((3195 * N1 : ℕ) : ℝ) / ((2880 * Nat.shiftLeft 1 28 : ℕ) : ℝ) := by
            push_cast; rw [hN, h28]; ring
        rw [this]; exact_mod_cast h
    have herrJ : (2560 : ℝ) * 23 / (12 * 512 ^ 3) ≤ val (errJ : ℤ) := by
        have h := val_cdiv_ge (115 * N1) (d := 12 * Nat.shiftLeft 1 18) (by decide)
        unfold errJ val; rw [le_div_iff₀ (by positivity)]
        have : (2560 : ℝ) * 23 / (12 * 512 ^ 3) * 2 ^ 40 =
                ((115 * N1 : ℕ) : ℝ) / ((12 * Nat.shiftLeft 1 18 : ℕ) : ℝ) := by
            push_cast; rw [hN, h18]; ring
        rw [this]; exact_mod_cast h
    have hI_dn : val (iDn : ℤ) ≤ I := by
        rcases le_total (s.1 / 768) errI with hle | hle
        · have hz : iDn = 0 := Nat.sub_eq_zero_of_le hle
          rw [hz, h0v]
          exact setIntegral_nonneg measurableSet_Ioi fun u _ => div_nonneg (exp_pos _).le (cosh_pos_all _).le
        · have hsub : val (iDn : ℤ) = val ((s.1 / 768 : ℕ) : ℤ) - val (errI : ℤ) := by
              change val ((s.1 / 768 - errI : ℕ) : ℤ) = _; rw [Nat.cast_sub hle, val_sub]
          have hdiv : val ((s.1 / 768 : ℕ) : ℤ) ≤ val (s.1 : ℤ) / 768 := by
              simpa only [Nat.cast_ofNat] using val_natDiv_le s.1 768 (by norm_num)
          rw [hsub, hI_split]; linarith only [hI_simp1, hdiv, herrI, hI_tail_nn]
    have hI_up : I ≤ val (iUp : ℤ) := by
        have hdiv : val (s.2 : ℤ) / 768 ≤ val (cdiv s.2 768 : ℤ) := by
            simpa only [Nat.cast_ofNat] using le_val_cdiv s.2 768 (by norm_num)
        unfold iUp; rw [Nat.cast_add, Nat.cast_add, val_add, val_add, hI_split]
        linarith only [hI_simp2, hdiv, herrI, hI_tail_up]
    have hJ_dn : val (jDn : ℤ) ≤ J := by
        rcases le_total (t.1 / 1024) errJ with hle | hle
        · have hz : jDn = 0 := Nat.sub_eq_zero_of_le hle
          rw [hz, h0v]
          exact setIntegral_nonneg measurableSet_Ioi fun u hu =>
              div_nonneg (mul_nonneg (mul_nonneg (mem_Ioi.mp hu).le (exp_pos _).le)
                  (Real.sinh_nonneg_iff.mpr (div_nonneg (mul_nonneg (by linarith only [hd0_45]) (mem_Ioi.mp hu).le) (by norm_num))))
                  (sq_nonneg _)
        · have hsub : val (jDn : ℤ) = val ((t.1 / 1024 : ℕ) : ℤ) - val (errJ : ℤ) := by
              change val ((t.1 / 1024 - errJ : ℕ) : ℤ) = _; rw [Nat.cast_sub hle, val_sub]
          have hdiv : val ((t.1 / 1024 : ℕ) : ℤ) ≤ val (t.1 : ℤ) / 1024 := by
              simpa only [Nat.cast_ofNat] using val_natDiv_le t.1 1024 (by norm_num)
          rw [hsub, hJ_split]; linarith only [hJ_trap1, hdiv, herrJ, hJ_tail_nn]
    have hJ_up : J ≤ val (jUp : ℤ) := by
        have hdiv : val (t.2 : ℤ) / 1024 ≤ val (cdiv t.2 1024 : ℤ) := by
            simpa only [Nat.cast_ofNat] using le_val_cdiv t.2 1024 (by norm_num)
        unfold jUp; rw [Nat.cast_add, Nat.cast_add, val_add, val_add, hJ_split]
        linarith only [hJ_trap2, hdiv, herrJ, hJ_tail_up]
    -- Scalar bounds for d0Fix, d0sqDn/Up, d0sq8Dn/Up, c1Dn/Up, c2Dn/Up
    have hd0Fix : val (d0Fix : ℤ) = d0 := by
        unfold d0Fix d0; rw [val_shiftLeft]; norm_num; ring
    have hd0sq_dn : val (d0sqDn : ℤ) ≤ d0 ^ 2 := by
        have h := val_ndiv_le (d0Num * d0Num * N1) (d := Nat.shiftLeft 1 40) (by decide)
        unfold d0sqDn val; rw [div_le_iff₀ (by positivity)]
        have : d0 ^ 2 * 2 ^ 40 = ((d0Num * d0Num * N1 : ℕ) : ℝ) / ((Nat.shiftLeft 1 40 : ℕ) : ℝ) := by
            unfold d0; push_cast; rw [hN, h40]; ring
        rw [this]; exact_mod_cast h
    have hd0sq_up : d0 ^ 2 ≤ val (d0sqUp : ℤ) := by
        have h := val_cdiv_ge (d0Num * d0Num * N1) (d := Nat.shiftLeft 1 40) (by decide)
        unfold d0sqUp val; rw [le_div_iff₀ (by positivity)]
        have : d0 ^ 2 * 2 ^ 40 = ((d0Num * d0Num * N1 : ℕ) : ℝ) / ((Nat.shiftLeft 1 40 : ℕ) : ℝ) := by
            unfold d0; push_cast; rw [hN, h40]; ring
        rw [this]; exact_mod_cast h
    have hd0sq8_dn : val (d0sq8Dn : ℤ) ≤ d0 ^ 2 / 8 := by
        have h := val_ndiv_le (d0Num * d0Num * N1) (d := Nat.shiftLeft 1 43) (by decide)
        unfold d0sq8Dn val; rw [div_le_iff₀ (by positivity)]
        have : d0 ^ 2 / 8 * 2 ^ 40 = ((d0Num * d0Num * N1 : ℕ) : ℝ) / ((Nat.shiftLeft 1 43 : ℕ) : ℝ) := by
            unfold d0; push_cast; rw [hN, h43]; ring
        rw [this]; exact_mod_cast h
    have hd0sq8_up : d0 ^ 2 / 8 ≤ val (d0sq8Up : ℤ) := by
        have h := val_cdiv_ge (d0Num * d0Num * N1) (d := Nat.shiftLeft 1 43) (by decide)
        unfold d0sq8Up val; rw [le_div_iff₀ (by positivity)]
        have : d0 ^ 2 / 8 * 2 ^ 40 = ((d0Num * d0Num * N1 : ℕ) : ℝ) / ((Nat.shiftLeft 1 43 : ℕ) : ℝ) := by
            unfold d0; push_cast; rw [hN, h43]; ring
        rw [this]; exact_mod_cast h
    have hc1_sub_dn : 2 * N1 ≤ d0sqDn / 4 := by decide
    have hc1_sub_up : 2 * N1 ≤ cdiv d0sqUp 4 := by decide
    have hc1_dn : val (c1Dn : ℤ) ≤ d0 * (d0 ^ 2 / 4 - 2) := by
        refine (nmulDn_le _ _).trans ?_
        have hsub : val ((Nat.sub (d0sqDn / 4) (2 * N1) : ℕ) : ℤ) =
                val ((d0sqDn / 4 : ℕ) : ℤ) - val ((2 * N1 : ℕ) : ℤ) := by
            change val ((d0sqDn / 4 - 2 * N1 : ℕ) : ℤ) = _; rw [Nat.cast_sub hc1_sub_dn, val_sub]
        have h1 : val ((d0sqDn / 4 : ℕ) : ℤ) ≤ d0 ^ 2 / 4 := by
            have h := val_natDiv_le d0sqDn 4 (by norm_num)
            rw [Nat.cast_ofNat] at h; linarith only [h, hd0sq_dn]
        have h2 : val ((2 * N1 : ℕ) : ℤ) = 2 := by unfold val N1; norm_num
        rw [hd0Fix, hsub, h2]
        exact mul_le_mul_of_nonneg_left (by linarith only [h1]) (by linarith only [hd0_45])
    have hc1_up : d0 * (d0 ^ 2 / 4 - 2) ≤ val (c1Up : ℤ) := by
        refine le_trans ?_ (le_nmulUp _ _)
        have hsub : val ((Nat.sub (cdiv d0sqUp 4) (2 * N1) : ℕ) : ℤ) =
                val (cdiv d0sqUp 4 : ℤ) - val ((2 * N1 : ℕ) : ℤ) := by
            change val ((cdiv d0sqUp 4 - 2 * N1 : ℕ) : ℤ) = _; rw [Nat.cast_sub hc1_sub_up, val_sub]
        have h1 : d0 ^ 2 / 4 ≤ val (cdiv d0sqUp 4 : ℤ) := by
            have h := le_val_cdiv d0sqUp 4 (by norm_num)
            rw [Nat.cast_ofNat] at h; linarith only [h, hd0sq_up]
        have h2 : val ((2 * N1 : ℕ) : ℤ) = 2 := by unfold val N1; norm_num
        rw [hd0Fix, hsub, h2]
        exact mul_le_mul_of_nonneg_left (by linarith only [h1]) (by linarith only [hd0_45])
    have hc2_dn : val (c2Dn : ℤ) ≤ d0 ^ 2 / 2 := by
        have h := val_natDiv_le d0sqDn 2 (by norm_num)
        rw [Nat.cast_ofNat] at h; change val ((d0sqDn / 2 : ℕ) : ℤ) ≤ _; linarith only [h, hd0sq_dn]
    have hc2_up : d0 ^ 2 / 2 ≤ val (c2Up : ℤ) := by
        have h := le_val_cdiv d0sqUp 2 (by norm_num)
        rw [Nat.cast_ofNat] at h; change _ ≤ val (cdiv d0sqUp 2 : ℤ); linarith only [h, hd0sq_up]
    have hc1_nn : 0 ≤ d0 * (d0 ^ 2 / 4 - 2) := by nlinarith only [hd0_45]
    have hd0sq_nn : 0 ≤ d0 ^ 2 / 2 := by nlinarith only [hd0_45]
    -- Bounds on P / 2
    have hP_dn : val (pHalfDn : ℤ) ≤ P / 2 := by
        have hdiv : val (pHalfDn : ℤ) ≤
                val (nmulDn (nmulDn PL0 (nexpNegDn d0sq8Up)) (nmulDn c1Dn iDn + nmulDn c2Dn jDn) : ℤ) / 2 := by
            simpa only [pHalfDn, Nat.cast_ofNat] using
                val_natDiv_le (nmulDn (nmulDn PL0 (nexpNegDn d0sq8Up)) (nmulDn c1Dn iDn + nmulDn c2Dn jDn)) 2 (by norm_num)
        refine hdiv.trans (div_le_div_of_nonneg_right ?_ (by norm_num))
        have he : val (nexpNegDn d0sq8Up : ℤ) ≤ exp (-(d0 ^ 2 / 8)) :=
            (nexpNegDn_le _).trans (exp_le_exp.mpr (by linarith only [hd0sq8_up]))
        have hpre : val (nmulDn PL0 (nexpNegDn d0sq8Up) : ℤ) ≤ phi 0 * exp (-(d0 ^ 2 / 8)) :=
            (nmulDn_le _ _).trans (mul_le_mul PL0_le he (val_nat_nonneg _) (phi_pos 0).le)
        have hsum : val ((nmulDn c1Dn iDn + nmulDn c2Dn jDn : ℕ) : ℤ) ≤
                d0 * (d0 ^ 2 / 4 - 2) * I + d0 ^ 2 / 2 * J := by
            rw [Nat.cast_add, val_add]
            have h1 : val (nmulDn c1Dn iDn : ℤ) ≤ d0 * (d0 ^ 2 / 4 - 2) * I :=
                (nmulDn_le _ _).trans (mul_le_mul hc1_dn hI_dn (val_nat_nonneg _) hc1_nn)
            have h2 : val (nmulDn c2Dn jDn : ℤ) ≤ d0 ^ 2 / 2 * J :=
                (nmulDn_le _ _).trans (mul_le_mul hc2_dn hJ_dn (val_nat_nonneg _) hd0sq_nn)
            linarith only [h1, h2]
        exact (nmulDn_le _ _).trans (mul_le_mul hpre hsum (val_nat_nonneg _)
            (mul_nonneg (phi_pos 0).le (exp_pos _).le))
    have hP_up : P / 2 ≤ val (pHalfUp : ℤ) := by
        have hdiv : val (nmulUp (nmulUp PU0 (nexpNegUp d0sq8Dn)) (nmulUp c1Up iUp + nmulUp c2Up jUp) : ℤ) / 2 ≤
                val (pHalfUp : ℤ) := by
            simpa only [pHalfUp, Nat.cast_ofNat] using
                le_val_cdiv (nmulUp (nmulUp PU0 (nexpNegUp d0sq8Dn)) (nmulUp c1Up iUp + nmulUp c2Up jUp)) 2 (by norm_num)
        refine (div_le_div_of_nonneg_right ?_ (by norm_num)).trans hdiv
        have he : exp (-(d0 ^ 2 / 8)) ≤ val (nexpNegUp d0sq8Dn : ℤ) :=
            (exp_le_exp.mpr (by linarith only [hd0sq8_dn])).trans (le_nexpNegUp _)
        have hpre : phi 0 * exp (-(d0 ^ 2 / 8)) ≤ val (nmulUp PU0 (nexpNegUp d0sq8Dn) : ℤ) :=
            (mul_le_mul le_PU0 he (exp_pos _).le (val_nat_nonneg _)).trans (le_nmulUp _ _)
        have hI0 : 0 ≤ I := (val_nat_nonneg iDn).trans hI_dn
        have hJ0 : 0 ≤ J := (val_nat_nonneg jDn).trans hJ_dn
        have hsum : d0 * (d0 ^ 2 / 4 - 2) * I + d0 ^ 2 / 2 * J ≤
                val ((nmulUp c1Up iUp + nmulUp c2Up jUp : ℕ) : ℤ) := by
            rw [Nat.cast_add, val_add]
            have h1 : d0 * (d0 ^ 2 / 4 - 2) * I ≤ val (nmulUp c1Up iUp : ℤ) :=
                (mul_le_mul hc1_up hI_up hI0 (val_nat_nonneg _)).trans (le_nmulUp _ _)
            have h2 : d0 ^ 2 / 2 * J ≤ val (nmulUp c2Up jUp : ℤ) :=
                (mul_le_mul hc2_up hJ_up hJ0 (val_nat_nonneg _)).trans (le_nmulUp _ _)
            linarith only [h1, h2]
        exact (mul_le_mul hpre hsum (add_nonneg (mul_nonneg hc1_nn hI0) (mul_nonneg hd0sq_nn hJ0))
            (val_nat_nonneg _)).trans (le_nmulUp _ _)
    -- Bound |d0/50 - P/2| ≤ val errDeriv, hence 25*(d0/50 - P/2)^2 ≤ val quadLossUp
    have hd050_dn : val (d050Dn : ℤ) ≤ d0 / 50 := by
        have h := val_natDiv_le d0Fix 50 (by norm_num)
        rw [hd0Fix] at h; simpa only [d050Dn, Nat.cast_ofNat] using h
    have hd050_up : d0 / 50 ≤ val (d050Up : ℤ) := by
        have h := le_val_cdiv d0Fix 50 (by norm_num)
        rw [hd0Fix] at h; simpa only [d050Up, Nat.cast_ofNat] using h
    have hderiv_abs : |d0 / 50 - P / 2| ≤ val (errDeriv : ℤ) := by
        have h1 : P / 2 - d0 / 50 ≤ val (Nat.sub pHalfUp d050Dn : ℤ) := by
            rcases le_total d050Dn pHalfUp with h | h
            · change _ ≤ val ((pHalfUp - d050Dn : ℕ) : ℤ)
              rw [Nat.cast_sub h, val_sub]; linarith only [hP_up, hd050_dn]
            · have hv : val (pHalfUp : ℤ) ≤ val (d050Dn : ℤ) := val_le (by exact_mod_cast h)
              linarith only [hv, hP_up, hd050_dn, val_nat_nonneg (Nat.sub pHalfUp d050Dn)]
        have h2 : d0 / 50 - P / 2 ≤ val (Nat.sub d050Up pHalfDn : ℤ) := by
            rcases le_total pHalfDn d050Up with h | h
            · change _ ≤ val ((d050Up - pHalfDn : ℕ) : ℤ)
              rw [Nat.cast_sub h, val_sub]; linarith only [hd050_up, hP_dn]
            · have hv : val (d050Up : ℤ) ≤ val (pHalfDn : ℤ) := val_le (by exact_mod_cast h)
              linarith only [hv, hd050_up, hP_dn, val_nat_nonneg (Nat.sub d050Up pHalfDn)]
        have hm1 : val (Nat.sub pHalfUp d050Dn : ℤ) ≤ val (errDeriv : ℤ) :=
            val_le (by exact_mod_cast le_max_left (Nat.sub pHalfUp d050Dn) (Nat.sub d050Up pHalfDn))
        have hm2 : val (Nat.sub d050Up pHalfDn : ℤ) ≤ val (errDeriv : ℤ) :=
            val_le (by exact_mod_cast le_max_right (Nat.sub pHalfUp d050Dn) (Nat.sub d050Up pHalfDn))
        rw [abs_le]; exact ⟨by linarith only [h1, hm1], by linarith only [h2, hm2]⟩
    have hql : 25 * (d0 / 50 - P / 2) ^ 2 ≤ val (quadLossUp : ℤ) := by
        have hsq : (d0 / 50 - P / 2) ^ 2 ≤ val (errDeriv : ℤ) * val (errDeriv : ℤ) := by
            rw [← sq_abs, sq]
            exact mul_le_mul hderiv_abs hderiv_abs (abs_nonneg _) (val_nat_nonneg _)
        have hm := hsq.trans (le_nmulUp errDeriv errDeriv)
        unfold quadLossUp
        rw [show ((25 * nmulUp errDeriv errDeriv : ℕ) : ℤ) = 25 * (nmulUp errDeriv errDeriv : ℤ) by push_cast; rfl,
            show val (25 * (nmulUp errDeriv errDeriv : ℤ)) = 25 * val (nmulUp errDeriv errDeriv : ℤ) by
                unfold val; push_cast; ring]
        linarith only [hm]
    -- Bound val fDn ≤ d0^2/100 + cross d0 1 1 / 2
    have hfDn_le : val (fDn : ℤ) ≤ d0 ^ 2 / 100 + cross d0 1 1 / 2 := by
        unfold fDn; rw [Nat.cast_add, val_add]
        have hd0100 : val ((d0Num * d0Num * N1 / (100 * Nat.shiftLeft 1 40) : ℕ) : ℤ) ≤ d0 ^ 2 / 100 := by
            have h := val_ndiv_le (d0Num * d0Num * N1) (d := 100 * Nat.shiftLeft 1 40) (by decide)
            unfold val; rw [div_le_iff₀ (by positivity)]
            have : d0 ^ 2 / 100 * 2 ^ 40 =
                    ((d0Num * d0Num * N1 : ℕ) : ℝ) / ((100 * Nat.shiftLeft 1 40 : ℕ) : ℝ) := by
                unfold d0; push_cast; rw [hN, h40]; ring
            rw [this]; exact_mod_cast h
        have hhc : val ((nmulDn prefDn iDn / 2 : ℕ) : ℤ) ≤ cross d0 1 1 / 2 := by
            rw [cross_one_one d0]
            have hdiv : val ((nmulDn prefDn iDn / 2 : ℕ) : ℤ) ≤ val (nmulDn prefDn iDn : ℤ) / 2 := by
                simpa only [Nat.cast_ofNat] using val_natDiv_le (nmulDn prefDn iDn) 2 (by norm_num)
            refine hdiv.trans (div_le_div_of_nonneg_right ?_ (by norm_num))
            have he : val (nexpNegDn d0sq8Up : ℤ) ≤ exp (-(d0 ^ 2 / 8)) :=
                (nexpNegDn_le _).trans (exp_le_exp.mpr (by linarith only [hd0sq8_up]))
            have hpre1 : val (nmulDn PL0 d0sqDn : ℤ) ≤ phi 0 * d0 ^ 2 :=
                (nmulDn_le _ _).trans (mul_le_mul PL0_le hd0sq_dn (val_nat_nonneg _) (phi_pos 0).le)
            have hpre2 : val (prefDn : ℤ) ≤ phi 0 * (d0 ^ 2 * exp (-(d0 ^ 2 / 8))) := by
                unfold prefDn
                have h := (nmulDn_le _ _).trans (mul_le_mul hpre1 he (val_nat_nonneg _)
                    (mul_nonneg (phi_pos 0).le (sq_nonneg d0)))
                linarith only [h]
            exact (nmulDn_le _ _).trans (mul_le_mul hpre2 hI_dn (val_nat_nonneg _)
                (mul_nonneg (phi_pos 0).le (mul_nonneg (sq_nonneg d0) (exp_pos _).le)))
        linarith only [hd0100, hhc]
    have ht_le : (0.36672788 : ℝ) ≤ val (cdiv (36672788 * N1) 100000000 : ℤ) := by
        have h := val_cdiv_ge (36672788 * N1) (d := 100000000) (by decide)
        unfold val; rw [le_div_iff₀ (by positivity)]
        have : (0.36672788 : ℝ) * 2 ^ 40 = ((36672788 * N1 : ℕ) : ℝ) / 100000000 := by
            push_cast; rw [hN]; ring
        rw [this]; exact_mod_cast h
    have hlt_val : val ((cdiv (36672788 * N1) 100000000 + quadLossUp : ℕ) : ℤ) < val (fDn : ℤ) :=
        val_lt (Int.ofNat_lt.mpr hcert)
    rw [Nat.cast_add, val_add] at hlt_val
    linarith only [ht_le, hlt_val, hql, hfDn_le, hquad]

theorem floor_long (d : ℝ) (h1 : 1.98 ≤ d) :
        0.36672788 < d ^ 2 / 100 + cross d 1 1 / 2 := by
    rcases le_total d 4.5 with hle | hge
    · exact floor_long_lo h1 hle
    · exact floor_long_hi hge

end

end Witsenhausen.Anchor.Discharge.CrossBounds

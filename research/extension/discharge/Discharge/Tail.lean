import Discharge.Gaussian

/-! Certified bounds for the standard normal tail `Q t = ∫ x in Ioi t, phi x`.

For polynomials `N, D` let `G = -phi * N / D`. Then
`G' = phi * (x N D - (N' D - N D')) / D²`. When
`x N D - (N' D - N D') - D² = c` is a constant, `G' = phi * (1 + c / D²)`:
above `phi` for `c ≥ 0` and below it for `c ≤ 0`. Integrating over
`(t, ∞)` gives `Q t ≤ phi t * N t / D t` or the reverse. The convergents of
Laplace's continued fraction `Q/phi = 1/(x+1/(x+2/(x+3/(x+…))))` satisfy
this with `c = (-1)^(n+1) n!`, so odd convergents bound `Q` from above and
even ones from below.

Polynomials are coefficient lists, lowest degree first. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set Filter Topology

/-- Horner evaluation of a coefficient list. -/
def pe : List ℝ → ℝ → ℝ
    | [], _ => 0
    | a :: p, x => a + x * pe p x

def padd : List ℝ → List ℝ → List ℝ
    | [], q => q
    | p, [] => p
    | a :: p, b :: q => (a + b) :: padd p q

/-- Coefficients of the derivative. -/
def pd : List ℝ → List ℝ
    | [] => []
    | _ :: p => padd p (0 :: pd p)

theorem pe_padd (p q : List ℝ) (x : ℝ) : pe (padd p q) x = pe p x + pe q x := by
    induction p generalizing q with
    | nil => simp [padd, pe]
    | cons a p ih =>
        cases q with
        | nil => simp [padd, pe]
        | cons b q => simp only [padd, pe, ih]; ring

theorem hasDerivAt_pe (p : List ℝ) (x : ℝ) : HasDerivAt (pe p) (pe (pd p) x) x := by
    induction p with
    | nil => simpa [pe, pd] using hasDerivAt_const x (0:ℝ)
    | cons a p ih =>
        have h := ((hasDerivAt_id x).mul ih).const_add a
        have e : pe (a :: p) = fun y => a + id y * pe p y := rfl
        rw [e]
        convert h using 1
        simp only [pd, pe_padd, pe, id]
        ring

theorem pe_nonneg {p : List ℝ} (hp : ∀ a ∈ p, 0 ≤ a) {x : ℝ} (hx : 0 ≤ x) : 0 ≤ pe p x := by
    induction p with
    | nil => simp [pe]
    | cons a p ih =>
        simp only [List.mem_cons, forall_eq_or_imp] at hp
        simp only [pe]
        exact add_nonneg hp.1 (mul_nonneg hx (ih hp.2))

theorem pe_mono {p : List ℝ} (hp : ∀ a ∈ p, 0 ≤ a) {x y : ℝ} (hx : 0 ≤ x) (h : x ≤ y) :
        pe p x ≤ pe p y := by
    induction p with
    | nil => simp [pe]
    | cons a p ih =>
        simp only [List.mem_cons, forall_eq_or_imp] at hp
        simp only [pe]
        have := ih hp.2
        have := pe_nonneg hp.2 hx
        nlinarith

/-- The standard normal upper tail. -/
noncomputable def Q (t : ℝ) : ℝ := ∫ x in Ioi t, phi x

theorem phi_integrable : Integrable phi := integrable_gaussianPDFReal 0 1

/-- The derivative of `-phi * N / D`. -/
theorem hasDerivAt_ratio {N D : List ℝ} {c x : ℝ} (hD : 0 < pe D x)
        (hid : x * pe N x * pe D x - (pe (pd N) x * pe D x - pe N x * pe (pd D) x) -
            pe D x ^ 2 = c) :
        HasDerivAt (fun y => -(phi y * pe N y / pe D y)) (phi x * (1 + c / pe D x ^ 2)) x := by
    have h := (((hasDerivAt_phi x).mul (hasDerivAt_pe N x)).div (hasDerivAt_pe D x) hD.ne').neg
    convert h using 1
    simp only [Pi.mul_apply]
    field_simp
    rw [← hid]
    ring

/-- The limit at infinity of `-phi * N / D` when `0 ≤ N / D ≤ 1 / t`. -/
theorem tendsto_ratio {N D : List ℝ} {t : ℝ} (ht : 0 < t)
        (hD : ∀ x, t ≤ x → 0 < pe D x)
        (hN : ∀ x, t ≤ x → 0 ≤ pe N x ∧ x * pe N x ≤ pe D x) :
        Tendsto (fun y => -(phi y * pe N y / pe D y)) atTop (𝓝 0) := by
    have up : Tendsto (fun y => phi y / t) atTop (𝓝 0) := by
        simpa using tendsto_phi.div_const t
    have lo : Tendsto (fun y => -(phi y / t)) atTop (𝓝 0) := by simpa using up.neg
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' lo tendsto_const_nhds ?_ ?_
    · filter_upwards [eventually_ge_atTop t] with x hx
      have d := hD x hx
      have ⟨n0, n1⟩ := hN x hx
      have p := phi_pos x
      rw [neg_le_neg_iff, mul_div_assoc]
      have r : pe N x / pe D x ≤ 1 / t := by
          rw [div_le_div_iff₀ d ht]
          nlinarith
      calc phi x * (pe N x / pe D x) ≤ phi x * (1 / t) := by gcongr
          _ = phi x / t := by ring
    · filter_upwards [eventually_ge_atTop t] with x hx
      have := div_nonneg (mul_nonneg (phi_pos x).le (hN x hx).1) (hD x hx).le
      linarith

/-- Upper bound for the tail from a ratio with `c ≥ 0`. -/
theorem Q_le_ratio {N D : List ℝ} {t c : ℝ} (ht : 0 < t)
        (hD : ∀ x, t ≤ x → 0 < pe D x)
        (hN : ∀ x, t ≤ x → 0 ≤ pe N x ∧ x * pe N x ≤ pe D x)
        (hid : ∀ x, x * pe N x * pe D x - (pe (pd N) x * pe D x - pe N x * pe (pd D) x) -
            pe D x ^ 2 = c)
        (hc : 0 ≤ c) : Q t ≤ phi t * pe N t / pe D t := by
    have deriv : ∀ x ∈ Ici t, HasDerivAt (fun y => -(phi y * pe N y / pe D y))
            (phi x * (1 + c / pe D x ^ 2)) x :=
        fun x hx => hasDerivAt_ratio (hD x hx) (hid x)
    have pos : ∀ x ∈ Ioi t, 0 ≤ phi x * (1 + c / pe D x ^ 2) := fun x _ => by
        have := phi_pos x
        positivity
    have lim := tendsto_ratio ht hD hN
    have e := integral_Ioi_of_hasDerivAt_of_nonneg' deriv pos lim
    have i := integrableOn_Ioi_deriv_of_nonneg' deriv pos lim
    calc Q t ≤ ∫ x in Ioi t, phi x * (1 + c / pe D x ^ 2) := by
            refine setIntegral_mono_on phi_integrable.integrableOn i measurableSet_Ioi ?_
            intro x _
            have := phi_pos x
            have : 0 ≤ c / pe D x ^ 2 := by positivity
            nlinarith
        _ = phi t * pe N t / pe D t := by rw [e]; ring

/-- Lower bound for the tail from a ratio with `c ≤ 0` and `D² ≥ -c` past `t`. -/
theorem ratio_le_Q {N D : List ℝ} {t c : ℝ} (ht : 0 < t)
        (hD : ∀ x, t ≤ x → 0 < pe D x)
        (hN : ∀ x, t ≤ x → 0 ≤ pe N x ∧ x * pe N x ≤ pe D x)
        (hid : ∀ x, x * pe N x * pe D x - (pe (pd N) x * pe D x - pe N x * pe (pd D) x) -
            pe D x ^ 2 = c)
        (hc : c ≤ 0) (hbig : ∀ x, t ≤ x → -c ≤ pe D x ^ 2) : phi t * pe N t / pe D t ≤ Q t := by
    have deriv : ∀ x ∈ Ici t, HasDerivAt (fun y => -(phi y * pe N y / pe D y))
            (phi x * (1 + c / pe D x ^ 2)) x :=
        fun x hx => hasDerivAt_ratio (hD x hx) (hid x)
    have frac : ∀ x, t ≤ x → 0 ≤ 1 + c / pe D x ^ 2 := fun x hx => by
        have d := pow_pos (hD x hx) 2
        have : -1 ≤ c / pe D x ^ 2 := by
            rw [le_div_iff₀ d]
            linarith [hbig x hx]
        linarith
    have pos : ∀ x ∈ Ioi t, 0 ≤ phi x * (1 + c / pe D x ^ 2) := fun x hx =>
        mul_nonneg (phi_pos x).le (frac x (le_of_lt hx))
    have lim := tendsto_ratio ht hD hN
    have e := integral_Ioi_of_hasDerivAt_of_nonneg' deriv pos lim
    have i := integrableOn_Ioi_deriv_of_nonneg' deriv pos lim
    calc phi t * pe N t / pe D t = ∫ x in Ioi t, phi x * (1 + c / pe D x ^ 2) := by
            rw [e]; ring
        _ ≤ Q t := by
            refine setIntegral_mono_on i phi_integrable.integrableOn measurableSet_Ioi ?_
            intro x hx
            have := phi_pos x
            have d := pow_pos (hD x (le_of_lt hx)) 2
            have : c / pe D x ^ 2 ≤ 0 := div_nonpos_of_nonpos_of_nonneg hc d.le
            nlinarith

end Witsenhausen.Anchor.Discharge

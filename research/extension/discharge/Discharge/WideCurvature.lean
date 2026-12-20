import Discharge.Crest
import Discharge.SideSound

/-! Wide curvature. Write y = x+z and t = x+e. After integrating the constant,
linear and centered quadratic terms, the loss to control is
  (2z + (z²-1)x)t - (z²-1)t²/2.
The two signs of the residual test give bounds on t. For bounded x we integrate
one-sided quadratic maxima on noise intervals. For x ≥ 15 the exponential
moment of the source excess gives a uniform bound on |xt| up to |z| = x/3.
Both arguments use the same Gaussian majorant outside their noise interval. -/

namespace Witsenhausen.Anchor.Discharge.WideCurvature

open MeasureTheory ProbabilityTheory Real Set Filter
open scoped ENNReal Topology
open Fix Excess

set_option maxHeartbeats 800000

private noncomputable def R (y d : ℝ) := exp (y*d - d^2/2)

private theorem weighted (s y t d : ℝ) :
        s/phi y * residual y t d = s*(d-t)*R y d := by
    have ratio : phi (y-d) = phi y * R y d := by
        rw [phi_exp (y-d), phi_exp y, R, mul_assoc, ← exp_add]
        congr 2
        ring
    rw [Excess.residual, ratio]
    field_simp [(phi_pos y).ne']

/-- Subtract the tangent bound on the likelihood ratio through the three
moment prices. Only the signed displacement term needs an integral bound. -/
private theorem signed {T x z e s k D : ℝ} (W : wideTest T x z e)
        (ht : 0 ≤ s*(x+e)) (hd : D ≤ 0.977) (hy : D ≤ 0.977 + 0.055*(x+z))
        (hk : 0 ≤ k) (old : ∀ d ≤ -6,
            phi 1.8 * (s*(d-(x+e))*R (x+z) d) ≤ k*phi (-1.8-d))
        {f : ℝ → ℝ} (fi : Integrable f (law T)) (fn : ∀ u, 0 ≤ f u)
        (cost : ∀ u d, possible T u d → s*d*R (x+z) d ≤ f u) :
        D*(s*(x+e)) ≤ k + ∫ u, f u ∂law T := by
    obtain ⟨m, hm, v, hv, test⟩ := W
    let p := s*(x+e)
    have w := test (s/phi (x+z)) (-p) (-p*(x+z)) (p/2) k hk (by
        intro d h
        rw [weighted]
        exact old d h)
    have le : -(k + (-p + -p*(x+z)*m + p/2*v)) ≤ ∫ u, f u ∂law T := by
        apply (ENNReal.ofReal_le_ofReal_iff (integral_nonneg fn)).mp
        rw [ofReal_integral_eq_lintegral_ofReal fi (ae_of_all _ fn)]
        refine w.trans (lintegral_mono fun u => iSup_le fun d => ?_)
        apply ENNReal.ofReal_le_ofReal
        rw [weighted]
        have a := mul_le_mul_of_nonneg_left (add_one_le_exp ((x+z)*d.val-d.val^2/2)) ht
        have b := cost u d.val d.property
        unfold R at b ⊢
        unfold p
        linarith only [a, b]
    have h : D ≤ 1+(x+z)*m-v/2 := by
        rcases le_total 0 (x+z) with h | h
        · linarith only [hd, hv.2, mul_nonneg h hm.1]
        · linarith only [hy, hv.2, mul_le_mul_of_nonpos_left hm.2 h]
    unfold p at le
    linarith only [le, mul_le_mul_of_nonneg_right h ht]

private theorem lower {T x z e : ℝ} (W : wideTest T x z e) (ht : x+e ≤ 0)
        (hl : 1/6 ≤ x+z+1.8) :
        0.88 * -(x+e) ≤ 6 * exp (-6*(x+z+1.8)) := by
    have h := signed (s := -1) (D := 0.88) W (by linarith) (by norm_num) (by linarith)
        (k := 6 * exp (-6*(x+z+1.8))) (by positivity) (by
            intro d hd
            have eq : phi 1.8 * R (x+z) d =
                    exp (d*(x+z+1.8)) * phi (-1.8-d) := by
                rw [phi_exp 1.8, R, mul_assoc, ← exp_add, phi_exp (-1.8-d),
                    mul_left_comm (exp _) (phi 0), ← exp_add]
                congr 2
                ring
            have a : -1*(d-(x+e)) ≤ 6*exp ((-6-d)*(x+z+1.8)) := by
                nlinarith only [ht, hd, add_one_le_exp ((-6-d)*(x+z+1.8)),
                    mul_le_mul_of_nonneg_left hl (show 0 ≤ -6-d by linarith)]
            rw [mul_left_comm, eq, ← mul_assoc]
            refine mul_le_mul_of_nonneg_right ?_ (phi_pos _).le
            refine (mul_le_mul_of_nonneg_right a (exp_pos _).le).trans_eq ?_
            rw [mul_assoc, ← exp_add]
            congr 2
            ring)
        (integrable_const 0) (fun _ => le_rfl) (by
            intro u d hd
            exact mul_nonpos_of_nonpos_of_nonneg (by linarith [hd.1]) (exp_pos _).le)
    simpa using h

/-- Exponential moments of the source above T, by integration by parts. -/
private theorem mgf {T r : ℝ} (hr : 0 ≤ r) (gap : 25*r < T) :
        Integrable (fun u => exp (r*(u-T))) (law T) ∧
        (∫ u, exp (r*(u-T)) ∂law T) ≤ T/(T-25*r) := by
    let f (u : ℝ) := exp (r*(u-T))
    have m : Moderate f := by
        have h := Lateral.Distant.Charge.exponential (-r*T) r
        simpa only [show ∀ u, -r*T+r*u = r*(u-T) from fun u => by ring] using h
    have i := moderate T m
    refine ⟨i, ?_⟩
    have d (u : ℝ) : HasDerivAt (fun u => f u-1) (r*f u) u := by
        apply (((((hasDerivAt_id' u).sub_const T).const_mul r).exp).sub_const 1).congr_deriv
        unfold f
        ring
    have b := m.sub (moderate_const 1)
    have w := ibp b ((moderate_const r).mul m) d (T := T) (by simp [f])
    have v := integral_mono_ae ((moderate T b).const_mul T) (moderate T (moderate_id.mul b))
        ((above T).mono fun u hu => mul_le_mul_of_nonneg_right hu.le
            (sub_nonneg.mpr (one_le_exp_iff.mpr (mul_nonneg hr (sub_nonneg.mpr hu.le)))))
    rw [integral_const_mul, integral_sub i (integrable_const _), Moments.constant] at v
    rw [integral_const_mul] at w
    change (∫ u, f u ∂law T) ≤ _
    rw [le_div_iff₀ (sub_pos.mpr gap)]
    linarith only [v, w]

/-- Regular displacements are at most one thirteenth of the source excess.
The second alternative is estimated separately by the function f. -/
private theorem upper {T x z e D H : ℝ} (W : wideTest T x z e) (ht : 0 ≤ x+e)
        (hd : D ≤ 0.977) (hy : D ≤ 0.977+0.055*(x+z)) (hT : 0 < T)
        (hp : 0 < H) (gap : H ≤ 0.26*T-(x+z))
        {f : ℝ → ℝ} (fi : Integrable f (law T)) (fn : ∀ u, 0 ≤ f u)
        (rare : ∀ u d, 0 ≤ d → 3.96 < u-mean T → 0.48*(d-0.055) < u-mean T →
            d*R (x+z) d ≤ f u) :
        D*(x+e) ≤ 0.74/H + ∫ u, f u ∂law T := by
    obtain ⟨i, b⟩ := mgf (T := T) (r := 0.02*T) (by linarith) (by linarith)
    have b2 : (∫ u, exp (0.02*T*(u-T)) ∂law T) ≤ 2 :=
        b.trans ((div_le_iff₀ (by linarith)).2 (by linarith))
    have a := i.const_mul (0.37/H)
    have h := signed (s := 1) W (by linarith) hd hy (k := 0) le_rfl (by
        intro d h
        rw [zero_mul]
        exact mul_nonpos_of_nonneg_of_nonpos (phi_pos _).le
            (mul_nonpos_of_nonpos_of_nonneg (by linarith) (exp_pos _).le))
        (a.add fi) (fun u => add_nonneg (by positivity) (fn u)) (by
            rintro u d ⟨hd, h | ⟨h, l⟩⟩
            · rw [one_mul]
              refine le_add_of_le_of_nonneg ?_ (fn u)
              have de : d ≤ exp (H*d-1)/H := by
                  rw [le_div_iff₀ hp]
                  linarith [add_one_le_exp (H*d-1)]
              have rn : 0 ≤ R (x+z) d := (exp_pos _).le
              refine (mul_le_mul_of_nonneg_right de rn).trans ?_
              dsimp only
              rw [R, div_mul_eq_mul_div, div_mul_eq_mul_div, ← exp_add]
              apply div_le_div_of_nonneg_right _ hp.le
              have he : exp (-1) ≤ 0.37 := by exp_bound
              refine le_trans ?_ (mul_le_mul_of_nonneg_right he (exp_pos _).le)
              rw [← exp_add, exp_le_exp]
              nlinarith only [sq_nonneg d, mul_le_mul_of_nonneg_right gap hd,
                  mul_le_mul_of_nonneg_left h hT.le]
            · rw [one_mul]
              exact le_add_of_nonneg_of_le (by positivity) (rare u d hd h l))
    simp only [one_mul, zero_add, Pi.add_apply, integral_add a fi, integral_const_mul] at h
    refine h.trans (add_le_add_right ?_ _)
    exact (mul_le_mul_of_nonneg_left b2 (by positivity : 0 ≤ 0.37/H)).trans_eq (by ring)

/-- Keeping the square in the survival estimate matters at the first few
segments. The mean displacement supplies 0.96 more in the exponent. -/
private theorem later {T : ℝ} (hT : 39 ≤ T) :
        (law T).real (Ioi (mean T + 3.96)) ≤ exp (-1.26-0.1584*T) := by
    have p : 0 < T := by linarith
    have j : mean T - T ≤ 25/39 := (mean_le p).trans (by gcongr)
    have n : 0 ≤ raw T := integral_nonneg fun _ => sq_nonneg _
    have m : 24 ≤ T*(mean T-T) := by
        linarith only [Excess.moment_bound T, Excess.moment T, mul_le_mul_of_nonneg_right hT n, j]
    have l := mean_ge T
    rw [show mean T + 3.96 = T + (mean T-T+3.96) by ring]
    refine (survival_le (by linarith) T).trans (exp_le_exp.mpr ?_)
    nlinarith only [m, l, sq_nonneg (mean T-T)]

private theorem bounded {T x z e D H Y A : ℝ} (W : wideTest T x z e) (ht : 0 ≤ x+e)
        (hd : D ≤ 0.977) (hy : D ≤ 0.977+0.055*(x+z)) (hT : 39 ≤ T)
        (hp : 0 < H) (gap : H ≤ 0.26*T-(x+z)) (ha : A ≤ T)
        (hY : 0 ≤ Y) (h : x+z ≤ Y) :
        D*(x+e) ≤ 0.74/H + (Y+1)*exp (Y^2/2-1.26-0.1584*A) := by
    let c := (Y+1)*exp (Y^2/2)
    have cp : 0 ≤ c := by unfold c; positivity
    let B := Ioi (mean T + 3.96)
    have i := (integrable_const (μ := law T) c).indicator (s := B) measurableSet_Ioi
    have n (u : ℝ) : 0 ≤ B.indicator (fun _ => c) u := indicator_nonneg (fun _ _ => cp) u
    refine (upper W ht hd hy (by linarith) hp gap i n ?_).trans (add_le_add_left ?_ _)
    · intro u d hd' hu _
      rw [indicator_of_mem (show u ∈ B from mem_Ioi.mpr (by linarith))]
      have b : d ≤ (Y+1) * exp ((d-Y)^2/2) := by
          have p := one_le_exp_iff.mpr (show 0 ≤ (d-Y)^2/2 by positivity)
          nlinarith only [sq_nonneg (d-Y-1), add_one_le_exp ((d-Y)^2/2),
              mul_le_mul_of_nonneg_left p hY]
      refine (mul_le_mul_of_nonneg_right b (show 0 ≤ R (x+z) d from (exp_pos _).le)).trans ?_
      unfold R c
      rw [mul_assoc, ← exp_add]
      apply mul_le_mul_of_nonneg_left _ (by linarith)
      exact exp_le_exp.mpr (by nlinarith [mul_le_mul_of_nonneg_right h hd'])
    · unfold B
      rw [integral_indicator measurableSet_Ioi, setIntegral_const, smul_eq_mul, mul_comm]
      refine (mul_le_mul_of_nonneg_left (later hT) cp).trans ?_
      unfold c
      rw [mul_assoc, ← exp_add]
      exact mul_le_mul_of_nonneg_left (exp_le_exp.mpr (by linarith)) (by linarith)

/-- For large x the exceptional alternative is priced with a steeper
exponential moment. Its fixed entrance cost absorbs the factor T*d. -/
private theorem large {T x z e : ℝ} (W : wideTest T x z e)
        (hx : 15 ≤ x) (span : x ≤ 0.012*T+0.875) (hz : 3*|z| ≤ x) :
        |x+e| * x ≤ 0.06 := by
    have hT : 1177 ≤ T := by linarith
    have p : 0 < T := by linarith
    have l : 2*x ≤ 3*(x+z) := by linarith [neg_le_abs z]
    have h : x+z ≤ 0.017*T := by linarith [le_abs_self z]
    rcases le_total 0 (x+e) with ht | ht
    · rw [abs_of_nonneg ht]
      obtain ⟨i, b⟩ := mgf (T := T) (r := 0.0395*T) (by linarith) (by linarith)
      have b' : (∫ u, exp (0.0395*T*(u-T)) ∂law T) ≤ 80 :=
          b.trans ((div_le_iff₀ (by linarith)).2 (by linarith))
      have a := upper (D := 0.97) W ht (by norm_num) (by linarith) p
          (H := 0.24*T) (by positivity) (by linarith)
          (i.const_mul (0.001/T)) (fun _ => by positivity) (by
              intro u d hd hu hd'
              rw [div_mul_eq_mul_div, le_div_iff₀ p]
              have v : d*T ≤ 10000*exp (0.0001*T*d) := by
                  linarith [add_one_le_exp (0.0001*T*d)]
              rw [mul_right_comm, R]
              refine (mul_le_mul_of_nonneg_right v (exp_pos _).le).trans ?_
              have c : 10000*exp (-16.5) ≤ 0.001 := by
                  have : exp (-16.5) ≤ 0.0000001 := by exp_bound
                  linarith
              refine le_trans ?_ (mul_le_mul_of_nonneg_right c (exp_pos _).le)
              rw [mul_assoc (10000:ℝ), mul_assoc (10000:ℝ), ← exp_add, ← exp_add]
              apply mul_le_mul_of_nonneg_left _ (by norm_num)
              apply exp_le_exp.mpr
              have g := mean_ge T
              linarith only [sq_nonneg d, mul_le_mul_of_nonneg_right h hd,
                  mul_le_mul_of_nonneg_left (show 0.48*(d-0.055) ≤ u-T by linarith) p.le,
                  mul_le_mul_of_nonneg_left (show 3.96 ≤ u-T by linarith) p.le, hT])
      rw [integral_const_mul] at a
      have a' := a.trans (add_le_add_left
          (mul_le_mul_of_nonneg_left b' (show 0 ≤ 0.001/T by positivity)) _)
      have r : 0.97*(x+e) ≤ 3.2/T := by
          refine a'.trans ?_
          field_simp
          norm_num
      rw [le_div_iff₀ p] at r
      nlinarith only [r, mul_le_mul_of_nonneg_left
          (show x ≤ 0.013*T by linarith) ht]
    · rw [abs_of_nonpos ht]
      have a := lower W ht (by linarith)
      have v : x ≤ exp (4*x) := by linarith [add_one_le_exp (4*x)]
      have b := mul_le_mul a v (by linarith) (by positivity)
      rw [mul_assoc (6:ℝ), ← exp_add] at b
      have c : exp (-10.8) ≤ 0.001 := by exp_bound
      have d := (exp_le_exp.mpr (show -6*(x+z+1.8)+4*x ≤ -10.8 by linarith)).trans c
      linarith only [b, d]

private noncomputable def loss (x z t : ℝ) :=
    (2*z+(z^2-1)*x)*t - (z^2-1)*t^2/2

private noncomputable def far (z : ℝ) :=
    4000*exp 7.5 * ((Ioi (5:ℝ)).indicator (fun z => exp (-4*z)) z +
        (Iic (-5:ℝ)).indicator (fun z => exp (4*z)) z)

private theorem far_nonneg (z : ℝ) : 0 ≤ far z :=
    mul_nonneg (by positivity) (add_nonneg (indicator_nonneg (fun _ _ => (exp_pos _).le) z)
        (indicator_nonneg (fun _ _ => (exp_pos _).le) z))

private theorem far_acc : Accounts volume far (2000*exp (-12.5)) := by
    have i : Integrable ((Ioi (5:ℝ)).indicator (fun z => exp (-4*z))) :=
        (integrable_indicator_iff measurableSet_Ioi).mpr (integrableOn_exp_mul_Ioi (by norm_num) _)
    have j : Integrable ((Iic (-5:ℝ)).indicator (fun z => exp (4*z))) :=
        (integrable_indicator_iff measurableSet_Iic).mpr (integrableOn_exp_mul_Iic (by norm_num) _)
    refine ⟨(i.add j).const_mul _, ?_⟩
    unfold far
    rw [integral_const_mul, integral_add i j, integral_indicator measurableSet_Ioi,
        integral_indicator measurableSet_Iic, integral_exp_mul_Ioi (by norm_num),
        integral_exp_mul_Iic (by norm_num), show (-12.5:ℝ) = 7.5 + -4*5 by norm_num,
        exp_add, show (4:ℝ)*(-5) = -4*5 by ring]
    ring

/-- Outside the core interval complete the square without any constraint on t.
At |z| ≥ 5, the fourth power costs at most 4/5 in the exponential slope. -/
private theorem far_le {z x : ℝ} (t : ℝ) (hz : z ∉ Ioc (-5:ℝ) 5)
        (p : 0 ≤ x) (hx : x ≤ 3*|z|) : 2*phi z*loss x z t ≤ far z := by
    have key : far z = 4000*exp (7.5-4*|z|) ∧ 5 ≤ |z| := by
        simp only [mem_Ioc, not_and_or, not_lt, not_le] at hz
        unfold far
        rw [sub_eq_add_neg, exp_add]
        rcases hz with h | h
        · rw [indicator_of_notMem (s := Ioi (5:ℝ)) (by simp; linarith),
              indicator_of_mem (s := Iic (-5:ℝ)) h, abs_of_neg (by linarith),
              mul_neg, neg_neg, zero_add, mul_assoc]
          exact ⟨rfl, by linarith⟩
        · rw [indicator_of_mem (s := Ioi (5:ℝ)) h,
              indicator_of_notMem (s := Iic (-5:ℝ)) (by simp; linarith),
              abs_of_pos (by linarith), neg_mul, add_zero, mul_assoc]
          exact ⟨rfl, by linarith⟩
    rw [key.1]
    set a := |z|
    have ha : 5 ≤ a := key.2
    have s : z^2 = a^2 := (sq_abs z).symm
    have cp : 2 ≤ z^2-1 := by nlinarith
    have b : |2*z+(z^2-1)*x| ≤ (z^2-1)*(4*a) := by
        refine (abs_add_le _ _).trans ?_
        rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2),
            abs_of_pos (by linarith : 0 < z^2-1), abs_of_nonneg p]
        nlinarith only [mul_le_mul_of_nonneg_left hx (show 0 ≤ z^2-1 by linarith),
            mul_le_mul_of_nonneg_right cp (abs_nonneg z)]
    have v : 2*loss x z t ≤ (z^2-1)*(4*a)^2 := by
        have sqB := pow_le_pow_left₀ (abs_nonneg _) b 2
        rw [sq_abs] at sqB
        apply le_of_mul_le_mul_left _ (show 0 < z^2-1 by linarith)
        unfold loss
        linarith only [sqB, sq_nonneg (2*z+(z^2-1)*x-(z^2-1)*t)]
    have d : a ≤ 5 * exp (a/5-1) := by linarith [add_one_le_exp (a/5-1)]
    have f : a^4 ≤ 625 * exp (4*(a/5-1)) := by
        have w := pow_le_pow_left₀ (by linarith : 0 ≤ a) d 4
        rw [mul_pow, ← exp_nat_mul] at w
        norm_num at w
        exact w
    calc 2*phi z*loss x z t = phi z * (2*loss x z t) := by ring
        _ ≤ phi z * (16*a^4) := by
            apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
            rw [s] at v
            nlinarith only [v, sq_nonneg a]
        _ ≤ 0.4 * exp (-(z^2/2)) * (16*(625 * exp (4*(a/5-1)))) := by
            rw [phi_exp z]
            have h : phi 0 ≤ 0.4 := by linarith [phi_zero_lt]
            have p0 := phi_pos 0
            gcongr
        _ = 4000*exp (-(z^2/2)+4*(a/5-1)) := by rw [exp_add]; ring
        _ ≤ 4000*exp (7.5-4*a) := by
            gcongr
            rw [s]
            nlinarith [sq_nonneg (a-5)]

private theorem base (x a : ℝ) :
        Accounts volume (fun z => phi z * (1.04 + 4*z*x + (z^2-1)*x^2 - a*(1+z^2)))
            (1.04-2*a) := by
    have m (n : ℕ) : Accounts volume (fun z => z^n * phi z) (gm n) :=
        ⟨integrable_pow_phi n, moment_eq n⟩
    have b := (((m 0).scale (1.04-x^2-a)).add ((m 1).scale (4*x))).add
        ((m 2).scale (x^2-a))
    norm_num [gm] at b
    convert b using 1
    · funext z
      ring
    · ring

/-- The minorant is independent of the choice of witness at each z. -/
private theorem finish {T x a v : ℝ} {f : ℝ → ℝ} (fi : Accounts volume f v)
        (budget : 0.008 < 1.04-2*a+v)
        (bound : ∀ z e, wideTest T x z e →
            2*phi z*loss x z (x+e) ≤ phi z*(a*(1+z^2)) - f z + far z) :
        PositiveTest (fun z u => ∃ e, wideTest T x z e ∧ u = expression z e - 2*0.48) := by
    let g (z : ℝ) := phi z*(1.04+4*z*x+(z^2-1)*x^2-a*(1+z^2)) + f z + -1*far z
    have acc := ((base x a).add fi).add (far_acc.scale (-1))
    have pos : 0 < ∫ z, g z := by
        rw [show (∫ z, g z) = _ from acc.total]
        have : exp (-12.5) ≤ 0.000004 := by exp_bound
        linarith
    let h (z : ℝ) := g z / phi z
    have hp : 0 < ∫ z, h z ∂noise := by
        rw [integral_gaussianReal_eq_integral_smul one_ne_zero]
        have eq : (fun z => gaussianPDFReal 0 1 z • h z) = g := by
            funext z
            exact mul_div_cancel₀ _ (phi_pos _).ne'
        rwa [eq]
    have hi : Integrable h noise := by
        by_contra q
        exact hp.ne' (integral_undef q)
    have le (z u : ℝ) (hu : ∃ e, wideTest T x z e ∧ u = expression z e - 2*0.48) :
            h z ≤ u := by
        obtain ⟨e, w, rfl⟩ := hu
        apply (div_le_iff₀ (phi_pos z)).mpr
        have k := bound z e w
        unfold loss at k
        unfold g expression
        linarith only [k]
    rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part hi, sub_pos] at hp
    have p := (ENNReal.toReal_lt_toReal hi.neg.lintegral_lt_top.ne hi.lintegral_lt_top.ne).mp hp
    exact lt_of_le_of_lt (lintegral_mono fun z => iSup_le fun u =>
        ENNReal.ofReal_le_ofReal (neg_le_neg (le z _ u.property)))
        (p.trans_le (lintegral_mono fun z => le_iInf fun u =>
            ENNReal.ofReal_le_ofReal (le z _ u.property)))

private theorem unbounded {T x : ℝ} (hx : 15 ≤ x) (span : x ≤ 0.012*T+0.875) :
        PositiveTest (fun z u => ∃ e, wideTest T x z e ∧ u = expression z e - 2*0.48) := by
    refine finish (a := 0.2) (f := 0) (v := 0) ⟨integrable_zero _ _ _, by simp⟩ (by norm_num) ?_
    intro z e w
    rw [Pi.zero_apply, sub_zero]
    rcases le_or_gt (3*|z|) x with h | h
    · have b := large w hx span h
      set t := x+e
      have ht : |t| ≤ 0.005 := by
          nlinarith only [b, mul_le_mul_of_nonneg_left hx (abs_nonneg t)]
      have p : |x*t| ≤ 0.06 := by
          rw [abs_mul, abs_of_pos (by linarith : 0 < x), mul_comm]
          exact b
      have k : |z^2-1| ≤ 1+z^2 := abs_le.mpr ⟨by nlinarith, by linarith⟩
      have l : |2*z| ≤ 1+z^2 := abs_le.mpr ⟨by nlinarith [sq_nonneg (z+1)],
          by nlinarith [sq_nonneg (z-1)]⟩
      have prod {u v U V : ℝ} (hu : |u| ≤ U) (hv : |v| ≤ V) : u*v ≤ U*V := by
          refine (le_abs_self _).trans ?_
          rw [abs_mul]
          exact mul_le_mul hu hv (abs_nonneg _) ((abs_nonneg _).trans hu)
      refine le_add_of_le_of_nonneg ?_ (far_nonneg z)
      rw [mul_comm (2:ℝ), mul_assoc]
      apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
      unfold loss
      have t2 := pow_le_pow_left₀ (abs_nonneg t) ht 2
      rw [sq_abs] at t2
      linarith only [prod l ht, prod k p, t2, sq_nonneg (z*t), sq_nonneg z]
    · have out : z ∉ Ioc (-5:ℝ) 5 := by
          intro a
          have := abs_le.mpr (show -5 ≤ z ∧ z ≤ 5 from ⟨a.1.le, a.2⟩)
          linarith
      exact le_add_of_nonneg_of_le (mul_nonneg (phi_pos _).le (by positivity))
          (far_le _ out (by linarith) h.le)

open SideCheck (val_zmul val_min val_max val_zero halfDn halfUp halfDn_le le_halfUp
    phi0_le PHI0)

/- The panel integral and one-sided quadratic bounds use the same fixed-point
convention as NearCurvature. Its local lemmas are private. -/

private def total (v : ℤ → ℤ) (i : ℤ) : ℕ → ℤ
    | 0 => 0
    | n+1 => total v i n + v (i+n)

/-- The cells are open on the left and closed on the right. -/
private theorem panels (v : ℤ → ℤ) (i : ℤ) (n : ℕ) {δ : ℝ} (hd : 0 < δ) :
        ∃ f : ℝ → ℝ, Accounts volume f (δ * val (total v i n)) ∧
        (∀ t, t ∉ Ioc (i*δ) ((i+n)*δ) → f t = 0) ∧
        ∀ t ∈ Ioc (i*δ) ((i+n)*δ), ∃ j : ℤ, t ∈ Ioc (j*δ) ((j+1)*δ) ∧
            i ≤ j ∧ j < i + n ∧ f t = val (v j) := by
    induction n with
    | zero =>
        refine ⟨0, ⟨integrable_zero _ _ _, by simp [total,val]⟩, by simp, ?_⟩
        simp
    | succ n ih =>
        obtain ⟨f, h, out, inside⟩ := ih
        let j := i + n
        let g := (Ioc ((j:ℝ)*δ) ((j+1)*δ)).indicator (fun _ => val (v j))
        have hj : (j:ℝ) = i+(n:ℝ) := by unfold j; push_cast; rfl
        have w : Accounts volume g (δ * val (v j)) := by
            constructor
            · exact (integrable_indicator_iff measurableSet_Ioc).mpr
                  (integrableOn_const measure_Ioc_lt_top.ne)
            · unfold g
              rw [integral_indicator measurableSet_Ioc,
                  setIntegral_const, smul_eq_mul, Real.volume_real_Ioc,
                  show ((j:ℝ)+1)*δ-j*δ = δ by ring, max_eq_left hd.le]
        refine ⟨fun t => f t + g t, ?_, ?_, ?_⟩
        · rw [total, val_add, mul_add]
          exact h.add w
        · intro t ht
          simp only [mem_Ioc, Nat.cast_succ] at ht
          have neg : t ∉ Ioc (i*δ) (((i:ℝ)+n)*δ) :=
              fun a => ht ⟨a.1, by linarith [a.2]⟩
          have neg' : t ∉ Ioc ((j:ℝ)*δ) ((j+1)*δ) := by
              rw [hj]
              intro a
              exact ht ⟨by nlinarith [a.1, Nat.cast_nonneg (α := ℝ) n], by linarith [a.2]⟩
          dsimp only [g]
          rw [out t neg, indicator_of_notMem neg', zero_add]
        · rintro t ⟨ht,hu⟩
          push_cast at hu
          by_cases h₁ : t ≤ j*δ
          · obtain ⟨k,hk,l,u,m⟩ := inside t ⟨ht, by rwa [← hj]⟩
            refine ⟨k,hk,l,by omega,?_⟩
            dsimp only [g]
            rw [indicator_of_notMem (s := Ioc ((j:ℝ)*δ) ((j+1)*δ)) (a := t)
                (fun a => h₁.not_gt a.1), add_zero, m]
          have tmem : t ∈ Ioc ((j:ℝ)*δ) ((j+1)*δ) :=
              ⟨lt_of_not_ge h₁, by rw [hj, add_assoc]; exact hu⟩
          refine ⟨j,tmem,by omega,by omega,?_⟩
          dsimp only [g]
          rw [out t (fun a => h₁ (by rw [hj]; exact a.2)), zero_add, indicator_of_mem tmem]

private theorem val_two (a : ℤ) : val (2*a) = 2*val a := by
    rw [val_zmul]
    norm_num

private structure Seg where
    xl : ℤ
    xr : ℤ
    u : ℤ
    lo : ℤ
    cnt : ℕ

/-- Upper bound of `B s - c s²/2` over `s ∈ [0, D]`. -/
private def lossUp (D B c : ℤ) : ℤ :=
    if 0 < c then
        if B ≤ 0 then 0
        else if mulUp c D ≤ B then max 0 (mulUp B D - halfDn (mulDn c (mulDn D D)))
        else divUp (mulUp B B) (2*c)
    else max 0 (mulUp B D - halfDn (mulDn c (mulUp D D)))

/-- Upper bound of `B s - c s²/2` over `s ≥ 0`, for `c > 0`. -/
private def vertexUp (B c : ℤ) : ℤ := if B ≤ 0 then 0 else divUp (mulUp B B) (2*c)

private theorem vertex_le {B c : ℤ} (hc : 0 < c) {s : ℝ} (hs : 0 ≤ s) :
        val B * s - val c * s^2/2 ≤ val (vertexUp B c) := by
    have cp := val_pos hc
    unfold vertexUp
    split_ifs with h
    · rw [val_zero]
      have := val_le h
      rw [val_zero] at this
      nlinarith [sq_nonneg s, mul_nonpos_of_nonpos_of_nonneg this hs]
    · have two : (0:ℤ) < 2*c := by omega
      have v := le_divUp (mulUp B B) two
      rw [val_two] at v
      have w : val B * val B ≤ val (mulUp B B) := le_mulUp B B
      have q : val B * s - val c * s^2/2 ≤ val B * val B / (2 * val c) := by
          rw [le_div_iff₀ (by positivity)]
          nlinarith [sq_nonneg (val B - val c * s)]
      exact q.trans ((div_le_div_of_nonneg_right w (by positivity)).trans v)

private theorem loss_le {D B c : ℤ} {s : ℝ} (hs : 0 ≤ s) (hD : s ≤ val D) :
        val B * s - val c * s^2/2 ≤ val (lossUp D B c) := by
    have d0 : 0 ≤ val D := hs.trans hD
    unfold lossUp
    split_ifs with h1 h2 h3
    · rw [val_zero]
      have b0 := val_le h2
      rw [val_zero] at b0
      have := val_pos h1
      nlinarith [sq_nonneg s, mul_nonpos_of_nonpos_of_nonneg b0 hs]
    · have cp := val_pos h1
      have m := (le_mulUp c D).trans (val_le h3)
      have q : 0 ≤ val B - val c*(val D + s)/2 := by
          nlinarith [mul_le_mul_of_nonneg_left hD cp.le]
      have a : val B * s - val c * s^2/2 ≤ val B * val D - val c * val D^2/2 := by
          nlinarith [mul_nonneg (sub_nonneg.mpr hD) q]
      have b := halfDn_le (mulDn c (mulDn D D))
      have e : val (mulDn c (mulDn D D)) ≤ val c * val D^2 := by
          refine (mulDn_le _ _).trans ?_
          rw [sq]
          exact mul_le_mul_of_nonneg_left (mulDn_le D D) cp.le
      rw [val_max, val_zero, val_sub]
      refine le_max_of_le_right ?_
      linarith [le_mulUp B D]
    · have := vertex_le (B := B) h1 hs
      unfold vertexUp at this
      rwa [if_neg h2] at this
    · have c0 : val c ≤ 0 := by
          have := val_le (not_lt.mp h1)
          rwa [val_zero] at this
      have a1 : val B*s - val c*s^2/2 ≤ s*(val B - val c*val D/2) := by
          nlinarith [mul_nonneg (neg_nonneg.mpr c0) (mul_nonneg hs (sub_nonneg.mpr hD))]
      have a2 : s*(val B - val c*val D/2) ≤ max 0 (val D*(val B - val c*val D/2)) := by
          rcases le_total 0 (val B - val c*val D/2) with q | q
          · exact le_max_of_le_right (mul_le_mul_of_nonneg_right hD q)
          · exact le_max_of_le_left (mul_nonpos_of_nonneg_of_nonpos hs q)
      have b := halfDn_le (mulDn c (mulUp D D))
      have e : val c * val (mulUp D D) ≤ val c * val D^2 := by
          rw [sq]
          exact mul_le_mul_of_nonpos_left (le_mulUp D D) c0
      have f := mulDn_le c (mulUp D D)
      refine (a1.trans a2).trans ?_
      rw [val_max, val_zero, val_sub]
      refine max_le_max le_rfl ?_
      nlinarith [le_mulUp B D]

private def zl (S : Seg) (i : ℤ) : ℤ := i * S.u
private def zr (S : Seg) (i : ℤ) : ℤ := (i+1) * S.u
private def msq (S : Seg) (i : ℤ) : ℤ :=
    if zl S i ≤ 0 ∧ 0 ≤ zr S i then 0
    else min (mulDn (zl S i) (zl S i)) (mulDn (zr S i) (zr S i))
private def cmin (S : Seg) (i : ℤ) : ℤ := msq S i - one
private def cmax (S : Seg) (i : ℤ) : ℤ :=
    max (mulUp (zl S i) (zl S i)) (mulUp (zr S i) (zr S i)) - one
private def bhi (S : Seg) (i : ℤ) : ℤ := 2*zr S i +
    max (max (mulUp (cmin S i) S.xl) (mulUp (cmin S i) S.xr))
        (max (mulUp (cmax S i) S.xl) (mulUp (cmax S i) S.xr))
private def blo (S : Seg) (i : ℤ) : ℤ := 2*zl S i +
    min (min (mulDn (cmin S i) S.xl) (mulDn (cmin S i) S.xr))
        (min (mulDn (cmax S i) S.xl) (mulDn (cmax S i) S.xr))
private def yl (S : Seg) (i : ℤ) : ℤ := S.xl + zl S i
private def yr (S : Seg) (i : ℤ) := max 0 (S.xr + zr S i)

/-- Round the lower bound on T down before using it in both exponents. -/
private def start (S : Seg) := max (39*one) ((1000*S.xl-875*one)/12)
private def gap (S : Seg) (i : ℤ) := 13*start S/50 - yr S i
private def denom (S : Seg) (i : ℤ) :=
    if 0 ≤ yl S i then 97*one/100 else 7*one/10
private def exponent (S : Seg) (i : ℤ) :=
    halfUp (mulUp (yr S i) (yr S i)) - (63*one/50 + 99*start S/625)
private def dr (S : Seg) (i : ℤ) :=
    divUp (divUp (-((-74*one)/100)) (gap S i) +
        mulUp (yr S i + one) (expUpN (exponent S i))) (denom S i)
private def dl (S : Seg) (i : ℤ) :=
    7 * expUpN (-(6*yl S i + 54*one/5))
private def left (S : Seg) (i : ℤ) :=
    if 0 ≤ 30*yl S i + 49*one then lossUp (dl S i) (-blo S i) (cmin S i)
    else vertexUp (-blo S i) (cmin S i)
private def worst (S : Seg) (i : ℤ) :=
    max 0 (max (lossUp (dr S i) (bhi S i) (cmin S i)) (left S i))
private def phiU (S : Seg) (i : ℤ) := mulUp PHI0 (expUpN (-(halfDn (msq S i))))
private def cell (S : Seg) (i : ℤ) := -mulUp (2*phiU S i) (worst S i)
private def good (S : Seg) (i : ℤ) : Bool :=
    decide (0 < gap S i) && (decide (0 ≤ 30*yl S i + 49*one) || decide (0 < cmin S i))

private theorem right_bound {S : Seg} {i : ℤ} {T x z e : ℝ}
        (hg : 0 < gap S i) (hT : 39 ≤ T) (span : x ≤ 0.012*T+0.875)
        (hx : x ∈ Icc (val S.xl) (val S.xr)) (h1 : 1 ≤ x) (hz : -5 ≤ z)
        (l : val (yl S i) ≤ x+z) (r : x+z ≤ val (yr S i))
        (w : wideTest T x z e) (ht : 0 ≤ x+e) : x+e ≤ val (dr S i) := by
    have A : val (start S) ≤ T := by
        rw [start, val_max, val_zmul, val_one]
        refine max_le (by norm_cast) ((val_ediv_le _ (by norm_num : (0:ℤ) < 12)).trans ?_)
        rw [val_sub, val_zmul, val_zmul, val_one]
        push_cast
        linarith [hx.1]
    have h : val (gap S i) ≤ 0.26*T-(x+z) := by
        have a := val_ediv_le (13*start S) (by norm_num : (0:ℤ) < 50)
        rw [val_zmul] at a
        push_cast at a
        rw [gap, val_sub]
        linarith
    have d : 0 < denom S i ∧ val (denom S i) ≤ 0.977 ∧
            val (denom S i) ≤ 0.977+0.055*(x+z) := by
        unfold denom
        split_ifs with a
        · have q := val_nonneg a
          norm_num [val, one]
          linarith
        · norm_num [val, one]
          linarith
    have p : 0 ≤ val (yr S i) := val_nonneg (le_max_left _ _)
    have u := bounded w ht d.2.1 d.2.2 hT (val_pos hg) h A p r
    have q : val (yr S i)^2/2-1.26-0.1584*val (start S) ≤ val (exponent S i) := by
        have b := val_ediv_le (99*start S) (by norm_num : (0:ℤ) < 625)
        rw [val_zmul] at b
        push_cast at b
        have c : val (63*one/50) ≤ 1.26 := by norm_num [val, one]
        rw [exponent, val_sub, val_add]
        linarith only [b, c, le_halfUp (mulUp (yr S i) (yr S i)), le_mulUp (yr S i) (yr S i)]
    refine le_trans ?_ (le_divUp _ d.1)
    rw [le_div_iff₀' (val_pos d.1), val_add]
    refine u.trans (add_le_add ?_ ?_)
    · refine le_trans ?_ (le_divUp _ hg)
      exact div_le_div_of_nonneg_right (by norm_num [val, one]) (val_pos hg).le
    · refine le_trans ?_ (le_mulUp _ _)
      rw [val_add, val_one]
      exact mul_le_mul_of_nonneg_left ((exp_le_exp.mpr q).trans (le_expUpN _)) (by linarith)

private theorem left_bound {S : Seg} {i : ℤ} {T x z e : ℝ}
        (h : 0 ≤ 30*yl S i + 49*one) (l : val (yl S i) ≤ x+z)
        (w : wideTest T x z e) (ht : x+e ≤ 0) : -(x+e) ≤ val (dl S i) := by
    have a := val_nonneg h
    rw [val_add, val_zmul, val_zmul, val_one] at a
    push_cast at a
    have u := lower w ht (by linarith)
    have q : -6*(x+z+1.8) ≤ val (-(6*yl S i + 54*one/5)) := by
        rw [val_neg, val_add, val_zmul]
        push_cast
        linarith [show val (54*one/5) ≤ 10.8 by norm_num [val, one]]
    rw [dl, val_zmul]
    push_cast
    linarith only [u, (exp_le_exp.mpr q).trans (le_expUpN _), exp_pos (-6*(x+z+1.8))]

private theorem cell_le {S : Seg} {i : ℤ} (hg : good S i = true) {T x z e : ℝ}
        (hT : 39 ≤ T) (span : x ≤ 0.012*T+0.875) (h1 : 1 ≤ x)
        (hx : x ∈ Icc (val S.xl) (val S.xr)) (hz5 : -5 ≤ z)
        (hz : z ∈ Ioc ((i:ℝ) * val S.u) ((i+1) * val S.u)) (w : wideTest T x z e) :
        2*phi z*loss x z (x+e) ≤ -val (cell S i) := by
    simp only [good, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at hg
    have ZL : val (zl S i) = i * val S.u := val_zmul _ _
    have ZR : val (zr S i) = (i+1) * val S.u := by
        unfold zr
        rw [val_zmul, Int.cast_add, Int.cast_one]
    obtain ⟨z1, z2⟩ := hz
    rw [← ZL] at z1
    rw [← ZR] at z2
    have sq_lo : val (msq S i) ≤ z^2 := by
        unfold msq
        split_ifs with h
        · rw [val_zero]
          positivity
        · rw [val_min]
          rcases lt_or_ge 0 (zl S i) with p | p
          · have p' : 0 < val (zl S i) := val_pos p
            exact min_le_of_left_le ((mulDn_le _ _).trans (by nlinarith))
          · have q : zr S i < 0 := by
                by_contra q
                exact h ⟨p, not_lt.mp q⟩
            have q' : val (zr S i) < 0 := by
                have := val_lt q
                rwa [val_zero] at this
            exact min_le_of_right_le ((mulDn_le _ _).trans (by nlinarith))
    have sq_hi : z^2 ≤ val (max (mulUp (zl S i) (zl S i)) (mulUp (zr S i) (zr S i))) := by
        rw [val_max]
        rcases le_total 0 z with p | p
        · exact le_max_of_le_right
              ((by nlinarith : z^2 ≤ val (zr S i) * val (zr S i)).trans (le_mulUp _ _))
        · exact le_max_of_le_left
              ((by nlinarith : z^2 ≤ val (zl S i) * val (zl S i)).trans (le_mulUp _ _))
    have cminle : val (cmin S i) ≤ z^2-1 := by
        unfold cmin
        rw [val_sub, val_one]
        linarith
    have cmaxge : z^2-1 ≤ val (cmax S i) := by
        unfold cmax
        rw [val_sub, val_one]
        linarith
    have cx := mul_ge_corners ⟨cminle, cmaxge⟩ hx
    have Bhi : 2*z + (z^2-1)*x ≤ val (bhi S i) := by
        unfold bhi
        rw [val_add, val_two, val_max, val_max, val_max]
        have m := max_le_max
            (max_le_max (le_mulUp (cmin S i) S.xl) (le_mulUp (cmin S i) S.xr))
            (max_le_max (le_mulUp (cmax S i) S.xl) (le_mulUp (cmax S i) S.xr))
        linarith [cx.2]
    have Blo : val (blo S i) ≤ 2*z + (z^2-1)*x := by
        unfold blo
        rw [val_add, val_two, val_min, val_min, val_min]
        have m := min_le_min
            (min_le_min (mulDn_le (cmin S i) S.xl) (mulDn_le (cmin S i) S.xr))
            (min_le_min (mulDn_le (cmax S i) S.xl) (mulDn_le (cmax S i) S.xr))
        linarith [cx.1]
    have l : val (yl S i) ≤ x+z := by
        rw [yl, val_add]
        linarith [hx.1]
    have r : x+z ≤ val (yr S i) := by
        rw [yr, val_max, val_add]
        exact le_max_of_le_right (by linarith [hx.2])
    have u : loss x z (x+e) ≤ val (worst S i) := by
        rw [worst, val_max, val_max, val_zero]
        apply le_max_of_le_right
        unfold loss
        rcases le_total 0 (x+e) with ht | ht
        · have b := right_bound hg.1 hT span hx h1 hz5 l r w ht
          refine le_max_of_le_left (le_trans ?_ (loss_le ht b))
          linarith only [mul_le_mul_of_nonneg_right Bhi ht,
              mul_le_mul_of_nonneg_right cminle (sq_nonneg (x+e))]
        · have hs := neg_nonneg.mpr ht
          have b : (2*z+(z^2-1)*x)*(x+e) - (z^2-1)*(x+e)^2/2 ≤
                  val (-blo S i)*(-(x+e)) - val (cmin S i)*(-(x+e))^2/2 := by
              rw [val_neg]
              linarith only [mul_le_mul_of_nonneg_right Blo hs,
                  mul_le_mul_of_nonneg_right cminle (sq_nonneg (x+e))]
          refine le_max_of_le_right (b.trans ?_)
          unfold left
          split_ifs with hn
          · exact loss_le hs (left_bound hn l w ht)
          · exact vertex_le (hg.2.resolve_left hn) hs
    have P : phi z ≤ val (phiU S i) := by
        rw [phiU, phi_exp z]
        refine le_trans ?_ (le_mulUp _ _)
        refine mul_le_mul phi0_le ((exp_le_exp.mpr ?_).trans (le_expUpN _))
            (exp_pos _).le ((phi_pos _).le.trans phi0_le)
        rw [val_neg]
        linarith [halfDn_le (msq S i)]
    rw [cell, val_neg, neg_neg]
    refine le_trans ?_ (le_mulUp _ _)
    rw [val_two]
    have n : 0 ≤ val (worst S i) := val_nonneg (le_max_left _ _)
    exact (mul_le_mul_of_nonneg_left u (mul_nonneg (by norm_num) (phi_pos _).le)).trans
        (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left P (by norm_num)) n)

private def allGood (S : Seg) (i : ℤ) : ℕ → Bool
    | 0 => true
    | n+1 => allGood S i n && good S (i+n)

private theorem allGood_spec {S : Seg} {i : ℤ} {n : ℕ} (h : allGood S i n = true) :
        ∀ j, i ≤ j → j < i+n → good S j = true := by
    induction n with
    | zero =>
        intro j a b
        push_cast at b
        omega
    | succ n ih =>
        intro j a b
        simp only [allGood, Bool.and_eq_true] at h
        by_cases hj : j < i + n
        · exact ih h.1 j a hj
        · have : j = i + n := by
              push_cast at b
              omega
          rw [this]
          exact h.2

private def verified (S : Seg) : Bool :=
    decide (0 < S.u ∧ S.lo*S.u = -5*one ∧ (S.lo+S.cnt)*S.u = 5*one ∧
        -103*one*one ≤ 100*(S.u * total (cell S) S.lo S.cnt)) &&
    allGood S S.lo S.cnt

private theorem segment {S : Seg} (h : verified S = true) {T x : ℝ}
        (hT : 39 ≤ T) (span : x ≤ 0.012*T+0.875) (h1 : 1 ≤ x) (h2 : x < 15)
        (hx : x ∈ Icc (val S.xl) (val S.xr)) :
        PositiveTest (fun z u => ∃ e, wideTest T x z e ∧ u = expression z e - 2*0.48) := by
    simp only [verified, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨hu, lo, hi, b⟩, hg⟩ := h
    have l := congrArg val lo
    have r := congrArg val hi
    rw [val_zmul, val_zmul, val_one] at l r
    push_cast at l r
    simp only [mul_one] at l r
    obtain ⟨f, fi, out, inside⟩ := panels (cell S) S.lo S.cnt (val_pos hu)
    refine finish (a := 0) fi ?_ ?_
    · have t : -1.03 ≤ val S.u * val (total (cell S) S.lo S.cnt) := by
          have m : ((-103*one*one : ℤ) : ℝ) ≤
                  ((100*(S.u * total (cell S) S.lo S.cnt) : ℤ) : ℝ) := by exact_mod_cast b
          push_cast at m
          rw [one_eq] at m
          unfold val
          rw [div_mul_div_comm, le_div_iff₀ (by positivity)]
          linarith
      linarith
    · intro z e w
      simp only [zero_mul, mul_zero, zero_sub]
      by_cases hin : z ∈ Ioc ((S.lo:ℝ)*val S.u) ((S.lo+S.cnt)*val S.u)
      · obtain ⟨i, hz, lb, ub, eq⟩ := inside z hin
        rw [l, r] at hin
        rw [eq]
        exact le_add_of_le_of_nonneg
            (cell_le (allGood_spec hg i lb ub) hT span h1 hx hin.1.le hz w) (far_nonneg z)
      · rw [out z hin, neg_zero, zero_add]
        rw [l, r] at hin
        apply far_le _ hin (by linarith)
        by_contra! h
        have a := abs_lt.mp (show |z| < 5 by linarith)
        exact hin ⟨a.1, a.2.le⟩

/-- Each pair gives a right endpoint in units of 1/128 and the number of
noise panels per unit. Adjacent segments share their endpoint by construction. -/
private def cover (l : ℤ) : List (ℤ × ℕ) → Bool
    | [] => decide (l = 15*one)
    | (j,n) :: rest =>
        let r := j*(one/128)
        verified ⟨l, r, one/n, -5*n, 10*n⟩ && cover r rest

private theorem cover_sound {T x : ℝ} (hT : 39 ≤ T) (span : x ≤ 0.012*T+0.875)
        (h1 : 1 ≤ x) (h2 : x < 15) {l : ℤ} {rows : List (ℤ × ℕ)}
        (h : cover l rows = true) (hl : val l ≤ x) :
        PositiveTest (fun z u => ∃ e, wideTest T x z e ∧ u = expression z e - 2*0.48) := by
    induction rows generalizing l with
    | nil =>
        simp only [cover, decide_eq_true_eq] at h
        rw [h, val_zmul, val_one] at hl
        norm_num at hl
        linarith
    | cons row rest ih =>
        obtain ⟨j,n⟩ := row
        rw [cover, Bool.and_eq_true] at h
        rcases le_total x (val (j*(one/128))) with a | a
        · exact segment h.1 hT span h1 h2 ⟨hl, a⟩
        · exact ih h.2 a

private def rows : List (ℤ × ℕ) :=
    [(159,8), (171,16), (177,32), (185,16), (206,16), (246,8), (313,4),
     (399,2), (538,2), (741,2), (984,2), (1209,2), (1414,2), (1583,2),
     (1713,2), (1809,2), (1877,2), (1920,2)]

set_option maxRecDepth 20000 in
private theorem checked : cover one rows = true := by
    simp only [rows, cover, Bool.and_eq_true]
    repeat' apply And.intro
    all_goals decide +kernel

/-- The wide receiver test in the reciprocal coordinates of WideCells. -/
theorem wide : ∀ q ∈ Ioc (0:ℝ) (1/39), ∀ r ∈ Icc q (0.012+0.875*q),
        PositiveTest (fun z v => ∃ e, wideTest (1/q) (r/q) z e ∧
            v = expression z e - 2*0.48) := by
    intro q hq r hr
    have p := hq.1
    have hT : 39 ≤ 1/q := (le_div_iff₀ p).mpr (by linarith [hq.2])
    have h1 : 1 ≤ r/q := (le_div_iff₀ p).mpr (by linarith [hr.1])
    have span : r/q ≤ 0.012*(1/q)+0.875 := by
        rw [div_le_iff₀ p, add_mul, mul_assoc, div_mul_cancel₀ _ p.ne']
        linarith [hr.2]
    rcases lt_or_ge (r/q) 15 with h | h
    · exact cover_sound hT span h1 h checked (by rwa [val_one])
    · exact unbounded h span

end Witsenhausen.Anchor.Discharge.WideCurvature

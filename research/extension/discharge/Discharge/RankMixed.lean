import AnchorMixed
import AnchorIndividual
import Discharge.Fix
import Discharge.Phi

/-! Upper bounds for the mixed risk and velocity test.
On each rectangle of displacements and noises a tangent minorizes the
exponential tilt. The resulting quadratic is convex in displacement and
affine in noise for every fixed action. We interpolate four upper bounds
on its maximum, retaining the displacement parameter across the sum. -/

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal

namespace Witsenhausen.Anchor.Discharge.RankMixed

open Fix

noncomputable section

def envelope (j : Level) (a b d u m z : ℝ) :=
    ⨆ x : {x // j.allowedValue a b (d+z) x}, ENNReal.ofReal (quad d u m z x)

structure Domain (d u m : ℝ) : Prop where
    displacement : d ∈ Icc (0.6 : ℝ) 2
    weight : u ∈ Icc (0 : ℝ) 1
    multiplier : 0.875 ≤ m

variable {j : Level} {a b d u m z : ℝ}

/- The tails need no cap. The completed square is bounded by 5z², then
by likelihood ratios whose expectations are exactly one. -/

private theorem tail_coefficient (p : Domain d u m) (hz : 5 ≤ |z|) :
        1 ≤ u*z+1-u + m*tilt (-d) z := by
    rcases p with ⟨⟨dl, dr⟩, ⟨ul, ur⟩, hm⟩
    rcases le_or_gt 0 z with h|h
    · rw [abs_of_nonneg h] at hz
      nlinarith only [mul_nonneg ul (sub_nonneg.mpr (show 1 ≤ z by linarith)),
          mul_nonneg (show 0 ≤ m by linarith) (tilt_pos (-d) z).le]
    rw [abs_of_neg h] at hz
    have t : 2.4 + 0.6*(-z-5) ≤ -d*z - (-d)^2/2 := by
        nlinarith only [mul_nonneg (sub_nonneg.mpr dl)
            (show 0 ≤ -z - d/2 by linarith), dr]
    have ht : 10 * (0.6*(-z-5)+1) ≤ tilt (-d) z := by
        apply le_trans _ (exp_le_exp.mpr t)
        rw [exp_add]
        exact mul_le_mul (by exp_bound) (Real.add_one_le_exp _) (by linarith) (exp_pos _).le
    have hv := mul_le_mul_of_nonneg_left ht (show 0 ≤ m by linarith)
    nlinarith only [hv, mul_nonneg (sub_nonneg.mpr hm) (show 0 ≤ 0.6*(-z-5)+1 by linarith),
        mul_nonneg (sub_nonneg.mpr ur) (show 0 ≤ -z by linarith), hz, ur]

private theorem tail_square (p : Domain d u m) (hz : 5 ≤ |z|) (x : ℝ) :
        quad d u m z x ≤ 5*z^2 := by
    have h := tail_coefficient p hz
    let c := u*z+1-u
    have hc : |c| ≤ |z| := by
        obtain ⟨ul, ur⟩ := p.weight
        rw [show c = u*z+(1-u) by unfold c; ring]
        refine (abs_add_le _ _).trans ?_
        rw [abs_mul, abs_of_nonneg ul, abs_of_nonneg (sub_nonneg.mpr ur)]
        nlinarith only [mul_nonneg (sub_nonneg.mpr ur) (show 0 ≤ |z|-1 by linarith)]
    have hb : |u+c*d| ≤ 1 + |z| * 2 := by
        refine (abs_add_le _ _).trans ?_
        rw [abs_of_nonneg p.weight.1, abs_mul, abs_of_pos (show 0 < d from
            lt_of_lt_of_le (by norm_num) p.displacement.1)]
        exact add_le_add p.weight.2
            (mul_le_mul hc p.displacement.2 (by linarith [p.displacement.1]) (abs_nonneg _))
    calc
        quad d u m z x ≤ (u+c*d)^2 := by
            change 2*(u+c*d)*x - (c+m*tilt (-d) z)*x^2 ≤ _
            nlinarith only [sq_nonneg (x-(u+c*d)), mul_le_mul_of_nonneg_right
                (show 1 ≤ c + m*tilt (-d) z from h) (sq_nonneg x)]
        _ ≤ (1 + |z| * 2)^2 := by
            rw [← sq_abs (u+c*d)]
            exact pow_le_pow_left₀ (abs_nonneg _) hb 2
        _ ≤ 5*z^2 := by
            rw [← sq_abs z]
            nlinarith only [hz, sq_nonneg (|z|-5)]

private theorem exp_tail {x : ℝ} (hx : 5 ≤ x) :
        5*x^2 ≤ 0.0005 * exp (5*x-5^2/2) := by
    have lin : x ≤ 5 * exp (2.5*(x-5)) := by
        linarith [add_one_le_exp (2.5*(x-5))]
    have k : 125 ≤ 0.0005 * exp (12.5 : ℝ) := by
        have : 250000 ≤ exp (12.5 : ℝ) := by exp_bound
        linarith
    calc
        _ ≤ 5 * (5 * exp (2.5*(x-5)))^2 :=
            mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by linarith) lin 2) (by norm_num)
        _ = 125 * exp (5*(x-5)) := by
            rw [mul_pow, pow_two (exp _), ← exp_add, ← two_mul]
            rw [show (2 : ℝ) * (2.5 * (x-5)) = 5*(x-5) by ring]
            ring
        _ ≤ _ := by
            rw [show 5*x-5^2/2 = 12.5 + 5*(x-5) by ring, exp_add, ← mul_assoc]
            exact mul_le_mul_of_nonneg_right k (exp_pos _).le

private theorem tail_bound (j : Level) (a b : ℝ) (p : Domain d u m) :
        ∫⁻ z in (Ioc (-5 : ℝ) 5)ᶜ, envelope j a b d u m z ∂noise ≤
            ENNReal.ofReal 0.001 := by
    let f := fun z => 0.0005 * (tilt 5 z + tilt (-5) z)
    have i : Integrable f noise :=
        (((moderate_tilt 5).integrable _ _).add ((moderate_tilt (-5)).integrable _ _)).const_mul _
    have nn : ∀ z, 0 ≤ f z := fun z => mul_nonneg (by norm_num)
        (add_nonneg (tilt_pos _ _).le (tilt_pos _ _).le)
    have e : ∫ z, f z ∂noise = 0.001 := by
        unfold f
        rw [integral_const_mul, integral_add ((moderate_tilt _).integrable _ _)
            ((moderate_tilt _).integrable _ _), tilt_one, tilt_one]
        norm_num
    rw [← e, ofReal_integral_eq_lintegral_ofReal i (Filter.Eventually.of_forall nn)]
    refine le_trans ?_ (setLIntegral_le_lintegral (Ioc (-5 : ℝ) 5)ᶜ _)
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioc.compl] with z hz
    refine iSup_le fun x => ENNReal.ofReal_le_ofReal ?_
    rw [mem_compl_iff, mem_Ioc, not_and_or, not_lt, not_le] at hz
    have absz : 5 ≤ |z| := by
        cases hz <;> linarith [le_abs_self z,neg_le_abs z]
    apply (tail_square p absz x).trans
    rw [← sq_abs z]
    apply (exp_tail absz).trans
    unfold f tilt
    rcases le_total 0 z with h|h
    · rw [abs_of_nonneg h]
      exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (exp_pos _).le) (by norm_num)
    rw [abs_of_nonpos h, mul_neg, ← neg_mul, ← neg_sq (5 : ℝ)]
    exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (exp_pos _).le) (by norm_num)

/- Linear interpolation and the Gaussian weight of a segment. -/

def blend (t x y : ℝ) := (1-t)*x + t*y
def position (l r x : ℝ) := (x-l)/(r-l)

variable {t L R A B P Q : ℝ}

theorem blend_le (ht : t ∈ Icc (0 : ℝ) 1) (h : A ≤ P) (k : B ≤ Q) :
        blend t A B ≤ blend t P Q :=
    add_le_add (mul_le_mul_of_nonneg_left h (sub_nonneg.mpr ht.2))
        (mul_le_mul_of_nonneg_left k ht.1)

theorem blend_nonneg (ht : t ∈ Icc (0 : ℝ) 1) (hl : 0 ≤ A) (hr : 0 ≤ B) :
        0 ≤ blend t A B :=
    add_nonneg (mul_nonneg (sub_nonneg.mpr ht.2) hl) (mul_nonneg ht.1 hr)

theorem position_mem (h : L < R) (hz : z ∈ Icc L R) :
        position L R z ∈ Icc (0 : ℝ) 1 :=
    ⟨div_nonneg (sub_nonneg.mpr hz.1) (sub_nonneg.mpr h.le),
        (div_le_one (sub_pos.mpr h)).mpr (sub_le_sub_right hz.2 L)⟩

theorem reconstruct (h : L < R) (z : ℝ) : blend (position L R z) L R = z := by
    unfold blend position
    have := sub_pos.mpr h
    field_simp
    ring

private theorem density_chord (ht : t ∈ Icc (0 : ℝ) 1)
        (hl : 0.399 * exp ((R-L)^2/8 - L^2/2) ≤ P)
        (hr : 0.399 * exp ((R-L)^2/8 - R^2/2) ≤ Q) :
        phi (blend t L R) ≤ blend t P Q := by
    let X := (R-L)^2/8 - L^2/2
    let Y := (R-L)^2/8 - R^2/2
    have e : -(blend t L R ^ 2 / 2) ≤ blend t X Y := by
        unfold blend X Y
        nlinarith only [sq_nonneg ((t-1/2)*(R-L))]
    have cvx : exp (blend t X Y) ≤ blend t (exp X) (exp Y) := by
        simpa only [smul_eq_mul] using convexOn_exp.2 (mem_univ X) (mem_univ Y)
            (sub_nonneg.mpr ht.2) ht.1 (by ring)
    rw [phi_exp]
    refine (mul_le_mul (show phi 0 ≤ 0.399 by linarith [phi_zero_lt])
        ((exp_le_exp.mpr e).trans cvx) (exp_pos _).le (by norm_num)).trans ?_
    rw [show 0.399 * blend t (exp X) (exp Y) =
        blend t (0.399 * exp X) (0.399 * exp Y) by unfold blend; ring]
    exact blend_le ht hl hr

def area (L R P Q A B : ℝ) := (R-L)/6 * ((2*P+Q)*A + (P+2*Q)*B)

private theorem blend_integral (h : L < R) (P Q A B : ℝ) :
        (∫ z in L..R, blend (position L R z) P Q * blend (position L R z) A B) =
            area L R P Q A B := by
    let U := P*B + Q*A - 2*P*A
    let V := (Q-P)*(B-A)
    let F := fun z => P*A*(z-L) + U/(2*(R-L))*(z-L)^2 + V/(3*(R-L)^2)*(z-L)^3
    have pos := sub_pos.mpr h
    have d (z : ℝ) (_ : z ∈ uIcc L R) : HasDerivAt F
            (blend (position L R z) P Q * blend (position L R z) A B) z := by
        have k := (hasDerivAt_id' z).sub_const L
        have f := (k.const_mul (P*A)).add ((k.pow 2).const_mul (U/(2*(R-L))))
        apply (f.add ((k.pow 3).const_mul (V/(3*(R-L)^2)))).congr_deriv
        norm_num [U, V, blend, position]
        field_simp
        ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt d (Continuous.intervalIntegrable
        (by unfold blend position; fun_prop) _ _)]
    unfold F U V area
    field_simp
    ring

theorem segment_bound (h : L < R)
        (pl : 0.399 * exp ((R-L)^2/8 - L^2/2) ≤ P)
        (pr : 0.399 * exp ((R-L)^2/8 - R^2/2) ≤ Q)
        (hl : 0 ≤ A) (hr : 0 ≤ B) {f : ℝ → ℝ≥0∞}
        (hf : ∀ z ∈ Ioc L R, f z ≤ ENNReal.ofReal (blend (position L R z) A B)) :
        ∫⁻ z in Ioc L R, f z ∂noise ≤ ENNReal.ofReal (area L R P Q A B) := by
    let g := fun z => blend (position L R z) A B
    let w := fun z => blend (position L R z) P Q
    have cg : Continuous g := by unfold g blend position; fun_prop
    have cw : Continuous w := by unfold w blend position; fun_prop
    have nn (z) (hz : z ∈ Ioc L R) : 0 ≤ g z :=
        blend_nonneg (position_mem h (Ioc_subset_Icc_self hz)) hl hr
    have e : ∫ z in Ioc L R, g z ∂noise = ∫ z in Ioc L R, phi z * g z := by
        rw [← integral_indicator measurableSet_Ioc, noise,
            integral_gaussianReal_eq_integral_smul one_ne_zero,
            ← integral_indicator measurableSet_Ioc]
        exact integral_congr_ae (.of_forall fun z => by
            by_cases hz : z ∈ Ioc L R <;> simp [hz, phi])
    refine le_trans (b := ∫⁻ z in Ioc L R, ENNReal.ofReal (g z) ∂noise) ?_ ?_
    · apply lintegral_mono_ae
      filter_upwards [ae_restrict_mem measurableSet_Ioc] with z hz using hf z hz
    rw [← ofReal_integral_eq_lintegral_ofReal (cg.integrableOn_Icc.mono_set Ioc_subset_Icc_self)
        ((ae_restrict_iff' measurableSet_Ioc).mpr (.of_forall nn)), e,
        ← blend_integral h, intervalIntegral.integral_of_le h.le]
    apply ENNReal.ofReal_le_ofReal
    have cp : Continuous phi := by rw [funext phi_exp]; fun_prop
    refine setIntegral_mono_on ((cp.mul cg).integrableOn_Icc.mono_set Ioc_subset_Icc_self)
        ((cw.mul cg).integrableOn_Icc.mono_set Ioc_subset_Icc_self) measurableSet_Ioc ?_
    intro z hz
    have hm := density_chord (position_mem h (Ioc_subset_Icc_self hz)) pl pr
    rw [reconstruct h] at hm
    exact mul_le_mul_of_nonneg_right hm (nn z hz)

/- On a rectangle we use a common tangent of the exponential. No
assumption about the sign of the resulting affine factor is needed. -/

def tangent (s E d z : ℝ) := E * (1 + (-d*z - d^2/2) - s)

private theorem tangent_le {s E : ℝ} (he : 0 ≤ E) (h : E ≤ exp s) (d z : ℝ) :
        tangent s E d z ≤ tilt (-d) z := by
    let v := -d*z-d^2/2-s
    have k := mul_le_mul_of_nonneg_left (add_one_le_exp v) he
    unfold tilt
    rw [neg_sq, show -d*z-d^2/2 = s+v by unfold v; ring, exp_add]
    apply le_trans _ (mul_le_mul_of_nonneg_right h (exp_pos v).le)
    unfold tangent
    convert k using 1
    unfold v
    ring

def plane (u m s E d z x : ℝ) :=
    let c := u*z+1-u
    2*(u+c*d)*x - (c+m*tangent s E d z)*x^2

private theorem interpolate {s E l r x h k : ℝ} (hm : 0 ≤ m)
        (he : 0 ≤ E) (hs : E ≤ exp s)
        (ht : t ∈ Icc (0 : ℝ) 1) (v u : ℝ) :
        quad (blend t l r) u m (blend v h k) x ≤
            blend v (blend t (plane u m s E l h x) (plane u m s E r h x))
                (blend t (plane u m s E l k x) (plane u m s E r k x)) := by
    let p := plane u m s E
    calc
        _ ≤ p (blend t l r) (blend v h k) x := by
            unfold quad p plane
            dsimp only
            gcongr
            exact tangent_le he hs _ _
        _ ≤ blend t (p l (blend v h k) x) (p r (blend v h k) x) := by
            generalize blend v h k = y
            have a : 0 ≤ 1 - t := sub_nonneg.mpr ht.2
            have b := ht.1
            have e : 0 ≤ m*E*x^2*t*(1-t)*(r-l)^2/2 := by positivity
            unfold p plane tangent blend
            linarith only [e]
        _ = _ := by
            unfold p plane tangent blend
            ring

/-- An absent cap means that we optimize over all real x. -/
def respects (x : ℝ) : Option ℕ → Prop
    | none => True
    | some n => x ≤ (n : ℝ) / 2048

def certified (j : Level) (a b y : ℝ) : Option ℕ → Prop
    | none => True
    | some n => j.ceiling a b y ((n : ℝ) / 2048)

theorem respects_of_certified {y y' x : ℝ} {cap : Option ℕ}
        (h : certified j a b y' cap) (hy : y ≤ y') (hx : j.allowedValue a b y x) :
        respects x cap := by
    cases cap with
    | none => trivial
    | some n =>
        obtain ⟨hh,r,hr,t⟩ := h
        exact hx _ ⟨hh,r,hy.trans hr,t⟩

/-- Maximizing 2Bx − Dx² with an upper limit on x saves at least the
squared positive part of B − D h, divided by D, when the limit is h. -/
def gap (B D : ℝ) : Option ℕ → ℝ
    | none => 0
    | some n => max 0 (B - D*((n : ℝ)/2048))

private theorem cap_score {x D H : ℝ} {cap : Option ℕ} (hx : respects x cap)
        (hd : 0 < D) (h : B^2 - (gap B D cap)^2 ≤ D * H) : 2*B*x-D*x^2 ≤ H := by
    have g : gap B D cap ≤ |B-D*x| := by
        cases cap with
        | none => exact abs_nonneg _
        | some n =>
            refine max_le (abs_nonneg _) (le_trans ?_ (le_abs_self _))
            exact sub_le_sub_left (mul_le_mul_of_nonneg_left hx hd.le) _
    have g₀ : 0 ≤ gap B D cap := by
        cases cap <;> simp [gap]
    have e := pow_le_pow_left₀ g₀ g 2
    rw [sq_abs] at e
    apply (mul_le_mul_iff_right₀ hd).mp
    linarith only [e,h]

/- Exact dyadic arithmetic for a rectangle. The displacement, noise,
weight and multiplier use units of 1/256. A midpoint exponent then has
denominator 8·256² = 2^19. We keep 40 more bits for the exponential and
eight for multiplying it by m. Both coefficients of the action quadratic
therefore have a common denominator 2^67. -/

def point (x : ℤ) : ℝ := x / 256
def exponent (s : ℤ) : ℝ := s / 2^19
def coefficient (x : ℤ) : ℝ := x / 2^67

end

structure Span where
    l : ℤ
    r : ℤ
    u : ℤ
    m : ℤ

def Span.center (p : Span) (z w : ℤ) := -(p.l+p.r)*(2*(z+w)+(p.l+p.r))

def down (s : ℤ) := expDnN (s * 2^21)
def up (s : ℤ) := expUpN (s * 2^21)

structure Square where
    B : ℤ
    D : ℤ

def Span.corner (p : Span) (s d z : ℤ) : Square :=
    let c := p.u*z + (256-p.u)*256
    ⟨(p.u*256^2 + c*d)*(8*one),
        c*(8*256*one) + p.m*down s*(2^19-4*d*(2*z+d)-s)⟩

def Square.penalty (q : Square) : Option ℕ → ℤ
    | none => 0
    | some n => max 0 (q.B * 2048 - q.D * n)

/-- Undo the two 11-bit cap scales and the 67-bit quadratic scale,
then round upward to 40 fractional bits (67 + 22 − 40 = 49). -/
def Square.charge (q : Square) (cap : Option ℕ) : ℤ :=
    let num := (q.B*2048)^2 - (q.penalty cap)^2
    max 0 (-(-num / (2^49 * q.D)))

noncomputable section

private theorem down_nonneg (s : ℤ) : 0 ≤ val (down s) := by
    apply val_nonneg
    unfold down
    cases s*2^21 <;> simp [expDnN]

private theorem down_le (s : ℤ) : val (down s) ≤ exp (exponent s) := by
    refine (expDnN_le _).trans_eq ?_
    unfold val exponent
    push_cast
    congr 1
    ring

private theorem le_up (s : ℤ) : exp (exponent s) ≤ val (up s) := by
    refine le_trans (le_of_eq ?_) (le_expUpN _)
    unfold val exponent
    push_cast
    congr 1
    ring

private theorem coefficient_eq (p : Span) (s d z : ℤ) :
        let q := p.corner s d z
        let c := point p.u * point z + 1 - point p.u
        coefficient q.B = point p.u + c * point d ∧
        coefficient q.D = c + point p.m * tangent (exponent s) (val (down s))
            (point d) (point z) := by
    dsimp [Span.corner, coefficient, point, exponent, tangent, val, one]
    push_cast
    constructor <;> ring

private theorem penalty_eq (q : Square) (cap : Option ℕ) :
        gap (coefficient q.B) (coefficient q.D) cap = (q.penalty cap : ℝ)/2^78 := by
    cases cap with
    | none => simp [gap, Square.penalty]
    | some n =>
        simp only [gap, Square.penalty, coefficient]
        push_cast
        rw [← max_div_div_right (by positivity : (0 : ℝ) ≤ 2^78)]
        congr 1 <;> ring

private theorem charge_nonneg (q : Square) (c : Option ℕ) : 0 ≤ val (q.charge c) :=
    val_nonneg (le_max_left _ _)

private theorem charge_sound (q : Square) (cap : Option ℕ) (h : 0 < q.D) :
        coefficient q.B ^ 2 - gap (coefficient q.B) (coefficient q.D) cap ^ 2 ≤
            coefficient q.D * val (q.charge cap) := by
    let n := (q.B * 2048)^2 - (q.penalty cap)^2
    have hd : 0 < 2^49 * q.D := by positivity
    have e : (n : ℝ) / ((2^49 * q.D : ℤ) : ℝ) ≤ (q.charge cap : ℝ) :=
        (le_ediv_up n hd).trans (Int.cast_le.mpr (le_max_right _ _))
    rw [div_le_iff₀ (by exact_mod_cast hd)] at e
    unfold n at e
    push_cast at e
    rw [penalty_eq]
    unfold coefficient val
    linarith only [e]

theorem corner_bound (p : Span) (s d z : ℤ) {cap : Option ℕ}
        (h : 0 < (p.corner s d z).D) {x : ℝ} (hx : respects x cap) :
        plane (point p.u) (point p.m) (exponent s) (val (down s))
            (point d) (point z) x ≤ val ((p.corner s d z).charge cap) := by
    have hd : 0 < coefficient (p.corner s d z).D := by unfold coefficient; positivity
    have f := cap_score hx hd (charge_sound _ _ h)
    obtain ⟨he,hg⟩ := coefficient_eq p s d z
    rw [he,hg] at f
    exact f

end

/-- A cell contributes one charge for each displacement endpoint. An
invalid denominator makes the entire sum invalid. -/
structure Cost where
    ok : Bool
    l : ℤ
    r : ℤ

def Cost.add (a b : Cost) : Cost := ⟨a.ok && b.ok, a.l + b.l, a.r + b.r⟩

def massFactor (z w : ℤ) := up ((w-z)^2 - 4*z^2)

def cellArea (z w A B : ℤ) :=
    let p := massFactor z w
    let q := massFactor w z
    (w-z) * ((2*p + q)*A + (p + 2*q)*B)

def Span.cell (p : Span) (z w : ℤ) (c : Option ℕ) : Cost :=
    let s := p.center z w
    let a := p.corner s p.l z
    let b := p.corner s p.r z
    let e := p.corner s p.l w
    let f := p.corner s p.r w
    ⟨decide (0 < a.D ∧ 0 < b.D ∧ 0 < e.D ∧ 0 < f.D),
        cellArea z w (a.charge c) (e.charge c),
        cellArea z w (b.charge c) (f.charge c)⟩

def Span.sum (p : Span) (step : ℤ) (cap : ℤ → Option ℕ) : ℕ → ℤ → Cost
    | 0, _ => ⟨true, 0, 0⟩
    | n+1, z =>
        let w := z+step
        (p.cell z w (cap (p.r+w))).add (p.sum step cap n w)

noncomputable section

def densityLimit (z w : ℤ) := 0.399 * val (massFactor z w)
def amount (c : ℤ) := (c : ℝ) * 0.399 / (256*6*2^80)

private theorem density_le (z w : ℤ) :
        0.399 * exp ((point w-point z)^2/8 - (point z)^2/2) ≤ densityLimit z w := by
    have eq : (point w-point z)^2/8 - (point z)^2/2 = exponent ((w-z)^2-4*z^2) := by
        unfold point exponent
        push_cast
        ring
    rw [eq]
    exact mul_le_mul_of_nonneg_left (le_up _) (by norm_num)

private theorem density_nonneg (z w : ℤ) : 0 ≤ densityLimit z w :=
    le_trans (by positivity) (density_le z w)

private theorem amount_area (z w A B : ℤ) :
        amount (cellArea z w A B) = area (point z) (point w)
            (densityLimit z w) (densityLimit w z) (val A) (val B) := by
    unfold amount cellArea area densityLimit point val
    push_cast
    ring

private theorem area_nonneg (h : L < R) (hp : 0 ≤ P) (hq : 0 ≤ Q)
        (hl : 0 ≤ A) (hr : 0 ≤ B) : 0 ≤ area L R P Q A B := by
    unfold area
    have := sub_pos.mpr h
    positivity

def Cost.atPoint (c : Cost) (t : ℝ) := blend t (amount c.l) (amount c.r)

theorem point_lt {x y : ℤ} (h : x < y) : point x < point y :=
    div_lt_div_of_pos_right (by exact_mod_cast h) (by norm_num)

theorem point_le {x y : ℤ} (h : x ≤ y) : point x ≤ point y :=
    div_le_div_of_nonneg_right (by exact_mod_cast h) (by norm_num)

private theorem cell_bound (p : Span) (hlr : p.l ≤ p.r) (hm : 0 ≤ point p.m)
        {z w : ℤ} (hz : z < w) (ht : t ∈ Icc (0 : ℝ) 1)
        {c : Option ℕ} (hc : certified j a b (point p.r + point w) c)
        (ok : (p.cell z w c).ok = true) :
        let d := blend t (point p.l) (point p.r)
        let M := (p.cell z w c).atPoint t
        0 ≤ M ∧ (∫⁻ y in Ioc (point z) (point w),
            envelope j a b d (point p.u) (point p.m) y ∂noise) ≤ ENNReal.ofReal M := by
    intro d M
    let s := p.center z w
    let G := fun i y => val ((p.corner s i y).charge c)
    let A := blend t (G p.l z) (G p.r z)
    let B := blend t (G p.l w) (G p.r w)
    have h := point_lt hz
    have ha : 0 ≤ A := blend_nonneg ht (charge_nonneg _ _) (charge_nonneg _ _)
    have hb : 0 ≤ B := blend_nonneg ht (charge_nonneg _ _) (charge_nonneg _ _)
    have e : M = area (point z) (point w) (densityLimit z w) (densityLimit w z) A B := by
        change blend t (amount (cellArea z w _ _)) (amount (cellArea z w _ _)) = _
        rw [amount_area, amount_area]
        unfold A B G s area blend
        ring
    rw [e]
    refine ⟨area_nonneg h (density_nonneg _ _) (density_nonneg _ _) ha hb,
        segment_bound h (density_le z w) ?_ ha hb ?_⟩
    · rw [← neg_sq (point w - point z), neg_sub]
      exact density_le w z
    intro y hy
    let v := position (point z) (point w) y
    have hv : v ∈ Icc (0 : ℝ) 1 := position_mem h (Ioc_subset_Icc_self hy)
    have hd : d ≤ point p.r := by
        have k := blend_le ht (point_le hlr) (le_refl (point p.r))
        unfold d blend
        unfold blend at k
        linarith only [k]
    have ev : blend v (point z) (point w) = y := reconstruct h y
    have valid : 0 < (p.corner s p.l z).D ∧ 0 < (p.corner s p.r z).D ∧
            0 < (p.corner s p.l w).D ∧ 0 < (p.corner s p.r w).D :=
        of_decide_eq_true ok
    rcases valid with ⟨a₀,b₀,e₀,f₀⟩
    refine iSup_le fun x => ENNReal.ofReal_le_ofReal ?_
    have hx := respects_of_certified hc (add_le_add hd hy.2) x.property
    have f := interpolate (l := point p.l) (r := point p.r) (x := x.val)
        (h := point z) (k := point w) hm (down_nonneg s) (down_le s) ht v (point p.u)
    rw [ev] at f
    exact f.trans (blend_le hv
        (blend_le ht (corner_bound _ _ _ _ a₀ hx) (corner_bound _ _ _ _ b₀ hx))
        (blend_le ht (corner_bound _ _ _ _ e₀ hx) (corner_bound _ _ _ _ f₀ hx)))

def Caps (j : Level) (a b : ℝ) (cap : ℤ → Option ℕ) :=
    ∀ y : ℤ, certified j a b (point y) (cap y)

theorem no_caps (j : Level) (a b : ℝ) : Caps j a b (fun _ => none) := fun _ => trivial

private theorem sum_bound (p : Span) (hlr : p.l ≤ p.r) (hm : 0 ≤ point p.m)
        {step : ℤ} (hs : 0 < step) (ht : t ∈ Icc (0 : ℝ) 1)
        {cap : ℤ → Option ℕ} (hc : Caps j a b cap) (n : ℕ) (z : ℤ)
        (ok : (p.sum step cap n z).ok = true) :
        let d := blend t (point p.l) (point p.r)
        let M := (p.sum step cap n z).atPoint t
        0 ≤ M ∧ (∫⁻ y in Ioc (point z) (point (z+n*step)),
            envelope j a b d (point p.u) (point p.m) y ∂noise) ≤ ENNReal.ofReal M := by
    induction n generalizing z with
    | zero =>
        simp [Span.sum, Cost.atPoint, amount, blend]
    | succ n ih =>
        have he : z + (↑(n+1 : ℕ) : ℤ)*step = z+step+n*step := by push_cast; ring
        rw [he]
        have h1 := point_lt (show z < z+step by omega)
        have h2 := point_le (show z+step ≤ z+step+n*step by
            exact le_add_of_nonneg_right (by positivity))
        have cd : certified j a b (point p.r + point (z+step)) (cap (p.r+(z+step))) := by
            rw [show point p.r + point (z+step) = point (p.r+(z+step)) by
                unfold point; push_cast; ring]
            exact hc _
        simp only [Span.sum, Cost.add, Bool.and_eq_true] at ok
        obtain ⟨mx,cx⟩ := cell_bound p hlr hm (by omega : z < z+step) ht cd ok.1
        obtain ⟨my,cy⟩ := ih (z+step) ok.2
        have cost (x y : Cost) : (x.add y).atPoint t = x.atPoint t + y.atPoint t := by
            dsimp only [Cost.atPoint, Cost.add, blend, amount]
            push_cast
            ring
        rw [Span.sum, cost, ← Ioc_union_Ioc_eq_Ioc h1.le h2]
        refine ⟨add_nonneg mx my, ?_⟩
        have dj : Disjoint (Ioc (point z) (point (z+step)))
                (Ioc (point (z+step)) (point (z+step+n*step))) :=
            disjoint_left.mpr fun _ x y => not_lt.mpr x.2 y.1
        rw [lintegral_union measurableSet_Ioc dj, ENNReal.ofReal_add mx my]
        exact add_le_add cx cy

end

/-- Risk is in hundredths. Length uses the same units as displacement.
After clearing 100·256³, subtract the worst interpolation error of the
quadratic target on the displacement interval. -/
def Span.budget (p : Span) (risk len d : ℤ) :=
    200*p.u*d*256 + 100*(256-p.u)*d^2 - 8*p.u*(len-d)*256 -
        (256-p.u)*(risk*256^2+4*d*(2*len-d)) - p.m*risk*256^2 -
        26*(256-p.u)*(p.r-p.l)^2

def Span.pays (p : Span) (risk len d cost : ℤ) : Prop :=
    cost*399*256^2 < 6*2^80*(10*p.budget risk len d - 256^3)

instance (p : Span) (risk len d cost : ℤ) : Decidable (p.pays risk len d cost) := by
    unfold Span.pays
    infer_instance

/-- Eighty intervals of length 1/8 cover (−5,5]. -/
def Span.test (p : Span) (cap : ℤ → Option ℕ) (risk len : ℤ) : Bool :=
    let c := p.sum 32 cap 80 (-1280)
    decide (154 ≤ p.l ∧ p.l < p.r ∧ p.r ≤ 512 ∧ 0 ≤ p.u ∧ p.u ≤ 256 ∧ 224 ≤ p.m ∧
        c.ok = true ∧ p.pays risk len p.l c.l ∧ p.pays risk len p.r c.r)

noncomputable section

def reserve (u m risk len d : ℝ) :=
    2*u*d + (1-u)*d^2 - (u*(0.08*(len-d)) +
        (1-u)*(risk + d*(2*len-d)/25) + m*risk)

private theorem pays_lt {p : Span} {risk len d c : ℤ} (h : p.pays risk len d c) :
        amount c + 0.001 + (1-point p.u)*0.26*(point p.r - point p.l)^2 <
            reserve (point p.u) (point p.m) (risk/100) (point len) (point d) := by
    unfold Span.pays Span.budget at h
    replace h := Int.cast_lt (R := ℝ) |>.mpr h
    push_cast at h
    unfold reserve point amount
    linarith only [h]

private theorem reserve_le {ρ σ r l : ℝ} (h : Domain d u m) (hr : ρ ≤ σ) (hl : r ≤ l) :
        reserve u m σ l d ≤ reserve u m ρ r d := by
    have hu := h.weight.1
    have hv := sub_nonneg.mpr h.weight.2
    have hd : 0 ≤ d := by linarith [h.displacement.1]
    have hm : 0 ≤ m := by linarith [h.multiplier]
    unfold reserve
    have hx := sub_nonneg.mpr hl
    have hy := sub_nonneg.mpr hr
    linarith only [mul_nonneg hu hx, mul_nonneg (mul_nonneg hv hd) hx,
        mul_nonneg hv hy, mul_nonneg hm hy]

private theorem interpolate_price {F G ρ r : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (hu : u ≤ 1)
        (hL : F + 0.001 + (1-u)*0.26*(R-L)^2 < reserve u m ρ r L)
        (hR : G + 0.001 + (1-u)*0.26*(R-L)^2 < reserve u m ρ r R) :
        blend t F G + 0.001 < reserve u m ρ r (blend t L R) := by
    have k : blend t F G + 0.001 + (1-u)*0.26*(R-L)^2 <
            blend t (reserve u m ρ r L) (reserve u m ρ r R) := by
        have hn := sub_nonneg.mpr ht.2
        unfold blend
        rcases ht.1.eq_or_lt with h|h
        · subst t
          simpa only [zero_mul, sub_zero, one_mul, add_zero] using hL
        linarith only [mul_le_mul_of_nonneg_left hL.le hn, mul_lt_mul_of_pos_left hR h]
    have e := mul_nonneg (sub_nonneg.mpr hu) (sq_nonneg ((1-2*t)*(R-L)))
    unfold blend reserve at *
    linarith only [k,e]

theorem excludes {p : Span} {cap : ℤ → Option ℕ} {risk len : ℤ} {r : ℝ}
        (ok : p.test cap risk len = true) (hc : Caps j a b cap)
        (hr : j.risk ≤ risk/100) (hl : r ≤ point len)
        (hd : d ∈ Icc (point p.l) (point p.r)) :
        j.Excludes a b d r := by
    let c := p.sum 32 cap 80 (-1280)
    dsimp only [Span.test] at ok
    obtain ⟨lo,ord,hi,ul,ur,hm,valc,ll,rr⟩ := of_decide_eq_true ok
    have dom : Domain d (point p.u) (point p.m) := by
        have l := point_le lo
        have h := point_le hi
        have v := point_le ul
        have w := point_le ur
        have k := point_le hm
        obtain ⟨dl,dr⟩ := hd
        unfold point at *
        constructor
        · constructor <;> linarith
        · constructor <;> linarith
        · linarith
    let t := position (point p.l) (point p.r) d
    have ht : t ∈ Icc (0 : ℝ) 1 := position_mem (point_lt ord) hd
    have e : blend t (point p.l) (point p.r) = d := reconstruct (point_lt ord) d
    have m₀ : 0 ≤ point p.m := by linarith [dom.multiplier]
    obtain ⟨c₀,body⟩ := sum_bound p ord.le m₀ (by norm_num : (0:ℤ) < 32)
        ht hc 80 (-1280) valc
    rw [e, show point (-1280) = -5 by norm_num [point],
        show point (-1280 + (↑(80 : ℕ) : ℤ)*32) = 5 by norm_num [point]] at body
    refine ⟨point p.u, point p.m, c.atPoint t + 0.001, dom.weight, m₀,
        add_nonneg c₀ (by norm_num), ?_, ?_⟩
    · change (∫⁻ z, envelope j a b d (point p.u) (point p.m) z ∂noise) ≤ _
      rw [← lintegral_add_compl _ (measurableSet_Ioc (a := (-5:ℝ)) (b := 5)),
          ENNReal.ofReal_add c₀ (by norm_num)]
      exact add_le_add body (tail_bound j a b dom)
    have f := interpolate_price ht dom.weight.2 (pays_lt ll) (pays_lt rr)
    rw [e] at f
    have amt : c.atPoint t + 0.001 < reserve (point p.u) (point p.m) j.risk r d :=
        f.trans_le (reserve_le dom hr hl)
    unfold reserve at amt
    linarith only [amt]

/- For the second exterior level the mixed test needs no posterior caps.
Use four displacement intervals and keep the same risk and length for all. -/

private theorem band₁ :
        Span.test ⟨224,288,256,672⟩ (fun _ => none) 18 1344 = true := by decide +kernel

private theorem band₂ :
        Span.test ⟨288,352,192,704⟩ (fun _ => none) 18 1344 = true := by decide +kernel

private theorem band₃ :
        Span.test ⟨352,416,128,640⟩ (fun _ => none) 18 1344 = true := by decide +kernel

private theorem band₄ :
        Span.test ⟨416,480,96,672⟩ (fun _ => none) 18 1344 = true := by decide +kernel

theorem second_first (a b c d : ℝ)
        (_ : a ∈ Icc Level.second.minimum Level.second.maximum)
        (_ : c-a ∈ Ioo Level.second.offset Level.second.top)
        (hr : b-c ∈ Ioo 0 Level.second.length) (hd : d ∈ Icc Level.second.height (15/8)) :
        Level.second.banned a b c d := by
    have hρ : Level.second.risk ≤ ((18 : ℤ) : ℝ)/100 := by norm_num [Level.second]
    have len : b-c ≤ point 1344 := hr.2.le.trans (by norm_num [point, Level.second])
    have lo : 7/8 ≤ d := hd.1
    have hi := hd.2
    have hc := no_caps Level.second a b
    left
    rcases le_total d (9/8) with h|h
    · apply excludes band₁ hc hρ len
      norm_num [point]
      exact ⟨lo,h⟩
    rcases le_total d (11/8) with k|k
    · apply excludes band₂ hc hρ len
      norm_num [point]
      exact ⟨h,k⟩
    rcases le_total d (13/8) with w|w
    · apply excludes band₃ hc hρ len
      norm_num [point]
      exact ⟨k,w⟩
    apply excludes band₄ hc hρ len
    norm_num [point]
    exact ⟨w,hi⟩

end

end Witsenhausen.Anchor.Discharge.RankMixed

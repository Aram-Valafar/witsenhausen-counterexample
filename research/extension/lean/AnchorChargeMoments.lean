import AnchorChargeKernel

/-! Noise moments for the three remote charges. The outer integral
uses an exact antiderivative at the displaced lower limit. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

variable {S : ℝ → Flux → Flux → Prop} {o : Order}
variable {W : Order → ℝ → ℝ → ℝ}

def tail5 (x : ℝ) := x^4+4*x^2+8

theorem above (t : ℝ) :
        (∫ x in Ioi t, phi x*x^5) = phi t*tail5 t := by
    have h : Moderate tail5 := by unfold tail5; fun_prop
    have k (x : ℝ) (_ : x ∈ Ici t) :
            HasDerivAt (fun y => -(phi y*tail5 y)) (phi x*x^5) x := by
        have m := hasDerivAt_id' x
        apply ((phi_deriv x).mul (((m.pow 4).add ((m.pow 2).const_mul 4)).add_const 8)).neg
            |>.congr_deriv
        simp only [Pi.add_apply,Pi.pow_apply]
        ring
    have j := (Budget.decay h).neg
    rw [neg_zero] at j
    rw [integral_Ioi_of_hasDerivAt_of_tendsto' k
        (Budget.normal_int ((moderate_pow 5).integrable 0 1)).integrableOn j,zero_sub,neg_neg]

theorem positive_fifth (p : 0 ≤ t) :
        Fee ((Ioi t).indicator (fun x => x^5)) (phi t*tail5 t) := by
    refine ⟨fun x => ?_,?_,?_⟩
    · by_cases e : t < x
      · simp only [indicator_of_mem (mem_Ioi.mpr e)]
        exact pow_nonneg (p.trans e.le) 5
      rw [indicator_of_notMem (show x ∉ Ioi t from e)]
    · exact ((moderate_pow 5).abs).majorant ((moderate_pow 5).measurable.indicator
          measurableSet_Ioi) (fun x => by simp only [indicator]; split <;> simp)
    rw [Budget.normal]
    simp only [← indicator_mul_right,integral_indicator measurableSet_Ioi]
    exact (above t).le

theorem absolute_fifth : (∫ x, |x|^5 ∂noise) ≤ 2^5 := by
    let g x := phi x*|x|^5
    have j : Integrable g volume := Budget.normal_int ((moderate_id.abs.pow 5).integrable 0 1)
    have h : (∫ x in Ioi (0:ℝ), g x) ≤ 8*0.4 := by
        have i : (∫ x in Ioi (0:ℝ), g x) = ∫ x in Ioi (0:ℝ), phi x*x^5 := by
            apply integral_congr_ae
            filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
            simp only [g,abs_of_pos (mem_Ioi.mp hx)]
        rw [i,above]
        norm_num [tail5]
        linarith only [phi_price]
    have a := integral_comp_neg_Ioi (0:ℝ) g
    simp only [neg_zero,show (fun x => g (-x)) = g by funext x; simp [g,phi_even]] at a
    rw [Budget.normal]
    change (∫ x, g x) ≤ _
    rw [← setIntegral_univ,← (show Iic (0:ℝ) ∪ Ioi 0 = univ from Iic_union_Ioi),setIntegral_union
        (disjoint_left.mpr fun x i r => (mem_Ioi.mp r).not_ge (mem_Iic.mp i))
        measurableSet_Ioi j.integrableOn j.integrableOn,← a]
    linarith only [h]

theorem absolute_one : (∫ x, |x| ∂noise) ≤ 0.8 := by
    have eq (x : ℝ) : |x| = 2*max x 0-x := by
        rcases le_total 0 x with h|h
        · rw [abs_of_nonneg h,max_eq_left h]
          ring
        rw [abs_of_nonpos h,max_eq_right h]
        ring
    simp only [eq]
    rw [integral_sub ((moderate_id.positivePart.integrable 0 1).const_mul 2)
        (moderate_id.integrable 0 1),integral_const_mul,integral_id_gaussianReal]
    have k := positive_noise
    unfold noise at k
    linarith only [k]

/-! Translate the fifth-moment estimate by completing the square.
The constant 2 bounds the L⁵ norm of the original Gaussian. -/

theorem convex_fifth (p : 0 ≤ d) (q : 0 ≤ x) :
        (d+x)^5 ≤ (d+2)^4*(d+x^5/16) := by
    have k : 0 < d+2 := by linarith
    have r := (convexOn_pow (𝕜 := ℝ) 5).2 (show (1:ℝ) ∈ Ici 0 by norm_num)
        (mem_Ici.mpr (div_nonneg q (by norm_num : (0:ℝ) ≤ 2)))
        (div_nonneg p k.le) (div_nonneg (show (0:ℝ) ≤ 2 by norm_num) k.le)
        (by rw [← add_div,div_self k.ne'])
    simp only [smul_eq_mul] at r
    field_simp at r
    linarith only [r]

theorem fifth (p : 0 ≤ d) : (∫ x, (d+|x|)^5 ∂noise) ≤ (d+2)^5 := by
    have i := ((moderate_const d).add moderate_id.abs).pow 5
    have j := (moderate_id.abs.pow 5).div_const 16
    have h := integral_mono (i.integrable 0 1)
        ((((moderate_const d).add j).integrable 0 1).const_mul ((d+2)^4))
        (fun x => convex_fifth p (abs_nonneg x))
    rw [integral_const_mul,integral_add (integrable_const d) (j.integrable 0 1),
        integral_div] at h
    simp only [integral_const,measureReal_univ_eq_one,one_smul] at h
    refine h.trans ?_
    rw [show (d+2)^5 = (d+2)^4*(d+2) by ring]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    have a := absolute_fifth
    unfold noise at a
    linarith only [a]

def wide (d p q v x : ℝ) := Real.exp (p+q*x)*(d+|v+x|)^5

theorem exponential (a b : ℝ) : Moderate (fun x => Real.exp (a+b*x)) := by
    have e := (moderate_const (Real.exp (a+b^2/2))).mul (moderate_tilt b)
    simp only [Anchor.tilt,← Real.exp_add,
        show ∀ y : ℝ, a+b^2/2+(b*y-b^2/2) = a+b*y from fun y => by ring] at e
    exact e

theorem wide_fee (h : 0 ≤ d) (p q v : ℝ) :
        Fee (wide d p q v) (Real.exp (p+q^2/2)*(d+|v+q|+2)^5) := by
    have m := ((moderate_const d).add ((moderate_const v).add moderate_id).abs).pow 5
    refine ⟨fun x => by unfold wide; positivity,(exponential p q).mul m,?_⟩
    have j (x : ℝ) : wide d p q v x =
            Real.exp (p+q^2/2)*((d+|v+x|)^5*Anchor.tilt q x) := by
        unfold wide Anchor.tilt
        rw [mul_comm _ (Real.exp (q*x-_)),← mul_assoc,← Real.exp_add]
        ring_nf
    simp only [j]
    have e := smooth_eq m.measurable q
    unfold smooth at e
    rw [integral_const_mul,e]
    refine mul_le_mul_of_nonneg_left ?_ (Real.exp_pos _).le
    refine le_trans ?_ (fifth (show 0 ≤ d+|v+q| by positivity))
    refine integral_mono (m.shift q) ((((moderate_const (d+|v+q|)).add
        moderate_id.abs).pow 5).integrable 0 1) fun x => ?_
    rw [← add_assoc v,add_assoc d]
    exact pow_le_pow_left₀ (by positivity) (add_le_add le_rfl (abs_add_le _ _)) _

/-! Global exponential majorants from a tangent and an integer power.
All comparisons at a finite endpoint reduce to rational arithmetic. -/

theorem decay {p q : ℝ} (n : ℕ) (i : 0 < a) (j : 0 ≤ b)
        (g : p*a+n*(b-a) ≤ q*a) :
        Real.exp p*b^n ≤ Real.exp q*a^n := by
    let z := (b-a)/a
    have u : b ≤ Real.exp z*a := by
        refine le_trans ?_ (mul_le_mul_of_nonneg_right (Real.add_one_le_exp z) i.le)
        rw [add_mul,one_mul,show z*a = b-a from div_mul_cancel₀ _ i.ne']
        linarith
    refine (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ j u n) (Real.exp_pos _).le).trans ?_
    rw [mul_pow,← mul_assoc,← Real.exp_nat_mul,← Real.exp_add]
    apply mul_le_mul_of_nonneg_right _ (pow_nonneg i.le _)
    apply Real.exp_le_exp.mpr
    unfold z
    rw [← mul_div_assoc,← le_sub_iff_add_le',div_le_iff₀ i]
    linarith only [g]

def denom (n : ℕ) (v : ℝ) := (2.718:ℝ)^n*(v/32+1)^32

theorem disc (n : ℕ) (p : 0 ≤ v) (e : x ≤ -((n:ℝ)+v)) :
        Real.exp x ≤ (denom n v)⁻¹ := by
    have a := pow_le_pow_left₀ (show (0:ℝ) ≤ 2.718 by norm_num)
        (show (2.718:ℝ) ≤ Real.exp 1 by linarith only [Real.exp_one_gt_d9]) n
    have b := pow_le_pow_left₀ (show 0 ≤ v/32+1 by positivity)
        (Real.add_one_le_exp _) 32
    rw [← Real.exp_nat_mul,mul_one] at a
    rw [← Real.exp_nat_mul,show ((32:ℕ):ℝ)*(v/32) = v by push_cast; ring] at b
    refine (Real.exp_le_exp.mpr e).trans ?_
    rw [Real.exp_neg]
    refine inv_anti₀ (by unfold denom; positivity) ?_
    rw [Real.exp_add]
    exact mul_le_mul a b (by positivity) (Real.exp_pos _).le

theorem tariff {p q : ℝ} (n : ℕ) (v : ℝ) (w : 0 ≤ v)
        (e : x ≤ -((n:ℝ)+v)) (h : 0 ≤ p) (g : p ≤ q*denom n v) :
        Real.exp x*p ≤ q := by
    refine (mul_le_mul_of_nonneg_right (disc n w e) h).trans ?_
    rw [inv_mul_le_iff₀ (by unfold denom; positivity : 0 < denom n v),mul_comm]
    exact g

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

variable {S : ℝ → Flux → Flux → Prop} {o : Order}
variable {W : Order → ℝ → ℝ → ℝ}

namespace Front

/-! The current-to-next addition uses the tilted zeroth moment,
absolute first moment and second moment of the original standard noise. -/

def poly (a b x : ℝ) : Order → ℝ
    | .risk => a
    | .force => |x| * a+2*b
    | .slope => (1+x^2)*a+4*|x| * b

def average (a b q : ℝ) : Order → ℝ
    | .risk => a
    | .force => (q+0.8)*a+2*b
    | .slope => (2+q^2)*a+4*(q+0.8)*b

theorem mean {q : ℝ} (h : 0 ≤ q) :
        (∫ x, |q+x| ∂noise) ≤ q+0.8 := by
    have e := integral_mono (moderate_id.abs.shift q)
        (((moderate_const q).add moderate_id.abs).integrable 0 1) (fun x =>
        (abs_add_le q x).trans (add_le_add (abs_of_nonneg h).le le_rfl))
    rw [integral_add (integrable_const _) (moderate_id.abs.integrable 0 1),
        integral_const,measureReal_univ_eq_one,one_smul] at e
    exact e.trans (add_le_add le_rfl absolute_one)

theorem quadratic (q : ℝ) : (∫ x, 1+(q+x)^2 ∂noise) = 2+q^2 := by
    have e (x : ℝ) : 1+(q+x)^2 = (1+q^2)+(2*q*x+x^2) := by ring
    simp only [e]
    have h := (moderate_id.integrable 0 1).const_mul (2*q)
    have j := moderate_id.sq.integrable 0 1
    have b : Integrable (fun x => 2*q*x+x^2) (gaussianReal 0 1) := h.add j
    rw [integral_add (integrable_const _) b,integral_add h j,integral_const,
        measureReal_univ_eq_one,one_smul,integral_const_mul,integral_id_gaussianReal]
    have k := noise_second
    unfold noise at k
    rw [k]
    ring

theorem integral (a₀ : 0 ≤ a) (b₀ : 0 ≤ b) (q : ℝ) (h : 0 ≤ q) (o : Order) :
        (∫ x, poly a b (q+x) o ∂noise) ≤ average a b q o := by
    have i := moderate_id.abs.shift q
    have j := ((moderate_const 1).add moderate_id.sq).shift q
    cases o
    · simp [poly,average]
    · simp only [poly,average]
      rw [integral_add (i.mul_const _) (integrable_const _),integral_mul_const,
          integral_const,measureReal_univ_eq_one,one_smul]
      exact add_le_add (mul_le_mul_of_nonneg_right (mean h) a₀) le_rfl
    simp only [poly,average]
    rw [integral_add (j.mul_const _) ((i.const_mul 4).mul_const b),
        integral_mul_const,integral_mul_const,integral_const_mul,quadratic]
    exact add_le_add le_rfl (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left (mean h) (by norm_num)) b₀)

theorem output (a₀ : 0 ≤ a) (b₀ : 0 ≤ b) {q : ℝ} (h : 0 ≤ q) (o : Order) :
        Fee (fun x => Anchor.tilt q x * poly a b x o) (average a b q o) := by
    have k : Moderate (fun x => poly a b x o) := by
        cases o <;> simp only [poly] <;> fun_prop
    refine ⟨fun x => mul_nonneg (Real.exp_pos _).le ?_,(moderate_tilt q).mul k,?_⟩
    · cases o <;> simp only [poly] <;> positivity
    simp_rw [mul_comm (Anchor.tilt q _)]
    exact (smooth_eq k.measurable q).trans_le (integral a₀ b₀ q h o)

def tilt (E v : ℝ) := 0.65*(-13.89-E^2/2+E*v)+(0.65*E)^2/2

def middle (E : ℝ) (o : Order) (v x : ℝ) :=
    Real.exp (tilt E v)*(Anchor.tilt (0.65*E) x*poly (39.73*E^3) (44.87*E^2) x o)

theorem middle_fee (e : 0 ≤ E) (o : Order) (v : ℝ) :
        Fee (middle E o v) (Real.exp (tilt E v)*average (39.73*E^3) (44.87*E^2) (0.65*E) o) :=
    (output (by positivity) (by positivity) (by positivity) o).mul (Real.exp_pos _).le

/-! Reduce the full half-line E ≥ 8.4 to its left endpoint.
Price the test force and its derivative on their separate ranges. -/

theorem cap (e : 8.4 ≤ E) (a : b ≤ 0.054) (k : v ≤ b*E) :
        tilt E v*8.4+5*(E-8.4) ≤ tilt 8.4 (b*8.4)*8.4 := by
    have d : 0 ≤ E := by linarith only [e]
    have r : 0 ≤ E^2-8.4^2 := sub_nonneg.mpr (pow_le_pow_left₀ (by norm_num) e 2)
    unfold tilt
    linarith only [e,mul_le_mul_of_nonneg_right k d,mul_le_mul_of_nonneg_right a r,
        sq_nonneg (E-8.4)]

theorem reduction (e : 8.4 ≤ E) (a : b ≤ 0.054) (k : v ≤ b*E) (o : Order) :
        Fee (middle E o v)
            (Real.exp (tilt 8.4 (b*8.4))*average (39.73*8.4^3) (44.87*8.4^2) (0.65*8.4) o) := by
    have l : 0 ≤ E := by linarith only [e]
    have h := cap e a k
    have p (n : ℕ) (r : (n:ℝ) ≤ 5) :
            Real.exp (tilt E v)*E^n ≤ Real.exp (tilt 8.4 (b*8.4))*8.4^n :=
        decay n (by norm_num) l (by
            linarith only [h,mul_le_mul_of_nonneg_right r (sub_nonneg.mpr e)])
    refine (middle_fee l o v).mono ?_
    cases o <;> simp only [average] <;> linarith only [p 2 (by norm_num),p 3 (by norm_num),
        p 4 (by norm_num),p 5 (by norm_num)]

theorem risk (e : 8.4 ≤ E) : Fee (middle E .risk 0) 0.00093 :=
    (reduction (b := 0) e (by norm_num) (by simp) .risk).mono
        (tariff 17 0.054 (by norm_num) (by norm_num [tilt])
            (by norm_num [average]) (by norm_num [average,denom]))

theorem first (e : 8.4 ≤ E) : Fee (middle E .force 0) 0.0061 :=
    (reduction (b := 0) e (by norm_num) (by simp) .force).mono
        (tariff 17 0.054 (by norm_num) (by norm_num [tilt])
            (by norm_num [average]) (by norm_num [average,denom]))

theorem current (e : 8.4 ≤ E) (k : v ≤ 0.054*E) : Fee (middle E .force v) 0.074 :=
    (reduction e (by norm_num) k .force).mono
        (tariff 14 0.578 (by norm_num) (by norm_num [tilt])
            (by norm_num [average]) (by norm_num [average,denom]))

theorem slope (e : 8.4 ≤ E) (k : v ≤ 8/23) : Fee (middle E .slope v) 0.218 :=
    (reduction (b := 8/(23*8.4)) e (by norm_num) (by linarith only [e,k]) .slope).mono
        (tariff 15 0.155 (by norm_num) (by norm_num [tilt])
            (by norm_num [average]) (by norm_num [average,denom]))

/-! Uniform debits outside [0,E]. The high side retains the fifth
Gaussian moment at 0.946 E, without extending it to the whole line. -/

def low (E x : ℝ) := 7000*Real.exp (-13.89-E^2/2)*(E+|x|)^5

def high (E x : ℝ) := 7000*2.12^5*(Ioi (0.946*E)).indicator (fun x => x^5) x

def ends (E x : ℝ) := low E x+high E x

theorem low_fee (e : 8.4 ≤ E) : Fee (low E) 1e-8 := by
    have h : 0 ≤ E := by linarith only [e]
    have p : Fee (fun x => (E+|x|)^5) ((E+2)^5) :=
        ⟨fun x => by positivity,by fun_prop,fifth h⟩
    refine (p.mul (show 0 ≤ 7000*Real.exp (-13.89-E^2/2) by positivity)).mono ?_
    rw [mul_assoc]
    have a := decay (a := 8.4+2) (b := E+2) (p := -13.89-E^2/2)
        (q := -13.89-8.4^2/2) 5 (by norm_num) (by positivity)
        (by norm_num; linarith only [e,sq_nonneg (E-8.4)])
    refine (mul_le_mul_of_nonneg_left a (by norm_num : (0:ℝ) ≤ 7000)).trans ?_
    rw [mul_left_comm]
    exact tariff 49 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num [denom])

theorem farther (e : 0.946*8.4 ≤ x) :
        phi x*tail5 x ≤ 0.4*(Real.exp (-((0.946*8.4)^2)/2)*tail5 (0.946*8.4)) := by
    have p (n : ℕ) (k : (n:ℝ) ≤ 4) :
            Real.exp (-(x^2)/2)*x^n ≤ Real.exp (-((0.946*8.4)^2)/2)*(0.946*8.4)^n :=
        decay n (by norm_num) (by linarith only [e]) (by
            linarith only [e,sq_nonneg (x-0.946*8.4),
                mul_le_mul_of_nonneg_right k (sub_nonneg.mpr e)])
    rw [phi_exp,← neg_div,mul_assoc]
    refine mul_le_mul phi_price ?_ (by unfold tail5; positivity) (by norm_num)
    unfold tail5
    linarith only [p 0 (by norm_num),p 2 (by norm_num),p 4 (by norm_num)]

theorem high_fee (e : 8.4 ≤ E) : Fee (high E) 0.00000999 := by
    have h : 0.946*8.4 ≤ 0.946*E := by linarith only [e]
    have p := (positive_fifth (by linarith only [h] : 0 ≤ 0.946*E)).mono (farther h)
    refine (p.mul (show (0:ℝ) ≤ 7000*2.12^5 by norm_num)).mono ?_
    rw [mul_left_comm (0.4:ℝ),mul_left_comm]
    exact tariff 31 0.572 (by norm_num) (by norm_num)
        (by norm_num [tail5]) (by norm_num [denom,tail5])

theorem ends_fee (e : 8.4 ≤ E) : Fee (ends E) 0.000010 :=
    ((low_fee e).add (high_fee e)).mono (by norm_num)

/-! One Borel majorant covers the three observation regions for
the next population and both modes of the path estimate. -/

def fee (E : ℝ) (o : Order) (v x : ℝ) := middle E o v x+ends E x

def odds (E y : ℝ) := Real.exp (-13.89-E^2/2+E*y)

def price (E y v : ℝ) (o : Order) :=
    Real.exp (0.65*(-13.89-E^2/2+E*y))*poly (39.73*E^3) (44.87*E^2) (y-v) o

theorem measurable (E : ℝ) (o : Order) : Measurable (uncurry (fee E o)) := by
    have h : Measurable (fun x : ℝ × ℝ =>
            (Ioi (0.946*E)).indicator (fun x => x^5) x.2) :=
        (Measurable.indicator (by fun_prop : Measurable (fun x : ℝ => x^5))
            measurableSet_Ioi).comp measurable_snd
    unfold uncurry fee ends high low middle tilt Anchor.tilt
    cases o <;> simp only [poly] <;> fun_prop

theorem centered (e : 8.4 ≤ E) (o : Order) (v y : ℝ) :
        price E y v o ≤ fee E o v (y-v) := by
    refine le_trans ?_ (le_add_of_nonneg_right ((ends_fee e).unsigned _))
    unfold price middle tilt Anchor.tilt
    rw [← mul_assoc,← Real.exp_add]
    exact le_of_eq (by ring_nf)

theorem below (e : 8.4 ≤ E) (h : y < 0) (w : 0 ≤ v) (o : Order) :
        7000*odds E 0*(E+|y|)^5 ≤ fee E o v (y-v) := by
    have j : 0 ≤ E := by linarith only [e]
    have s : |y| ≤ |y-v| := by
        rw [abs_of_neg h,abs_of_nonpos (by linarith only [w,h] : y-v ≤ 0)]
        linarith only [w]
    unfold odds fee ends
    simp only [mul_zero,add_zero]
    refine le_trans ?_ (le_add_of_nonneg_left ((middle_fee j o v).unsigned _))
    refine le_trans ?_ (le_add_of_nonneg_right ((high_fee e).unsigned _))
    unfold low
    gcongr

theorem above (e : 8.4 ≤ E) (h : E < y) (w : v ≤ 0.054*E) (o : Order) :
        7000*(E+|y|)^5 ≤ fee E o v (y-v) := by
    have j : 0 ≤ E := by linarith only [e]
    have k : 0.946*E < y-v := by linarith only [h,w]
    have s : E+|y| ≤ 2.12*(y-v) := by
        rw [abs_of_pos (j.trans_lt h)]
        linarith only [h,w,j]
    refine le_trans ?_ (le_add_of_nonneg_left ((middle_fee j o v).unsigned _))
    refine le_trans ?_ (le_add_of_nonneg_left ((low_fee e).unsigned _))
    unfold high
    rw [indicator_of_mem (mem_Ioi.mpr k),mul_assoc,← mul_pow]
    gcongr

theorem toll (e : 8.4 ≤ E) (w : u ∈ Icc 0 (0.054*E))
        (k : ∀ o v, v ∈ Icc 0 u → ∀ x f g, S x f g →
            scale r * |kernel r f g v x o| ≤ fee E o v (x-v)) (o : Item) :
        Toll S u r o (nextBill.price u r o) := by
    rw [← mul_one (nextBill.price _ _ _)]
    refine tolls w.1 (measurable E) k ?_ ?_ ?_ ?_ o
    · exact ((risk e).add (ends_fee e)).mono (by norm_num [nextBill])
    · exact ((first e).add (ends_fee e)).mono (by norm_num [nextBill])
    · exact ((current e w.2).add (ends_fee e)).mono (by norm_num [nextBill])
    intro i v j
    exact ((slope e (j.2.trans i)).add (ends_fee e)).mono (by norm_num [nextBill])

end Front

end Charge

end Lateral.Distant

end

end Witsenhausen.Anchor

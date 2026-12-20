import AnchorTripleData
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.Complex.ExponentialBounds

/-! Gaussian moments for the first crossing. The third and fourth
conditional excess moments give rational bounds tight enough to
resolve the log-odds endpoints without an external tail table. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral

open Excess Triple

theorem phi_price : phi 0 ≤ 0.4 := by
    simp only [phi,gaussianPDFReal,NNReal.coe_one,sub_zero,zero_pow (by decide : 2 ≠ 0),
        neg_zero,zero_div,Real.exp_zero,mul_one]
    rw [inv_le_comm₀ (by positivity) (by norm_num),
        Real.le_sqrt (by norm_num) (by positivity)]
    linarith only [Real.pi_gt_d2]

theorem positive_noise : (∫ q, max q 0 ∂noise) ≤ 0.4 := by
    have eq (q : ℝ) : phi q * max q 0 =
            (Ioi (0:ℝ)).indicator (fun x => phi x*x) q := by
        by_cases j : 0 < q
        · rw [indicator_of_mem (mem_Ioi.mpr j),max_eq_left j.le]
        rw [indicator_of_notMem (show q ∉ Ioi (0:ℝ) from j),max_eq_right (le_of_not_gt j),mul_zero]
    have der (x : ℝ) (_ : x ∈ Ici (0:ℝ)) :
            HasDerivAt (fun y => -phi y) (phi x*x) x := by
        apply (phi_deriv x).neg.congr_deriv
        ring
    have lim : Tendsto (fun y => -phi y) atTop (𝓝 0) := by
        have k := ((tendsto_pow_atTop (by decide : 2 ≠ 0) :
            Tendsto (fun x : ℝ => x^2) atTop atTop).atTop_div_const (by norm_num : (0:ℝ) < 2))
        have l := Real.tendsto_exp_atBot.comp (tendsto_neg_atTop_atBot.comp k)
        have a := (l.const_mul (phi 0)).neg
        rw [mul_zero,neg_zero] at a
        exact a.congr' (.of_forall fun x => congrArg Neg.neg (phi_exp x).symm)
    rw [noise,integral_gaussianReal_eq_integral_smul one_ne_zero]
    change (∫ q, phi q * max q 0) ≤ 0.4
    simp only [eq,integral_indicator measurableSet_Ioi]
    rw [integral_Ioi_of_hasDerivAt_of_nonneg' der (fun x hx =>
        mul_nonneg (phi_pos x).le (mem_Ioi.mp hx).le) lim,zero_sub,neg_neg]
    exact phi_price

theorem fourth (t : ℝ) : 50*t*(mean t-t) ≤ (t^2+75)*raw t := by
    let f (x : ℝ) := x-t
    have m : Moderate f := moderate_id.sub (moderate_const _)
    have d (x : ℝ) : HasDerivAt (fun v => f v^2) (2*f x) x := by
        apply (((hasDerivAt_id' x).sub_const t).pow 2).congr_deriv
        norm_num [f]
    have e (x : ℝ) : HasDerivAt (fun v => f v^2*f v) (3*f x^2) x := by
        apply ((d x).mul ((hasDerivAt_id' x).sub_const t)).congr_deriv
        unfold f
        ring
    have a := ibp m.sq ((moderate_const 2).mul m) d (T := t) (by simp [f])
    have b := ibp (m.sq.mul m) ((moderate_const 3).mul m.sq) e (T := t) (by simp [f])
    have p := Excess.moderate t (moderate_id.mul m.sq)
    have q := Excess.moderate t m.sq
    have w := Excess.moderate t (moderate_id.mul (m.sq.mul m))
    have r : (∫ x, t*(x*f x^2)-t^2*f x^2 ∂law t) ≤
            ∫ x, x*(f x^2*f x) ∂law t := by
        refine integral_mono ((p.const_mul t).sub (q.const_mul (t^2))) w ?_
        intro x
        unfold f
        linarith only [sq_nonneg ((x-t)^2)]
    rw [integral_sub (p.const_mul t) (q.const_mul (t^2)),integral_const_mul,
        integral_const_mul,a,b,integral_const_mul,integral_const_mul] at r
    rw [← average,raw]
    unfold f at r
    linarith only [r]

def ml (x : ℝ) := 25*(x^3+125*x)/(x^4+150*x^2+1875)
def mu (x : ℝ) := 25*(x^2+50)/(x^3+75*x)

theorem ratio_mills {x : ℝ} (p : 0 < x) :
        sourcePDF x*ml x ≤ survival x ∧ survival x ≤ sourcePDF x*mu x := by
    have e : survival x*mean x = 25*sourcePDF x :=
        (physical x (fun y => y)).trans (tail_first p.le)
    have a : mean x*(x^3+125*x) ≤ x^4+150*x^2+1875 := by
        linarith only [fourth x,congrArg ((x^2+75)*·) (Excess.moment x)]
    have b : x^3+75*x ≤ mean x*(x^2+50) := by
        linarith only [moment_bound x,congrArg (x*·) (Excess.moment x)]
    have t := survival_pos x
    rw [ml,mu,← mul_div_assoc,← mul_div_assoc,div_le_iff₀ (by positivity),
        le_div_iff₀ (by positivity)]
    exact ⟨by linarith only [mul_le_mul_of_nonneg_left a t.le,congrArg (·*(x^3+125*x)) e],
        by linarith only [mul_le_mul_of_nonneg_left b t.le,congrArg (·*(x^2+50)) e]⟩

end Lateral

section

/-! Exact initial crossing bracket. The large exponential is
cancelled before pricing the small logarithmic correction. -/

theorem Distance.density_fall (x y : ℝ) :
        sourcePDF y = Real.exp (-Lateral.exponent x y)*sourcePDF x := by
    rw [sourcePDF_exp y,sourcePDF_exp x,mul_left_comm,← Real.exp_add]
    unfold Lateral.exponent
    ring_nf

namespace Lateral

open Excess Triple

theorem base_top :
        Real.log (survival 31.9720572 / survival 40.432 - 1) ≤ 12.477164 := by
    let s : ℝ := 31.9720572
    let t : ℝ := 40.432
    have p : 0 < s := by norm_num [s]
    have q : 0 < t := by norm_num [t]
    have b : mu s ≤ Real.exp 0.22648 * ml t := by
        have e := Real.sum_le_exp_of_nonneg (by norm_num : (0:ℝ) ≤ 0.22648) 6
        apply le_trans _ (mul_le_mul_of_nonneg_right e (show 0 ≤ ml t by
            unfold ml; positivity))
        norm_num [Finset.sum_range_succ,Nat.factorial,mu,ml,s,t]
    have u : survival s ≤ Real.exp 12.477164 * survival t := by
        apply (ratio_mills p).2.trans
        apply le_trans _ (mul_le_mul_of_nonneg_left (ratio_mills q).1 (Real.exp_pos _).le)
        rw [Distance.density_fall t s]
        have j := sourcePDF_pos t
        refine (mul_le_mul_of_nonneg_left b (by positivity)).trans ?_
        rw [show Real.exp (-exponent t s) * sourcePDF t * (Real.exp 0.22648 * ml t) =
            Real.exp (-exponent t s+0.22648) * (sourcePDF t*ml t) by rw [Real.exp_add]; ring]
        apply mul_le_mul_of_nonneg_right _ (by unfold ml; positivity)
        exact Real.exp_le_exp.mpr (by norm_num [s,t,exponent])
    have k := sub_pos.mpr ((one_lt_div (survival_pos t)).mpr
        (survival_strict (show s < t by norm_num [s,t])))
    exact (Real.log_le_iff_le_exp k).mpr
        ((sub_le_self _ zero_le_one).trans ((div_le_iff₀ (survival_pos t)).mpr u))

theorem base_bottom :
        12.2801 ≤ Real.log (survival 31.9721372 / survival 40.312 - 1) := by
    let s : ℝ := 31.9721372
    let t : ℝ := 40.312
    have p : 0 < s := by norm_num [s]
    have q : 0 < t := by norm_num [t]
    have e : Real.exp 0.22331 ≤ 1.2504 := by
        have i := (abs_le.mp (Real.exp_bound (by norm_num : |(0.22331:ℝ)| ≤ 1)
            (by decide : 0 < 6))).2
        norm_num [Finset.sum_range_succ,Nat.factorial] at i
        linarith only [i]
    have d : Real.exp (-exponent s t) ≤ 0.00001 := by
        have h := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 2.7)
            (show (2.7:ℝ) ≤ Real.exp 1 by linarith only [Real.exp_one_gt_d9]) 12
        rw [← Real.exp_nat_mul] at h
        rw [Real.exp_neg,inv_le_comm₀ (by positivity) (by norm_num)]
        exact le_trans (by norm_num) (h.trans (Real.exp_le_exp.mpr (by norm_num [s,t,exponent])))
    have b : (Real.exp (12.2801-exponent s t) + Real.exp (-exponent s t))*mu t ≤ ml s := by
        have j := (Real.exp_le_exp.mpr
            (show 12.2801-exponent s t ≤ 0.22331 by norm_num [s,t,exponent])).trans e
        apply (mul_le_mul_of_nonneg_right (add_le_add j d) (show 0 ≤ mu t by
            unfold mu; positivity)).trans
        norm_num [mu,ml,s,t]
    have u : (Real.exp 12.2801+1)*survival t ≤ survival s := by
        apply (mul_le_mul_of_nonneg_left (ratio_mills q).2 (by positivity)).trans
        apply le_trans _ (ratio_mills p).1
        rw [Distance.density_fall s t]
        apply le_trans _ (mul_le_mul_of_nonneg_left b (sourcePDF_pos s).le)
        rw [sub_eq_add_neg,Real.exp_add]
        exact le_of_eq (by ring)
    have k := sub_pos.mpr ((one_lt_div (survival_pos t)).mpr
        (survival_strict (show s < t by norm_num [s,t])))
    exact (Real.le_log_iff_exp_le k).mpr
        (le_sub_iff_add_le.mpr ((le_div_iff₀ (survival_pos t)).mpr u))

theorem Triple.Base.price {j : Triple} (h : j.Base) : j.c ∈ Icc (2.8245:ℝ) 3.0252 := by
    obtain ⟨s,t,b,a⟩ := h
    have u : 8.5631547 ≤ j.D ∧ j.D ≤ 8.83139471 := by
        unfold D
        constructor <;> linarith only [(abs_le.mp a).1,(abs_le.mp a).2,
            (abs_le.mp b).1,(abs_le.mp b).2]
    have m : j.S ∈ Icc (31.9720572:ℝ) 31.9721372 := by
        constructor <;> linarith only [(abs_le.mp s).1,(abs_le.mp s).2]
    have n : j.T ∈ Icc (40.312:ℝ) 40.432 := by
        constructor <;> linarith only [(abs_le.mp t).1,(abs_le.mp t).2]
    have a₀ := Real.log_le_log (sub_pos.mpr ((one_lt_div (survival_pos _)).mpr
        (survival_strict (show j.S < j.T by linarith only [m.2,n.1]))))
        (sub_le_sub (div_le_div₀ (survival_pos _).le
            (survival_mono m.1) (survival_pos _) (survival_mono n.2)) (le_refl (1:ℝ)))
    have b₀ := Real.log_le_log (sub_pos.mpr ((one_lt_div (survival_pos _)).mpr
        (survival_strict (show (31.9721372:ℝ) < 40.312 by norm_num))))
        (sub_le_sub (div_le_div₀ (survival_pos _).le
            (survival_mono m.2) (survival_pos _) (survival_mono n.1)) (le_refl (1:ℝ)))
    have d : 0 < j.D := by linarith only [u.1]
    rw [crossing_id d] at a₀ b₀
    constructor
    · apply le_of_mul_le_mul_left _ d
      nlinarith only [a₀,base_top,u.1,sq_nonneg (j.D-8.5631547)]
    apply le_of_mul_le_mul_left _ d
    nlinarith only [b₀,base_bottom,u.1,u.2,
        mul_nonneg (sub_nonneg.mpr u.1) (sub_nonneg.mpr u.2)]

end Lateral

end

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {r x y z t k a b u v : ℝ}

/-! Pointwise comparison at the earlier band. A single-crossing argument
uses its actual slope and separates its center from the incoming trace. -/

theorem atoms (e : j.S < j.T) (d : 0 < j.D) (z : ℝ) :
        phi (j.D-z)*Shape.mass j.S j.T =
        phi z*survival j.T*Real.exp ((z-j.c)*j.D) := by
    have q : 0 < survival j.S / survival j.T - 1 := sub_pos.mpr
        ((one_lt_div (survival_pos j.T)).mpr (survival_strict e))
    have m : Shape.mass j.S j.T = Real.exp (j.D*(j.D/2-j.c))*survival j.T := by
        rw [← crossing_id d,Real.exp_log q,Cal.mass_tail e.le,sub_mul,
            div_mul_cancel₀ _ (survival_pos _).ne',one_mul]
    rw [m,phi_exp,phi_exp z]
    rw [show phi 0 * Real.exp (-((j.D-z)^2/2)) *
        (Real.exp (j.D*(j.D/2-j.c))*survival j.T) =
        phi 0 * survival j.T *
            (Real.exp (-((j.D-z)^2/2))*Real.exp (j.D*(j.D/2-j.c))) by ring,
        ← Real.exp_add,show -((j.D-z)^2/2)+j.D*(j.D/2-j.c) =
            -(z^2/2)+(z-j.c)*j.D by ring,Real.exp_add]
    ring

theorem strip_cone (h : PhysicalLip p l a b (1/k)) (m : Monotone (enc p l))
        (e : x ∈ Ioo a b) (g : v ∈ Ioo a b) (d : x ≤ v) :
        enc p l v-enc p l x ∈ Icc (0:ℝ) ((v-x)/k) := by
    have q := h _ (Ioo_subset_Icc_self g) _ (Ioo_subset_Icc_self e)
    rw [Panel.trace_inside p l g,Panel.trace_inside p l e,
        abs_of_nonneg (sub_nonneg.mpr d),one_div,inv_mul_eq_div] at q
    exact ⟨sub_nonneg.mpr (m d),(le_abs_self _).trans q⟩

variable (f : Physical p l j true 13) (c : j.Coarse r)

include f c

theorem prior_center (h : j.Outer) (i : 0 ≤ z) :
        (∫ x in Ioo j.S j.T, influence (enc p l) (j.b-z) (j.B+0.14) x ∂source) ≤ 0 := by
    have m := f.stat.ordered_side l
    have g : max (j.b-z-j.B) 0 ≤ 0.338*j.S := by
        have d : j.D ≤ 0.338*j.S := c.maxD
        unfold D at d
        exact max_le (by linarith only [d,i]) (by linarith only [h.start])
    apply GaussianOrder.strip_mean f.lo (by norm_num : (0:ℝ)<0.55)
        (by norm_num : (0:ℝ)<13) (by norm_num) (by linarith only [h.start,g])
        m.measurable _ (fun _ a _ b => strip_cone f.past m a b)
    intro x hx
    obtain ⟨j,_,k⟩ := (f.local_at x).2.2.1 hx
    exact ⟨sub_nonneg.mpr j,k⟩

theorem prior_mass (i : z ≤ 0.8*j.D) :
        phi (j.D-z)*Shape.mass j.S j.T ≤
            ∫ x in Ioo j.S j.T, phi (j.b-z-enc p l x) ∂source := by
    rw [mul_comm]
    apply le_trans (b := ∫ _x in Ioo j.S j.T, phi (j.D-z) ∂source)
    · rw [setIntegral_const,smul_eq_mul]; exact le_rfl
    refine integral_mono_ae (integrable_const _)
        (kernel_integrable (f.stat.ordered_side l).measurable _).integrableOn ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
    obtain ⟨w,q,_⟩ := (f.local_at x).2.2.1 hx
    have g : 0.8*j.D ≤ j.b-j.a := c.wide
    apply phi_mono
    rw [abs_of_nonneg (show 0 ≤ j.b-z-enc p l x by linarith only [g,q,i])]
    apply le_trans _ (le_abs_self _)
    unfold D
    linarith only [w]

omit c in
theorem later_linear (h : ChainStep p l j.T j.V) (i : 0 ≤ z) (d : 0 ≤ u) :
        (∫ x in Ioi j.T, influence (enc p l) (j.b-z) (j.b-u) x ∂source) ≤
        phi z*survival j.T*(u+0.055) := by
    have m := (f.stat.ordered_side l).measurable
    have w := (Excess.moderate j.T f.moderate).sub (integrable_const (j.b-u))
    rw [← physical]
    have e := integral_mono_ae (Excess.integrable _ (influence_int m (j.b-z) (j.b-u)))
        (w.mul_const (phi z)) (by
            filter_upwards [f.excess_nonneg] with x hx
            unfold excess at hx
            apply mul_le_mul_of_nonneg_left _ (show 0 ≤ enc p l x-(j.b-u) by linarith)
            apply phi_mono
            rw [abs_of_nonneg i,abs_of_nonpos (show j.b-z-enc p l x ≤ 0 by linarith)]
            linarith)
    simp only [Pi.sub_apply] at e
    rw [integral_mul_const,integral_sub (Excess.moderate j.T f.moderate) (integrable_const _),
        Moments.constant,Excess.integral j.T (enc p l)] at e
    have a : tailMean p l j.T ≤ j.b+0.055 := by rw [f.actions.2.2.1]; exact h.mean.2
    change _ ≤ (tailMean p l j.T-(j.b-u))*phi z at e
    refine (mul_le_mul_of_nonneg_left e (survival_pos _).le).trans ?_
    rw [mul_assoc (phi z),mul_left_comm (phi z),mul_comm (phi z)]
    exact mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_right (by linarith only [a]) (phi_pos _).le) (survival_pos _).le

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {r x y z t k a b u v : ℝ}

/-! Logistic lower bound for the positive residual. Keep the exact mass
of the preceding band. Earlier signals have a favorable sign. -/

def entryFloor (D c z : ℝ) :=
    (D-0.14)*Real.exp ((z-c)*D)/(1+Real.exp ((z-c)*D))-0.055

theorem floor_price (d : 6 ≤ j.D) (z : ℝ) :
        let v := entryFloor j.D j.c z
        v ≤ j.D - 0.14 ∧
        (v-(j.D-0.14))*Real.exp ((z-j.c)*j.D) + (v+0.055) ≤ 0 := by
    let w := Real.exp ((z-j.c)*j.D)
    have h : 0 < w := Real.exp_pos _
    change (j.D-0.14)*w/(1+w)-0.055 ≤ _ ∧
        ((j.D-0.14)*w/(1+w)-0.055-(j.D-0.14))*w +
        ((j.D-0.14)*w/(1+w)-0.055+0.055) ≤ 0
    constructor
    · rw [sub_le_iff_le_add,div_le_iff₀ (by positivity)]
      linarith only [d,h]
    field_simp
    linarith only [h,mul_pos h h]

variable (f : Physical p l j true 13) (c : j.Coarse r) (w : j.Outer)
    (h : ChainStep p l j.T j.V)

include f c w h

theorem floor_le (i : 0 ≤ z) (g : z ≤ 0.8*j.D) :
        max (entryFloor j.D j.c z) 0 ≤ max (residue (dec p l) j.b z) 0 := by
    let u := entryFloor j.D j.c z
    let y := j.b-z
    rcases le_total u 0 with a|a
    · exact max_le_max a le_rfl |>.trans (by simp)
    have k := (f.entry rfl).1.facing l
    obtain ⟨o,b⟩ := floor_price (j := j) c.gap z
    have d : 0 < j.D := by linarith only [c.gap]
    have left : (∫ x in Iio j.S, influence (enc p l) y (j.b-u) x ∂source) ≤ 0 := by
        apply integral_nonpos_of_ae
        filter_upwards [ae_restrict_mem measurableSet_Iio] with x hx
        have s := (f.local_at x).2.1 hx
        change u ≤ j.b-j.B - 0.14 at o
        exact mul_nonpos_of_nonpos_of_nonneg (by linarith only [s,o]) (phi_pos _).le
    have mid : (∫ x in Ioo j.S j.T, influence (enc p l) y (j.b-u) x ∂source) ≤
            (u-(j.D-0.14))*(phi (j.D-z)*Shape.mass j.S j.T) := by
        refine le_trans ?_ (mul_le_mul_of_nonpos_left (prior_mass f c g) (sub_nonpos.mpr o))
        rw [← integral_const_mul,← sub_nonpos,← integral_sub
            (influence_int k.measurable _ _).integrableOn
            ((kernel_integrable k.measurable _).const_mul _).integrableOn]
        convert prior_center f c w i using 1
        apply integral_congr_ae
        filter_upwards with x
        unfold y influence D
        ring
    have s := add_le_add (add_le_add left mid) (later_linear f h i a)
    have j₁ := influence_int k.measurable y (j.b-u)
    change _ + (∫ x in Ioi j.T, influence (enc p l) y (j.b-u) x ∂source) ≤ _ at s
    rw [← integral_add_measure j₁.integrableOn j₁.integrableOn,source_cut f.lo.le,
        ← integral_add_measure j₁.integrableOn j₁.integrableOn,source_split,k.influence_eq,
        zero_add,atoms f.lo d] at s
    have m : density (enc p l) y * (dec p l y-(j.b-u)) ≤ 0 := by
        change (u-(j.D-0.14))*Real.exp ((z-j.c)*j.D)+(u+0.055) ≤ 0 at b
        linarith only [s,mul_nonpos_of_nonneg_of_nonpos
            (mul_pos (phi_pos z) (survival_pos j.T)).le b]
    have t := nonpos_of_mul_nonpos_right m (density_pos k.measurable y)
    apply max_le_max _ le_rfl
    change u ≤ j.b-dec p l y
    linarith only [t]

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {r x y z t k a b u v : ℝ}

/-! Propagate a density ceiling to an earlier observation and bound
the positive residual using only the mass below the cut. -/

def backCharge (s : ℝ → ℝ) (b y x : ℝ) := (b-s x)*phi (y-s x)

theorem charge_int {s : ℝ → ℝ} (m : Measurable s) (b y : ℝ) :
        Integrable (backCharge s b y) source := by
    convert (influence_int m y b).neg using 1
    funext x
    rw [Pi.neg_apply,backCharge,influence,← neg_mul,neg_sub]

theorem charge_decay (m : 0 ≤ a) (d : 6 ≤ u) (w : z ≤ 0.8) :
        (a+u)*phi (u-z) ≤ ((a+6)*Real.exp (6*(z-1.8))*phi z/phi 1.8)*phi (u-1.8) := by
    have p : a+u ≤ (a+6)*Real.exp ((u-6)*(1.8-z)) := by
        refine le_trans ?_ (mul_le_mul_of_nonneg_left (Real.add_one_le_exp _)
            (by linarith only [m] : 0 ≤ a+6))
        have t : u-6 ≤ (u-6)*(1.8-z) :=
            le_mul_of_one_le_right (by linarith) (by linarith)
        linarith only [t,d,mul_nonneg m (show 0 ≤ (u-6)*(1.8-z) by linarith)]
    refine (mul_le_mul_of_nonneg_right p (phi_pos _).le).trans_eq ?_
    rw [div_mul_eq_mul_div,eq_div_iff (phi_pos 1.8).ne',phi_exp (u-z),phi_exp z,phi_exp 1.8,
        phi_exp (u-1.8)]
    have k : Real.exp ((u-6)*(1.8-z))*Real.exp (-((u-z)^2/2))*Real.exp (-(1.8^2/2)) =
            Real.exp (6*(z-1.8))*Real.exp (-(z^2/2))*Real.exp (-((u-1.8)^2/2)) := by
        simp only [← Real.exp_add]
        congr 1
        ring
    linear_combination (a+6)*phi 0^2*k

theorem old_charge (m : Monotone (enc p l)) (h : DensityTest p l t)
        (g : 6 ≤ gap p l t) (d : 0 ≤ a) (w : z ≤ 0.8) :
        (∫ x in Iio t, backCharge (enc p l) (a+after p l t) (after p l t-z) x ∂source) ≤
        (a+6)*Real.exp (6*(z-1.8))*phi z*survival t := by
    let c := (a+6)*Real.exp (6*(z-1.8))*phi z/phi 1.8
    have j : 0 ≤ c := div_nonneg
        (mul_nonneg (mul_nonneg (by linarith) (Real.exp_pos _).le) (phi_pos _).le)
        (phi_pos _).le
    refine le_trans (b := c*(survival t*phi 1.8)) ?_ ?_
    · apply le_trans _ (mul_le_mul_of_nonneg_left h j)
      rw [← integral_const_mul]
      apply integral_mono_ae (charge_int m.measurable _ _).integrableOn
          ((kernel_integrable m.measurable _).const_mul _).integrableOn
      filter_upwards [ae_restrict_mem measurableSet_Iio] with x hx
      have i : enc p l x ≤ before p l t := m.le_leftLim hx
      have o : 6 ≤ after p l t-enc p l x := le_trans g (sub_le_sub_left i _)
      rw [backCharge,add_sub_assoc,sub_right_comm (after p l t) z,
          sub_right_comm (after p l t) 1.8]
      exact charge_decay d o w
    unfold c
    rw [mul_comm (survival t),← mul_assoc,div_mul_cancel₀ _ (phi_pos _).ne']

variable {early : Bool} (f : Physical p l j early k)

include f

theorem positive_bound (m : 0 ≤ u) (s : 0 < v) (b : v ≤ density (enc p l) (j.b-z))
        (a : (∫ x in Iio j.T, backCharge (enc p l) j.b (j.b-z) x ∂source) ≤ v*u) :
        max (residue (dec p l) j.b z) 0 ≤ u := by
    let w := f.stat.ordered_side l
    let q := backCharge (enc p l) j.b (j.b-z)
    have i := charge_int w.measurable j.b (j.b-z)
    have e : (∫ x in Ioi j.T, q x ∂source) ≤ 0 := by
        apply integral_nonpos_of_ae
        filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
        have k : j.b ≤ enc p l x := f.actions.2.2.1.le.trans
            ((f.stat.ordered_side l).rightLim_le hx)
        exact mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr k) (phi_pos _).le
    have g : (∫ x, q x ∂source) ≤ density (enc p l) (j.b-z)*u := by
        rw [← source_split j.T,integral_add_measure i.integrableOn i.integrableOn]
        exact (add_le_of_nonpos_right e).trans (a.trans (mul_le_mul_of_nonneg_right b m))
    have t : q = fun x => -influence (enc p l) (j.b-z) j.b x := by
        funext x
        unfold q
        rw [backCharge,influence,← neg_mul,neg_sub]
    rw [t,integral_neg,f.balance,← mul_neg,neg_sub] at g
    exact max_le (le_of_mul_le_mul_left g (s.trans_le b)) m

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {r x y z t k a b u v : ℝ}

variable (f : Physical p l j true 13) (h : ChainStep p l j.T j.V)

/-! Lower the observation density by the two conditional moments and
bound the positive residual through observation displacement 0.8. -/

include f h

theorem later_density (g : (tailMean p l j.T-j.b)*z ≤ u) :
        phi z*survival j.T*Real.exp (-(u+0.023)) ≤ density (enc p l) (j.b-z) := by
    let w := excess p l j
    have m : Moderate w := f.moderate.sub (moderate_const _)
    have a := (Excess.moderate j.T m).mul_const (-z)
    have b := (Excess.moderate j.T m.sq).div_const 2
    have v := convexOn_exp.map_integral_le Real.continuous_exp.continuousOn isClosed_univ
        (.of_forall fun _ => mem_univ _) (a.sub' b)
        (Excess.moderate j.T (tilt_comp m.measurable (-z)))
    have n : (∫ x, w x ∂law j.T) = tailMean p l j.T-j.b := by
        unfold w excess
        rw [integral_sub (Excess.moderate j.T f.moderate) (integrable_const _),
            Moments.constant,Excess.integral]
        rfl
    rw [integral_sub a b,integral_mul_const,integral_div,n] at v
    have e : Real.exp (-(u+0.023)) ≤ ∫ x, tilt (w x) (-z) ∂law j.T := by
        refine le_trans (Real.exp_le_exp.mpr ?_) v
        have y : ∫ x, w x^2 ∂law j.T ≤ 0.046 := f.raw h
        linarith only [g,y]
    have d := (f.stat.ordered_side l).measurable
    refine (mul_le_mul_of_nonneg_left e (mul_pos (phi_pos z) (survival_pos _)).le).trans ?_
    rw [mul_assoc,Excess.physical,← integral_const_mul]
    refine le_trans ?_ (setIntegral_le_integral (s := Ioi j.T)
        (kernel_integrable d (j.b-z)) (.of_forall fun _ => (phi_pos _).le))
    refine le_of_eq (integral_congr_ae (.of_forall fun x => ?_))
    dsimp only
    rw [show j.b-z-enc p l x = -z-w x by unfold w excess; ring,phi_tilt,phi_even]

theorem later_base (z : ℝ) :
        phi z*survival j.T*Real.exp (-(0.055*max z 0+0.023)) ≤
            density (enc p l) (j.b-z) := by
    have k := h.mean
    rw [← f.actions.2.2.1] at k
    exact later_density f h (mul_le_mul_of_nonneg (by linarith only [k.2])
        (le_max_left _ _) (sub_nonneg.mpr k.1) (le_max_right _ _))

def shortCap (z : ℝ) := 6*Real.exp (6*(z-1.8)+0.067)

theorem short_bound (g : z ≤ 0.8) :
        max (residue (dec p l) j.b z) 0 ≤ shortCap z := by
    have d : 6 ≤ gap p l j.T := h.jump
    have e := old_charge (f.stat.ordered_side l) h.density d le_rfl g
    rw [← f.actions.2.2.1,zero_add,zero_add] at e
    have p := mul_pos (phi_pos z) (survival_pos j.T)
    apply positive_bound f (by unfold shortCap; positivity) (mul_pos p (Real.exp_pos _))
        (later_base f h z)
    refine e.trans ?_
    have a : Real.exp (6*(z-1.8)) ≤
            Real.exp (-(0.055*max z 0+0.023))*Real.exp (6*(z-1.8)+0.067) := by
        rw [← Real.exp_add,Real.exp_le_exp]
        linarith only [max_le g (by norm_num : (0:ℝ) ≤ 0.8)]
    unfold shortCap
    linarith only [mul_le_mul_of_nonneg_left a p.le]

end Lateral

end

end Witsenhausen.Anchor

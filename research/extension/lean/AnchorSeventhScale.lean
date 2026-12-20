import AnchorTripleData
import AnchorJumpWindow

/-! Gaussian excess moments and exponential likelihood factors on a
truncated strip, with the right boundary term retained. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

section

theorem density_form (x y : ℝ) (f : ℝ → ℝ) :
        (∫ z in x..y, f z ∂source) = ∫ z in x..y, sourcePDF z * f z := by
    simp only [intervalIntegral,source_integral measurableSet_Ioc]

namespace SeventhTest

open Shape Lateral

variable {s t v y z u d a b c r k : ℝ} {f g : ℝ → ℝ} {p : Policy} {q : Chart}

def inc (s x : ℝ) := (x-s)/23

theorem inc_diff (s x : ℝ) : HasDerivAt (inc s) (1/23) x :=
    ((hasDerivAt_id' _).sub_const _).div_const _

theorem survival_deriv (x : ℝ) : HasDerivAt survival (-sourcePDF x) x := by
    simpa only [Cal.F_tail,sub_sub_cancel] using (Cal.F_deriv x).const_sub 1

theorem continuous_survival : Continuous survival :=
    continuous_iff_continuousAt.mpr fun x => (survival_deriv x).continuousAt

theorem strip_mass (e : s < t) : mass s t = survival s - survival t := by
    rw [mass_eq e.le,Cal.F_tail,Cal.F_tail]
    ring

structure Scale (s t r : ℝ) : Prop where
    pos : 0 < s
    width : s < t
    size : 25 ≤ 23*s*r

namespace Scale

variable (h : Scale s t r)

include h

theorem good : 0 < r :=
    pos_of_mul_pos_right (show 0 < 23*s*r by linarith only [h.size])
        (mul_pos (by norm_num) h.pos).le

theorem strip_deriv (df : ∀ x, HasDerivAt f (g x/23) x) (m : Continuous g)
        (v : ∀ x ∈ Icc s t, 0 ≤ g x) :
        (∫ x in Ioo s t, f x ∂source) ≤ survival s*f s-survival t*f t +
            r*(∫ x in Ioo s t, g x ∂source) := by
    have n : Continuous f := continuous_iff_continuousAt.mpr fun x => (df x).continuousAt
    let j (x : ℝ) := survival x*(g x/23)
    have l : Continuous j := continuous_survival.mul (m.div_const _)
    have d (x : ℝ) (_ : x ∈ uIcc s t) : HasDerivAt (fun x => -(survival x*f x))
            (sourcePDF x*f x - j x) x := by
        apply ((survival_deriv _).mul (df x)).neg.congr_deriv
        unfold j
        ring
    have i := (sourcePDF_cont.mul n).intervalIntegrable (μ := volume) s t
    have a := l.intervalIntegrable (μ := volume) s t
    have w := intervalIntegral.integral_eq_sub_of_hasDerivAt d (i.sub a)
    rw [intervalIntegral.integral_sub i a] at w
    have z : (∫ x in s..t, j x) ≤ r * ∫ x in s..t, sourcePDF x*g x := by
        rw [← intervalIntegral.integral_const_mul]
        refine intervalIntegral.integral_mono_on h.width.le a
            ((continuous_const.mul (sourcePDF_cont.mul m)).intervalIntegrable _ _) fun x e => ?_
        have u := h.pos.trans_le e.1
        have y : survival x ≤ 23*(r*sourcePDF x) := by
            apply le_of_mul_le_mul_left _ h.pos
            linarith only [mills_upper u.le,
                mul_le_mul_of_nonneg_right h.size (sourcePDF_pos x).le,
                mul_le_mul_of_nonneg_right e.1 (survival_pos x).le]
        unfold j
        linarith only [mul_le_mul_of_nonneg_right y (v _ e)]
    rw [source_inside,← intervalIntegral.integral_of_le h.width.le,
        ← intervalIntegral.integral_of_le h.width.le,density_form,density_form]
    linarith only [w,z]

theorem mean : (∫ x in Ioo s t, inc s x ∂source) ≤ r * mass s t := by
    have z := h.strip_deriv (g := fun _ => 1) (inc_diff s) continuous_const
        (fun _ _ => zero_le_one)
    rw [setIntegral_const,smul_eq_mul,mul_one] at z
    have v : 0 ≤ inc s t := div_nonneg (sub_nonneg.mpr h.width.le) (by norm_num)
    rw [show inc s s = 0 by simp [inc],mul_zero] at z
    unfold mass
    linarith only [z,mul_nonneg (survival_pos t).le v]

theorem second : (∫ x in Ioo s t, inc s x^2 ∂source) ≤ 2*r^2 * mass s t := by
    have d (x : ℝ) : HasDerivAt (fun x => (inc s x)^2) (2*inc s x/23) x := by
        apply ((inc_diff s _).pow 2).congr_deriv
        norm_num
        ring
    have z := h.strip_deriv (g := fun x => 2*inc s x) d (by unfold inc; fun_prop)
        (fun x j => mul_nonneg (by norm_num) (div_nonneg (sub_nonneg.mpr j.1) (by norm_num)))
    rw [integral_const_mul,show inc s s = 0 by simp [inc],zero_pow (by decide : 2 ≠ 0),
        mul_zero] at z
    linarith only [z,mul_nonneg (survival_pos t).le (sq_nonneg (inc s t)),
        mul_le_mul_of_nonneg_left h.mean h.good.le]

theorem generating (a : 0 ≤ k) (b : r*k < 1) :
        (∫ x in Ioo s t, Real.exp (k*inc s x) ∂source) ≤ mass s t / (1-r*k) := by
    have d (x : ℝ) : HasDerivAt (fun x => Real.exp (k*inc s x))
            (k*Real.exp (k*inc s x)/23) x := by
        apply (((inc_diff s x).const_mul k).exp).congr_deriv
        ring
    have z := h.strip_deriv (g := fun x => k*Real.exp (k*inc s x))
        d (by unfold inc; fun_prop) (fun x _ => mul_nonneg a (Real.exp_pos _).le)
    rw [integral_const_mul,show inc s s = 0 by simp [inc],mul_zero,Real.exp_zero,mul_one] at z
    rw [le_div_iff₀ (sub_pos.mpr b),strip_mass h.width]
    have v := mul_le_mul_of_nonneg_left (Real.one_le_exp_iff.mpr (mul_nonneg a
        (div_nonneg (sub_nonneg.mpr h.width.le) (show (0:ℝ) ≤ 23 by norm_num))))
        (survival_pos t).le
    unfold inc at z ⊢
    linarith only [v,z]

end Scale

end SeventhTest

end

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u v r : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

open SeventhTest

/-! The earlier strip and the part strictly to its left. Compare both to
the exact strip mass viewed as an atom at the previous outgoing signal. -/

structure Prior (j : Triple) : Prop where
    Smin : 31.97 ≤ j.S
    gap : 8 ≤ j.D
    maxD : j.D ≤ 0.338*j.S
    fall : 8.32 ≤ exponent j.S j.T

theorem Prior.broad (c : j.Coarse r) (w : j.Broad) : Prior j := by
    refine ⟨c.Smin,w.gap,c.maxD,?_⟩
    rw [area]
    have y : 63.94 ≤ 2*j.S+j.width := by linarith only [w.width,c.Smin]
    linarith only [mul_le_mul w.width y (by norm_num) (by linarith only [w.width])]

variable {early : Bool} (f : Physical p l j early 13) (c : Prior j)

include f c

theorem left_part (g : z ≤ 0.8*j.D) :
        (∫ x in Iio j.S, backCharge (enc p l) j.b (j.b-z) x ∂source) ≤
            0.001*j.D*(phi (j.D-z)*Shape.mass j.S j.T) := by
    have d : 0 ≤ j.D := by linarith only [c.gap]
    have i : z-j.D ≤ 0 := by linarith only [g,d]
    have e := old_charge (f.stat.ordered_side l) f.density.1 f.first d
        (le_trans i (by norm_num : (0:ℝ) ≤ 0.8))
    rw [← f.actions.1,show j.D+j.B = j.b by unfold D; ring,
        show j.B-(z-j.D) = j.b-z by unfold D; ring,
        show phi (z-j.D) = phi (j.D-z) by rw [← phi_even,neg_sub]] at e
    have k : Real.exp (6*(z-j.D-1.8)) ≤ 0.00003 := by
        rw [← neg_neg (6*(z-j.D-1.8))]
        apply discount 10 0.8 <;> norm_num
        linarith
    have b := c.fall
    have y : Real.exp (-exponent j.S j.T) ≤ 0.00025 := by
        apply discount 8 0.32 <;> norm_num
        linarith
    have m := (div_le_iff₀ (survival_pos j.S)).mp ((survival_fall f.lo.le).trans y)
    have a : survival j.S ≤ 1.001*Shape.mass j.S j.T := by
        rw [Cal.mass_tail f.lo.le]
        linarith only [m,survival_pos j.S]
    have u : (j.D+6)*Real.exp (6*(z-j.D-1.8)) ≤ 2*j.D*0.00003 :=
        mul_le_mul (by linarith only [c.gap]) k (Real.exp_pos _).le (by positivity)
    refine e.trans ?_
    have p := mul_le_mul u a (survival_pos _).le (by positivity)
    have t : 0 ≤ j.D*Shape.mass j.S j.T := mul_nonneg d (source_Ioo f.lo).le
    linarith only [mul_le_mul_of_nonneg_right p (phi_pos (j.D-z)).le,
        mul_nonneg t (phi_pos (j.D-z)).le]

theorem strip_gain (i : 0 ≤ z) :
        (∫ x in Ioo j.S j.T, phi (j.b-z-enc p l x) ∂source) ≤
            2.86*(phi (j.D-z)*Shape.mass j.S j.T) := by
    let r := 25/(23*j.S)
    let k := j.D*23/13
    have a : 0 < j.S := by linarith only [c.Smin]
    have d : 0 < j.D := by linarith only [c.gap]
    have t : Scale j.S j.T r :=
        ⟨a,f.lo,(mul_div_cancel₀ (25:ℝ) (by positivity : 23*j.S ≠ 0)).symm.le⟩
    have b : r*k ≤ 0.65 := by
        unfold r k
        rw [div_mul_eq_mul_div,div_le_iff₀ (by positivity)]
        linarith only [c.maxD]
    have o : r*k < 1 := by linarith only [b]
    have g : 0 ≤ Shape.mass j.S j.T := (source_Ioo f.lo).le
    have u : (∫ x in Ioo j.S j.T, Real.exp (k*inc j.S x) ∂source) ≤
            2.86*Shape.mass j.S j.T := by
        refine (t.generating (by unfold k; positivity) o).trans ?_
        rw [div_le_iff₀ (sub_pos.mpr o)]
        linarith only [g,mul_le_mul_of_nonneg_left b g]
    rw [mul_left_comm]
    apply le_trans _ (mul_le_mul_of_nonneg_left u (phi_pos (j.D-z)).le)
    rw [← integral_const_mul]
    have m : Continuous (fun x => phi (j.D-z) * Real.exp (k*inc j.S x)) :=
        by unfold inc; exact continuous_const.mul (by fun_prop)
    apply integral_mono_ae (kernel_integrable (f.stat.ordered_side l).measurable _).integrableOn
        ((m.integrableOn_Icc).mono_set Ioo_subset_Icc_self)
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
    obtain ⟨y,_,v⟩ := (f.local_at x).2.2.1 hx
    rw [phi_exp (j.b-z-enc p l x),phi_exp (j.D-z),mul_assoc,← Real.exp_add]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    apply Real.exp_le_exp.mpr
    have b := mul_le_mul_of_nonneg_left v d.le
    have e := mul_nonneg i (sub_nonneg.mpr y)
    unfold k inc D
    unfold D at b
    linarith only [b,e,sq_nonneg (enc p l x-j.B)]

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u v : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

open SeventhTest

/-! Two different normalizations of the numerator. The first uses the
preceding group in the denominator and the second the later group. -/

theorem past_price {early : Bool} (f : Physical p l j early 13) (c : Prior j) (g : z ≤ 0.8*j.D) :
        (∫ x in Iio j.T, backCharge (enc p l) j.b (j.b-z) x ∂source) ≤
            0.001*j.D*(phi (j.D-z)*Shape.mass j.S j.T) +
            j.D*(∫ x in Ioo j.S j.T, phi (j.b-z-enc p l x) ∂source) := by
    have m := (f.stat.ordered_side l).measurable
    have i := charge_int m j.b (j.b-z)
    rw [← source_cut f.lo.le,integral_add_measure i.integrableOn i.integrableOn]
    refine add_le_add (left_part f c g) ?_
    rw [← integral_const_mul]
    refine integral_mono_ae i.integrableOn
        ((kernel_integrable m _).const_mul _).integrableOn ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
    exact mul_le_mul_of_nonneg_right (sub_le_sub_left ((f.local_at x).2.2.1 hx).1 j.b)
        (phi_pos _).le

variable (f : Physical p l j true 13) (c : j.Coarse (price p l j))
    (w : j.Broad) (h : ChainStep p l j.T j.V)

include f c w

theorem ratio_cap (g : z ≤ 0.8*j.D) :
        max (residue (dec p l) j.b z) 0 ≤ 1.001*j.D := by
    let p₀ := phi (j.D-z)*Shape.mass j.S j.T
    let p₁ := ∫ x in Ioo j.S j.T, phi (j.b-z-enc p l x) ∂source
    have a : 0 < p₀ := mul_pos (phi_pos _) (source_Ioo f.lo)
    have e : p₀ ≤ p₁ := prior_mass f c g
    have k : p₁ ≤ density (enc p l) (j.b-z) :=
        setIntegral_le_integral (kernel_integrable (f.stat.ordered_side l).measurable _)
            (.of_forall fun _ => (phi_pos _).le)
    have d : 0 < j.D := by linarith only [c.gap]
    apply positive_bound f (by positivity) (a.trans_le e) k
    refine (past_price f (.broad c w) g).trans ?_
    change 0.001*j.D*p₀+j.D*p₁ ≤ _
    linarith only [mul_le_mul_of_nonneg_left e d.le]

include h

theorem ratio_growth (i : 0 ≤ z) (g : z ≤ 0.8*j.D)
        (s : (tailMean p l j.T-j.b)*z ≤ x) :
        max (residue (dec p l) j.b z) 0 ≤
            2.861*j.D*Real.exp ((z-j.c)*j.D+(x+0.023)) := by
    have d : 0 < j.D := by linarith only [c.gap]
    have v := later_density f h s
    have r := mul_pos (phi_pos z) (survival_pos j.T)
    apply positive_bound f (by positivity) (mul_pos r (Real.exp_pos _)) v
    refine le_trans ((past_price f (.broad c w) g).trans (add_le_add le_rfl
        (mul_le_mul_of_nonneg_left (strip_gain f (.broad c w) i) d.le))) ?_
    rw [atoms f.lo d,show Real.exp ((z-j.c)*j.D+(x+0.023)) =
        Real.exp ((z-j.c)*j.D)*Real.exp (x+0.023) from Real.exp_add _ _,Real.exp_neg]
    field_simp
    exact le_of_eq (by ring)

theorem ratio_low (i : 0 ≤ z) (g : z ≤ 2.4) :
        max (residue (dec p l) j.b z) 0 ≤ 3.6*j.D*Real.exp ((z-2.6)*j.D) := by
    have d : 0 < j.D := by linarith only [w.gap]
    have t : tailMean p l j.T-j.b ≤ 0.055 := by
        rw [f.actions.2.2.1]
        linarith only [h.mean.2]
    have b : (tailMean p l j.T-j.b)*z ≤ 0.132 := by
        linarith only [mul_le_mul_of_nonneg_right t i,g]
    refine (ratio_growth f c w h i (by linarith only [g,w.gap]) b).trans ?_
    rw [Real.exp_add]
    have e := Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (sub_le_sub_left w.cross z) d.le)
    have k : Real.exp (0.132+0.023) ≤ 1.2 := by
        refine (Real.exp_bound_div_one_sub_of_interval (by norm_num) (by norm_num)).trans ?_
        norm_num
    have v := mul_le_mul e k (Real.exp_pos _).le (Real.exp_pos _).le
    linarith only [mul_le_mul_of_nonneg_left v d.le,
        mul_pos d (Real.exp_pos ((z-2.6)*j.D))]

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u v : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

open SeventhTest

variable (f : Physical p l j true 13) (c : j.Coarse (price p l j))
    (w : j.Broad) (h : ChainStep p l j.T j.V)

/-! Risk debit below 2.4. The positive half uses the Gaussian tangent
and an exponential integral. On the negative half monotonicity alone
suffices since the zero-displacement cap is small. -/

theorem phi_sharp : phi 0 ≤ 0.399 := by
    simp only [phi,gaussianPDFReal,NNReal.coe_one,sub_zero,zero_pow (by decide : 2 ≠ 0),
        neg_zero,zero_div,Real.exp_zero,mul_one]
    rw [inv_le_comm₀ (by positivity) (by norm_num),
        Real.le_sqrt (by norm_num) (by positivity)]
    linarith only [Real.pi_gt_d4]

def loss (z : ℝ) := 0.399*(3.6*8)^2*0.002289*wedge 2.4 13.6 z

theorem loss_int : Integrable loss volume := (wedge_int (by norm_num) _).const_mul _

theorem loss_bound : (∫ z, loss z) ≤ 0.004099 := by
    unfold loss
    rw [integral_const_mul,wedge_eq (by norm_num)]
    norm_num

theorem loss_pos (z : ℝ) : 0 ≤ loss z :=
    mul_nonneg (by norm_num) (wedge_pos _ _ _)

theorem eight (e : 8 ≤ x) (k : z ≤ 2.4) :
        3.6*x*Real.exp ((z-2.6)*x) ≤ 3.6*8*Real.exp ((z-2.6)*8) := by
    have a : x ≤ 8*Real.exp ((x-8)*(2.6-z)) := by
        refine le_trans ?_ (mul_le_mul_of_nonneg_left (Real.add_one_le_exp _) (by norm_num))
        linarith only [e,mul_nonneg (sub_nonneg.mpr e) (sub_nonneg.mpr k)]
    have v := mul_le_mul_of_nonneg_right a (Real.exp_pos ((z-2.6)*x)).le
    rw [mul_assoc,← Real.exp_add,show (x-8)*(2.6-z)+(z-2.6)*x = (z-2.6)*8 by ring] at v
    linarith only [v]

theorem loss_le (k : z ≤ 2.4) (a : 0 ≤ x) (e : x ≤ 3.6*8*Real.exp ((z-2.6)*8)) :
        phi z*((2.4-z)*x^2) ≤ loss z := by
    have b := pow_le_pow_left₀ a e 2
    have i : phi z*(3.6*8*Real.exp ((z-2.6)*8))^2 ≤
            0.399*(3.6*8)^2*0.002289*Real.exp (13.6*(z-2.4)) := by
        rw [phi_exp,mul_pow,show ∀ u : ℝ, Real.exp u ^ 2 = Real.exp (u+u)
            from fun u => by rw [sq,Real.exp_add],mul_mul_mul_comm,← Real.exp_add]
        have q : Real.exp (-(z^2/2)+((z-2.6)*8+(z-2.6)*8)) ≤
                0.002289*Real.exp (13.6*(z-2.4)) := by
            have d : Real.exp (-6.08) ≤ 0.002289 := by
                apply discount 6 0.08 <;> norm_num
            refine le_trans ?_ (mul_le_mul_of_nonneg_right d (Real.exp_pos _).le)
            rw [← Real.exp_add,Real.exp_le_exp]
            linarith only [sq_nonneg (z-2.4)]
        rw [mul_assoc (0.399*(3.6*8)^2)]
        exact mul_le_mul (mul_le_mul_of_nonneg_right phi_sharp (sq_nonneg _)) q
            (Real.exp_pos _).le (by norm_num)
    rw [loss,wedge,max_eq_left (sub_nonneg.mpr k)]
    have y := (mul_le_mul_of_nonneg_left b (phi_pos z).le).trans i
    linarith only [mul_le_mul_of_nonneg_right y (sub_nonneg.mpr k)]

theorem negative_loss :
        (∫ z, phi z*((2.4+max (-z) 0)*0.0001^2)) ≤ 0.000001 := by
    have m := moderate_id.positivePart
    have t : (∫ z, max (-z) 0 ∂noise) ≤ 0.4 :=
        (symmetric_integral m.measurable 1).trans_le positive_noise
    rw [← normal,integral_mul_const,integral_add (integrable_const _)
        (moderate_id.neg.positivePart.integrable 0 1),Moments.constant]
    linarith only [t]

/-! The scalar debit for the broad interval bounds the positive part
of the risk. Use the stronger negative-part prices after jump six. -/

theorem debit_int :
        Integrable (fun z => phi z*((2.4+max (-z) 0)*0.0001^2)) volume :=
    normal_int ((((moderate_const 2.4).add moderate_id.neg.positivePart).mul
        (moderate_const _)).integrable 0 1)

include f c w h

theorem cover (z : ℝ) :
        phi z*((2.4-z)*max (residue (dec p l) j.b z) 0 ^ 2) ≤
            loss z + phi z*((2.4+max (-z) 0)*0.0001^2) := by
    have k := mul_nonneg (phi_pos z).le (mul_nonneg (show 0 ≤ 2.4+max (-z) 0 by
        linarith only [le_max_right (-z) 0]) (sq_nonneg (0.0001:ℝ)))
    rcases le_total 2.4 z with a|a
    · exact le_trans (mul_nonpos_of_nonneg_of_nonpos (phi_pos _).le
          (mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr a) (sq_nonneg _)))
          (add_nonneg (loss_pos _) k)
    rcases le_total 0 z with b|b
    · exact (loss_le a (le_max_right _ _) ((ratio_low f c w h b a).trans (eight w.gap a))).trans
          (le_add_of_nonneg_right k)
    have q : Real.exp (((0:ℝ)-2.6)*8) ≤ 0.000003 := by
        rw [← neg_neg (((0:ℝ)-2.6)*8)]
        apply discount 13 0 <;> norm_num
    have v := (ratio_low f c w h le_rfl (by norm_num)).trans (eight w.gap (by norm_num))
    have r : max (residue (dec p l) j.b z) 0 ≤ 0.0001 :=
        (max_le_max (residue_mono f.stat l j.b b) le_rfl).trans
            (by linarith only [q,v])
    apply le_trans _ (le_add_of_nonneg_left (loss_pos z))
    rw [max_eq_left (neg_nonneg.mpr b),← sub_eq_add_neg]
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (le_max_right _ _) r 2) (sub_nonneg.mpr a)) (phi_pos _).le

theorem debit : let R := residue (dec p l) j.b
        (2.4-factor j.D)*pos R ≤ (∫ z, bill R (factor j.D) z ∂noise)+0.0041 := by
    let R := residue (dec p l) j.b
    have m : Moderate R := residue_mod (f.stat.side_mod l) _
    have i : Integrable (fun z => (2.4-z)*max (R z) 0 ^ 2) noise :=
        (((moderate_const _).sub moderate_id).mul m.positivePart.sq).integrable 0 1
    have e := integral_mono (normal_int i) (loss_int.add debit_int) (cover f c w h)
    rw [← normal,integral_add' loss_int debit_int] at e
    have t := bill_int m (factor j.D)
    change (2.4-factor j.D)*pos R ≤ (∫ z, bill R (factor j.D) z ∂noise)+0.0041
    apply le_trans _ (add_le_add_left (show (∫ z, (2.4-z)*max (R z) 0 ^ 2 ∂noise) ≤ 0.0041
        by linarith only [e,loss_bound,negative_loss]) _)
    rw [pos,← integral_const_mul,← integral_add t i]
    exact le_of_eq (integral_congr_ae (.of_forall fun x => by unfold bill; ring))

theorem cost_bound (d : 6.55 ≤ j.length) (s : Allowance j.T 6.55 a b) :
        (2.4-2/2.9)*(price p l j-a) ≤
            0.08*j.h+b+2/2.9*(0.0053*Real.sqrt (0.1*j.h+0.04))+0.0041 := by
    have k : factor j.D ≤ 2/2.9 := by
        apply (Window.decreasing w.gap).trans
        norm_num [factor]
    have n := (negative_bounds f h (by norm_num) d s).1
    have r : price p l j-a ≤ pos (residue (dec p l) j.b) := by
        linarith only [total f,n]
    have v : 0 ≤ pos (residue (dec p l) j.b) := integral_nonneg fun _ => sq_nonneg _
    have i := available f h c (by norm_num) d s
    have y := debit f c w h
    linarith only [r,i,y,mul_le_mul_of_nonneg_right k v,
        mul_le_mul_of_nonneg_right k (Real.sqrt_nonneg (0.1*j.h+0.04))]

theorem cost (d : 6.55 ≤ j.length) : price p l j ≤ 0.052*j.h := by
    rcases w.start with ⟨m,n⟩|m
    · have e : Real.sqrt (0.1*j.h+0.04) ≤ 0.17*j.h := by
          rw [Real.sqrt_le_iff]
          constructor
          · linarith only [n]
          nlinarith only [n,sq_nonneg (j.h-4)]
      linarith only [e,n,cost_bound f c w h d (long_bill m)]
    have e : Real.sqrt (0.1*j.h+0.04) ≤ 0.2*j.h := by
        rw [Real.sqrt_le_iff]
        constructor
        · linarith only [w.offset]
        nlinarith only [w.offset,sq_nonneg (j.h-3.1)]
    linarith only [e,w.offset,cost_bound f c w h d (far_bill m)]

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u v : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

open SeventhTest

variable (f : Physical p l j true 13) (c : j.Coarse (price p l j))
    (w : j.Broad) (h : ChainStep p l j.T j.V)

/-! In the remote observation region combine the posterior density
inequality with the Gaussian mass of one unit of source. The central
region instead uses the scaled first moment. -/

theorem survival_unit (a : 0 ≤ T) :
        Real.exp (-3-((T+1)^2/50)) ≤ survival T := by
    have b : Real.exp (-3) ≤ sourcePDF 0 := by
        refine le_trans (b := 1/13) ?_ ?_
        · apply discount 3 0 <;> norm_num
        simp only [sourcePDF,gaussianPDFReal,NNReal.coe_ofNat,sub_zero,zero_pow (by decide : 2 ≠ 0),
            neg_zero,zero_div,Real.exp_zero,mul_one,← one_div]
        apply one_div_le_one_div_of_le (by positivity)
        exact Real.sqrt_le_iff.mpr ⟨by norm_num,by linarith only [Real.pi_lt_d2]⟩
    have g : Shape.mass T (T+1) ≤ survival T := by
        rw [Cal.mass_tail (by linarith)]
        exact sub_le_self _ (survival_pos _).le
    apply le_trans _ g
    rw [Shape.mass_integral]
    let c := Real.exp (-3-((T+1)^2/50))
    have q : ∫ _x in Ioo T (T+1), c = c := by
        simp [Real.volume_real_Ioo]
    apply le_trans q.symm.le
    apply setIntegral_mono_on (integrable_const _)
        (integrable_gaussianPDFReal _ _).integrableOn measurableSet_Ioo
    intro x hx
    change c ≤ sourcePDF x
    unfold c
    rw [sub_eq_add_neg,Real.exp_add,sourcePDF_exp]
    exact mul_le_mul b (Real.exp_le_exp.mpr (neg_le_neg
        (div_le_div_of_nonneg_right (pow_le_pow_left₀ (a.trans hx.1.le) hx.2.le 2)
            (by norm_num)))) (Real.exp_pos _).le (sourcePDF_pos _).le

include f c w h

theorem distant (s : j.T ≤ 26*j.D) (g : 0.8*j.D ≤ z) :
        max (residue (dec p l) j.b z) 0 ≤ 10*z := by
    have u : 6.4 ≤ z := by linarith only [g,w.gap]
    have a : 0 ≤ j.T := by linarith only [c.Tlow]
    have v := (later_base f h z).trans
        (density_upper (f.stat.ordered_side l).measurable _)
    have y := (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left (survival_unit a) (phi_pos z).le)
        (Real.exp_pos _).le).trans v
    have b : 0 ≤ z := by linarith only [u]
    rw [max_eq_left b,phi_exp z,phi_exp (j.b-z-posterior (enc p l) (j.b-z)),
        mul_assoc (phi 0),mul_assoc (phi 0),mul_le_mul_iff_right₀ (phi_pos _),
        ← Real.exp_add,← Real.exp_add,Real.exp_le_exp,← f.stat.side_bayes] at y
    have e : j.T+1 ≤ 33*z := by linarith only [u,g,s]
    refine max_le ?_ (by positivity)
    rw [residue]
    by_contra! k
    have r : 9*z ≤ j.b-z-dec p l (j.b-z) := by linarith only [k]
    linarith only [y,pow_le_pow_left₀ (by positivity : 0 ≤ j.T+1) e 2,
        pow_le_pow_left₀ (by positivity : 0 ≤ 9*z) r 2,sq_nonneg (z-6.4),u]

def peak (D c : ℝ) := c-1.45/D

theorem central (s : 6.55 ≤ j.length) (a : j.c ≤ j.D/2) (i : 0 ≤ z) (k : z ≤ j.c) :
        max (residue (dec p l) j.b z) 0 ≤
            j.D*Real.exp (j.D*(z-peak j.D j.c)) := by
    have t : 0 < j.T := by linarith only [c.Tlow]
    have d : 0 < j.D := by linarith only [w.gap]
    have e : 0 ≤ tailMean p l j.T-j.b := by rw [f.actions.2.2.1]; exact sub_nonneg.mpr h.mean.1
    have r : (tailMean p l j.T-j.b)*z ≤ 0.327 := by
        apply le_of_mul_le_mul_left _ t
        have g := mul_le_mul_of_nonneg_right (scaled_mean f h c s) i
        linarith only [g,k,a,c.maxD,f.lo,c.Tlow]
    refine (ratio_growth f c w h i (by linarith only [k,a,d]) r).trans ?_
    have m : 2.861 ≤ Real.exp 1.1 := by
        refine le_trans ?_ (Real.sum_le_exp_of_nonneg (by norm_num : (0:ℝ) ≤ 1.1) 5)
        norm_num [Finset.sum_range_succ,Nat.factorial]
    rw [mul_comm (2.861:ℝ),mul_assoc]
    apply mul_le_mul_of_nonneg_left _ d.le
    refine (mul_le_mul_of_nonneg_right m (Real.exp_pos _).le).trans ?_
    rw [← Real.exp_add,Real.exp_le_exp,peak]
    linarith only [mul_div_cancel₀ (1.45:ℝ) d.ne']

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u v : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

/-! Exact integrals for the exponential tangent before the peak, the
linear Gaussian price after it and the remote cubic remainder. -/

def ramp (t k z : ℝ) := (Iio t).indicator (fun x => Real.exp (k*(x-t))) z
def linear (t z : ℝ) := (Ici t).indicator (fun x => phi x*x) z
def cubic (t z : ℝ) := (Ici t).indicator (fun x => phi x*x^3) z

theorem ramp_area (i : 0 < k) (t : ℝ) : (∫ z, ramp t k z) = 1/k := by
    have a := Real.integral_rpow_mul_exp_neg_mul_Ioi (by norm_num : (0:ℝ) < 1) i
    simp only [Real.Gamma_one,Real.rpow_one,sub_self,Real.rpow_zero,mul_one,one_mul] at a
    rw [← integral_sub_left_eq_self _ volume t]
    have h (z : ℝ) : ramp t k (t-z) =
            (Ioi (0:ℝ)).indicator (fun x => Real.exp (-(k*x))) z := by
        simp only [ramp,indicator,mem_Iio,mem_Ioi,sub_lt_self_iff]
        rw [sub_right_comm,sub_self,zero_sub,mul_neg]
    simp only [h,integral_indicator measurableSet_Ioi,a]

theorem ramp_int (i : 0 < k) (t : ℝ) : Integrable (ramp t k) volume := by
    by_contra h
    exact (show 1/k ≠ 0 by positivity) ((ramp_area i t).symm.trans (integral_undef h))

theorem linear_int (t : ℝ) : Integrable (linear t) volume :=
    (normal_int (moderate_id.integrable 0 1)).indicator measurableSet_Ici

theorem linear_area (t : ℝ) : (∫ z, linear t z) = phi t := by
    have d (x : ℝ) (_ : x ∈ Ici t) : HasDerivAt (fun y => -phi y) (phi x*x) x := by
        apply (phi_deriv _).neg.congr_deriv
        ring
    have l : Tendsto (fun x => -phi x) atTop (𝓝 0) := by
        simpa only [mul_one,neg_zero] using (decay (moderate_const 1)).neg
    have i : IntegrableOn (fun x => phi x*x) (Ioi t) volume :=
        (normal_int (moderate_id.integrable 0 1)).integrableOn
    unfold linear
    rw [integral_indicator measurableSet_Ici,integral_Ici_eq_integral_Ioi,
        integral_Ioi_of_hasDerivAt_of_tendsto' d i l,zero_sub,neg_neg]

theorem cubic_int (t : ℝ) : Integrable (cubic t) volume :=
    (normal_int ((moderate_pow 3).integrable 0 1)).indicator measurableSet_Ici

theorem cubic_area (t : ℝ) : (∫ z, cubic t z) = phi t*(t^2+2) := by
    have d (x : ℝ) (_ : x ∈ Ici t) : HasDerivAt (fun y => -(phi y*(y^2+2)))
            (phi x*x^3) x := by
        apply ((phi_deriv _).mul (((hasDerivAt_id' _).pow 2).add_const 2)).neg.congr_deriv
        norm_num
        ring
    have l : Tendsto (fun x => -(phi x*(x^2+2))) atTop (𝓝 0) := by
        simpa only [neg_zero] using (decay (moderate_id.sq.add (moderate_const 2))).neg
    have i : IntegrableOn (fun x => phi x*x^3) (Ioi t) volume :=
        (normal_int ((moderate_pow 3).integrable 0 1)).integrableOn
    unfold cubic
    rw [integral_indicator measurableSet_Ici,integral_Ici_eq_integral_Ioi,
        integral_Ioi_of_hasDerivAt_of_tendsto' d i l,zero_sub,neg_neg]

theorem cubic_bound : 100*(∫ z, cubic 6.4 z) ≤ 0.000003 := by
    have g : Real.exp (-(6.4^2/2)) ≤ 0.0000000013 := by
        apply discount 20 0.48 <;> norm_num
    rw [cubic_area,phi_exp]
    linarith only [mul_le_mul phi_price g (Real.exp_pos _).le (by norm_num)]

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u v : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

variable {D m : ℝ}

/-! Three regions of the upper moment bound. The tangent and the
constant price meet at c minus 1.45/D. -/

def estimate (D m z : ℝ) :=
    (1.001*D)^2*(m*phi m*ramp m (2*D-m) z + linear m z) + 100*cubic 6.4 z

theorem prime (p : 0 ≤ m) (z : ℝ) :
        0 ≤ ramp m (2*D-m) z ∧ 0 ≤ linear m z ∧ 0 ≤ cubic 6.4 z := by
    refine ⟨?_,?_,?_⟩
    · exact indicator_nonneg (fun _ _ => (Real.exp_pos _).le) _
    · exact indicator_nonneg (fun x h => mul_nonneg (phi_pos x).le
          (p.trans (mem_Ici.mp h))) _
    exact indicator_nonneg (fun x h => mul_nonneg (phi_pos x).le
        (pow_nonneg (by linarith only [mem_Ici.mp h]) _)) _

theorem estimate_pos (p : 0 ≤ m) (D z : ℝ) : 0 ≤ estimate D m z := by
    obtain ⟨a,b,c⟩ := prime (D := D) p z
    have i := phi_pos m
    unfold estimate
    positivity

theorem before_peak (d : 0 ≤ D) (p : 0 ≤ z) (q : z < m)
        (g : 0 ≤ x) (r : x ≤ D*Real.exp (D*(z-m))) :
        phi z*(max z 0*x^2) ≤ estimate D m z := by
    have i := p.trans q.le
    have w : x ≤ 1.001*D*Real.exp (D*(z-m)) :=
        r.trans (mul_le_mul_of_nonneg_right (by linarith) (Real.exp_pos _).le)
    obtain ⟨_,b,c⟩ := prime (D := D) i z
    have t := mul_le_mul (show max z 0 ≤ m by rw [max_eq_left p]; exact q.le)
        (pow_le_pow_left₀ g w 2) (sq_nonneg _) i
    refine (mul_le_mul_of_nonneg_left t (phi_pos _).le).trans ?_
    rw [estimate,ramp,indicator_of_mem (mem_Iio.mpr q)]
    apply le_trans _ (le_add_of_nonneg_right (mul_nonneg (by norm_num) c))
    apply le_trans _ (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right b) (sq_nonneg _))
    have a : phi z * Real.exp (D*(z-m))^2 ≤ phi m * Real.exp ((2*D-m)*(z-m)) := by
        rw [phi_exp z,phi_exp m,mul_assoc,mul_assoc (phi 0),mul_le_mul_iff_right₀ (phi_pos _),
            sq (Real.exp _),← Real.exp_add,← Real.exp_add,← Real.exp_add,Real.exp_le_exp]
        linarith only [sq_nonneg (z-m)]
    linarith only [mul_le_mul_of_nonneg_left a (show 0 ≤ (1.001*D)^2*m by positivity)]

theorem after_peak (p : 0 ≤ m) (q : m ≤ z) (g : 0 ≤ x) (r : x ≤ 1.001*D) :
        phi z*(max z 0*x^2) ≤ estimate D m z := by
    obtain ⟨a,_,c⟩ := prime (D := D) p z
    have y := p.trans q
    rw [estimate,linear,indicator_of_mem (mem_Ici.mpr q),max_eq_left y]
    apply le_trans _ (le_add_of_nonneg_right (mul_nonneg (by norm_num) c))
    have i := phi_pos m
    apply le_trans _ (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (by positivity))
        (sq_nonneg _))
    linarith only [mul_le_mul_of_nonneg_left (pow_le_pow_left₀ g r 2)
        (mul_nonneg (phi_pos z).le y)]

theorem past_peak (p : 0 ≤ m) (q : 6.4 ≤ z) (g : 0 ≤ x) (r : x ≤ 10*z) :
        phi z*(max z 0*x^2) ≤ estimate D m z := by
    obtain ⟨a,b,_⟩ := prime (D := D) p z
    have y : 0 ≤ z := by linarith
    have i := phi_pos m
    rw [estimate,cubic,indicator_of_mem (mem_Ici.mpr q),max_eq_left y]
    apply le_trans _ (le_add_of_nonneg_left (by positivity))
    linarith only [mul_le_mul_of_nonneg_left (pow_le_pow_left₀ g r 2)
        (mul_nonneg (phi_pos z).le y)]

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u v : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

open SeventhTest

variable (f : Physical p l j true 13) (c : j.Coarse (price p l j))
    (w : j.Broad) (h : ChainStep p l j.T j.V)

/-! Uniform far-crossing test for the later cuts. No additional
moment, tail or quadrature premise is needed here. -/

theorem peak_phi (d : 0 < x) (g : y ≤ x/2) : phi (peak x y) ≤ 2.07*phi y := by
    have b : Real.exp 0.725 ≤ 2.07 := by
        refine (Real.exp_bound' (by norm_num) (by norm_num) (n := 6) (by norm_num)).trans ?_
        norm_num [Finset.sum_range_succ,Nat.factorial]
    have e := mul_le_mul_of_nonneg_right g (show 0 ≤ 1.45/x by positivity)
    rw [phi_exp,phi_exp y,mul_left_comm]
    apply mul_le_mul_of_nonneg_left _ (phi_pos 0).le
    apply le_trans _ (mul_le_mul_of_nonneg_right b (Real.exp_pos _).le)
    rw [← Real.exp_add,Real.exp_le_exp,peak]
    linarith only [e,mul_div_cancel₀ (1.45:ℝ) d.ne',sq_nonneg (1.45/x)]

theorem estimate_area (d : 0 < x) (g : y ≤ x/2) :
        Integrable (estimate x (peak x y)) volume ∧
        (∫ z, estimate x (peak x y) z) ≤ 2.78*x^2*phi y+0.000003 := by
    let m := peak x y
    have h : m ≤ x/2 := (sub_le_self _ (by positivity : 0 ≤ 1.45/x)).trans g
    have v : 0 < 2*x-m := by linarith
    have a := (ramp_int v m).const_mul (m*phi m)
    have b := linear_int m
    have c := (cubic_int 6.4).const_mul 100
    refine ⟨((a.add b).const_mul _).add c,?_⟩
    change (∫ z, estimate x m z) ≤ _
    unfold estimate
    have j : Integrable (fun z => m*phi m*ramp m (2*x-m) z + linear m z) volume :=
        a.add b
    rw [integral_add (j.const_mul _) c,integral_const_mul,integral_const_mul,
        integral_add a b,integral_const_mul,ramp_area v,linear_area]
    apply add_le_add _ cubic_bound
    have e : m*phi m*(1/(2*x-m)) ≤ phi m/3 := by
        rw [← div_eq_mul_one_div,div_le_iff₀ v]
        linarith only [mul_le_mul_of_nonneg_right h (phi_pos m).le]
    have k : phi m ≤ 2.07*phi y := peak_phi d g
    have u : m*phi m*(1/(2*x-m))+phi m ≤ 2.76*phi y := by linarith only [e,k]
    linarith only [mul_le_mul_of_nonneg_left u (sq_nonneg (1.001*x)),
        mul_nonneg (sq_nonneg x) (phi_pos y).le]

include f c w h

theorem envelope (s : 6.55 ≤ j.length) (t : j.T ≤ 26*j.D)
        (a : j.c ≤ j.D/2) (z : ℝ) :
        phi z*(max z 0*max (residue (dec p l) j.b z) 0 ^ 2) ≤
            estimate j.D (peak j.D j.c) z := by
    have d : 0 < j.D := by linarith only [w.gap]
    have u : peak j.D j.c ≤ j.c := sub_le_self _ (by positivity)
    have q : 0 ≤ peak j.D j.c := by
        rw [peak,sub_nonneg,div_le_iff₀ d]
        linarith only [mul_le_mul w.cross w.gap (by norm_num) (by linarith only [w.cross])]
    rcases le_total z 0 with g|g
    · rw [max_eq_right g,zero_mul,mul_zero]
      exact estimate_pos q _ _
    rcases lt_or_ge z (peak j.D j.c) with e|e
    · exact before_peak d.le g e (le_max_right _ _) (central f c w h s a g (e.le.trans u))
    rcases le_total z (0.8*j.D) with b|b
    · exact after_peak q e (le_max_right _ _) (ratio_cap f c w b)
    exact past_peak q (by linarith only [w.gap,b]) (le_max_right _ _) (distant f c w h t b)

theorem remote (s : 6.55 ≤ j.length) (r : 0.38*j.D ≤ j.h) (t : j.T ≤ 26*j.D)
        (a : j.c ≤ j.D/2) : 0.003 < j.D*phi j.c := by
    have d : 0 < j.D := by linarith only [w.gap]
    obtain ⟨i,y⟩ := estimate_area d a
    have m := residue_mod (f.stat.side_mod l) j.b
    have k := normal_int ((moderate_id.positivePart.mul m.positivePart.sq).integrable 0 1)
    have e := (integral_mono k i (envelope f c w h s t a)).trans y
    rw [← normal] at e
    have v := (negative_bounds f h (by norm_num) s (long_bill c.Tlow)).1
    have b : Real.sqrt (neg (residue (dec p l) j.b)) ≤ 0.0855 :=
        Real.sqrt_le_iff.mpr ⟨by norm_num,by linarith only [v]⟩
    apply lt_of_mul_lt_mul_left _ d.le
    linarith only [r,b,e,spent f,w.gap]

end Budget

end Lateral

end

end Witsenhausen.Anchor

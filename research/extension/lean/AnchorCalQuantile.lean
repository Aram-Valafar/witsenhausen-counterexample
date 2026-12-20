import AnchorCalDebit

/-! Gaussian rank calculus. The first-moment primitive is convex as a
function of probability. Its tangent comparison and the signs of the
oriented increments work for either ordering of a moving endpoint. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

variable {a b s t : ℝ}

theorem prob_integral (a b : ℝ) : (∫ x in a..b, sourcePDF x) = F b-F a := by
    have h (x y : ℝ) (e : x ≤ y) : (∫ v in x..y, sourcePDF v) = F y-F x := by
        have k := source_integral (S := Ioo x y) measurableSet_Ioo (fun _ => 1)
        rw [setIntegral_const,smul_eq_mul,mul_one] at k
        simp only [mul_one] at k
        rw [intervalIntegral.integral_of_le e,← Measure.restrict_congr_set Ioo_ae_eq_Ioc,
            ← k,← mass_eq e]
        rfl
    rcases le_total a b with p|p
    · exact h _ _ p
    rw [intervalIntegral.integral_symm,h _ _ p,neg_sub]

theorem F_deriv (x : ℝ) : HasDerivAt F (sourcePDF x) x := by
    have j := (intervalIntegral.integral_hasDerivAt_right
        (sourcePDF_cont.intervalIntegrable 0 x) (sourcePDF_cont.stronglyMeasurableAtFilter _ _)
        sourcePDF_cont.continuousAt).add_const (F 0)
    simp_rw [prob_integral,sub_add_cancel] at j
    exact j

theorem F_tail (x : ℝ) : F x = 1-survival x := by
    haveI := no_atoms
    have h := prob_compl_eq_one_sub (μ := source) (measurableSet_Ioi (a := x))
    rw [compl_Ioi] at h
    unfold F survival
    rw [show source.real (Iio x) = source.real (Iic x) from
        congrArg ENNReal.toReal (measure_congr Iio_ae_eq_Iic)]
    rw [measureReal_def,h,ENNReal.toReal_sub_of_le (prob_le_one (μ := source))
        ENNReal.one_ne_top,ENNReal.toReal_one,measureReal_def]

theorem mass_tail (e : a ≤ b) : mass a b = survival a - survival b := by
    rw [mass_eq e,F_tail,F_tail]
    ring

theorem Q_cont (h : a < b) : Continuous (Q a b) := by
    rw [continuous_iff_continuousAt]
    intro x
    have c : Continuous (fun t => F (Q a b t)) := by
        simp_rw [Q_prob h]
        unfold clip
        fun_prop
    apply tendsto_order.mpr
    exact ⟨fun y e => (c.continuousAt.eventually (lt_mem_nhds (F_strict e))).mono
        fun _ j => F_strict.lt_iff_lt.mp j,
        fun y e => (c.continuousAt.eventually (gt_mem_nhds (F_strict e))).mono
        fun _ j => F_strict.lt_iff_lt.mp j⟩

theorem Q_zero (h : a < b) : Q a b 0 = a := by
    apply F_strict.injective
    rw [Q_prob h,clip_id (left_mem_Icc.mpr zero_le_one),zero_mul,add_zero]

theorem Q_one (h : a < b) : Q a b 1 = b := by
    apply F_strict.injective
    rw [Q_prob h,clip_id (right_mem_Icc.mpr zero_le_one),one_mul,mass_eq h.le,add_sub_cancel]

def speed (a b t : ℝ) := mass a b / sourcePDF (Q a b t)

theorem Q_deriv (h : a < b) (p : t ∈ Ioo (0:ℝ) 1) :
        HasDerivAt (Q a b) (speed a b t) t := by
    have m : 0 < mass a b := source_Ioo h
    have j := ((F_deriv (Q a b t)).sub_const (F a)).div_const (mass a b)
    have w := (div_pos (sourcePDF_pos (Q a b t)) m).ne'
    rw [speed,← inv_div]
    apply HasDerivAt.of_local_left_inverse (Q_cont h).continuousAt j w
    filter_upwards [Ioo_mem_nhds p.1 p.2] with x hx
    rw [Q_prob h,clip_id (Ioo_subset_Icc_self hx),add_sub_cancel_left,
        mul_div_cancel_right₀ _ m.ne']

theorem speed_cont (h : a < b) : Continuous (speed a b) :=
    continuous_const.div (sourcePDF_cont.comp (Q_cont h)) (fun _ => (sourcePDF_pos _).ne')

theorem speed_pos (h : a < b) (t : ℝ) : 0 < speed a b t :=
    div_pos (source_Ioo h) (sourcePDF_pos _)

theorem Q_arc (h : a < b) : Arc (Q a b) a b :=
    ⟨(Q_cont h).measurable,fun x _ => Q_in h x,fun _ _ => (Q_cont h).continuousAt⟩

def L (x : ℝ) := -25*sourcePDF x
def J (x : ℝ) := 25*F x-25*x*sourcePDF x

theorem L_deriv (x : ℝ) : HasDerivAt L (x*sourcePDF x) x := by
    apply ((sourcePDF_deriv x).const_mul (-25)).congr_deriv
    ring

theorem J_deriv (x : ℝ) : HasDerivAt J (x^2*sourcePDF x) x := by
    apply (((F_deriv x).const_mul 25).sub
        (((hasDerivAt_id' x).const_mul 25).mul (sourcePDF_deriv x))).congr_deriv
    ring

def bend (x y : ℝ) := L y - L x - x*(F y-F x)

theorem bend_nn (x y : ℝ) : 0 ≤ bend x y := by
    let f (z : ℝ) := L z-x*F z
    have d (z : ℝ) : HasDerivAt f ((z-x)*sourcePDF z) z :=
        ((L_deriv z).sub ((F_deriv z).const_mul x)).congr_deriv (by ring)
    have j : Continuous f := continuous_iff_continuousAt.mpr fun z => (d z).continuousAt
    have p : f x ≤ f y := by
        rcases le_total x y with h|h
        · have m : MonotoneOn f (Ici x) := monotoneOn_of_deriv_nonneg (convex_Ici _)
              j.continuousOn (fun z _ => (d z).differentiableAt.differentiableWithinAt)
              (fun z hz => (d z).deriv.symm ▸ mul_nonneg
                  (sub_nonneg.mpr (mem_Ici.mp (interior_subset hz))) (sourcePDF_pos z).le)
          exact m left_mem_Ici h h
        have m : AntitoneOn f (Iic x) := antitoneOn_of_deriv_nonpos (convex_Iic _)
            j.continuousOn (fun z _ => (d z).differentiableAt.differentiableWithinAt)
            (fun z hz => (d z).deriv.symm ▸ mul_nonpos_of_nonpos_of_nonneg
                (sub_nonpos.mpr (mem_Iic.mp (interior_subset hz))) (sourcePDF_pos z).le)
        exact m h right_mem_Iic h
    unfold bend
    unfold f at p
    linarith only [p]

end Cal

end

end Witsenhausen.Anchor

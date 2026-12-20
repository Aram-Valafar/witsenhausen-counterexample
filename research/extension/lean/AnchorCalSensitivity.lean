import AnchorCalPath

/-! Scalar variance tests for endpoint velocities. Concavity of the
Gaussian density in probability coordinates follows from the same two
tangent inequalities used in the movement calculation. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

variable {a b t : ℝ}

theorem density_chord (h : a < b) (p : t ∈ Ioo (0:ℝ) 1) :
        (1-t)*sourcePDF a + t*sourcePDF b ≤ sourcePDF (Q a b t) := by
    have l := mul_nonneg (sub_nonneg.mpr p.2.le) (bend_nn (Q a b t) a)
    have r := mul_nonneg p.1.le (bend_nn (Q a b t) b)
    unfold bend L at l r
    rw [Q_prob h,clip_id (Ioo_subset_Icc_self p),mass_eq h.le] at l r
    linarith only [l,r]

def sensitivity (left : Bool) (a b t : ℝ) :=
    (if left then 1-t else t) * speed a b t

def distTo (left : Bool) (a b : ℝ) :=
    if left then avg (Q a b)-a else b-avg (Q a b)

def edge (left : Bool) (a b : ℝ) := if left then a else b

theorem sens_cont (h : a < b) (i : Bool) : Continuous (sensitivity i a b) := by
    have j := speed_cont h
    unfold sensitivity
    split <;> fun_prop

theorem sens_mean (h : a < b) (i : Bool) :
        avg (sensitivity i a b) = distTo i a b := by
    cases i
    · have p := (Q_smooth h).affine 0 1
      simp only [Q_one h,Q_zero h,mul_zero,zero_add,mul_one,sub_zero,one_mul] at p
      have g : sensitivity false a b = fun t => speed a b t*t := by
          ext; simp [sensitivity,mul_comm]
      rw [g]
      change cross (speed a b) (fun t => t) = b-avg (Q a b)
      linarith only [p]
    have p := (Q_smooth h).affine 1 0
    simp only [Q_one h,Q_zero h,mul_zero,add_zero,mul_one,zero_sub,neg_mul,one_mul] at p
    have g : sensitivity true a b = fun t => speed a b t*(1-t) := by
        ext; simp [sensitivity,mul_comm]
    rw [g]
    change cross (speed a b) (fun t => 1-t) = avg (Q a b)-a
    linarith only [p]

theorem sens_bounds (h : a < b) (i : Bool) (p : t ∈ Ioo (0:ℝ) 1) :
        sensitivity i a b t ∈ Icc 0 (mass a b/sourcePDF (edge i a b)) ∧
            sensitivity i a b t ≤ speed a b t := by
    let w := if i then 1-t else t
    have j : w ∈ Icc (0:ℝ) 1 := by
        unfold w
        split <;> constructor <;> linarith [p.1,p.2]
    have d : w * sourcePDF (edge i a b) ≤ sourcePDF (Q a b t) := by
        apply le_trans _ (density_chord h p)
        cases i
        · exact le_add_of_nonneg_left (mul_nonneg (sub_nonneg.mpr p.2.le) (sourcePDF_pos _).le)
        exact le_add_of_nonneg_right (mul_nonneg p.1.le (sourcePDF_pos _).le)
    have v := speed_pos h t
    refine ⟨⟨mul_nonneg j.1 v.le,?_⟩,mul_le_of_le_one_left v.le j.2⟩
    change w*(mass a b/sourcePDF (Q a b t)) ≤ _
    rw [← mul_div_assoc,div_le_div_iff₀ (sourcePDF_pos _) (sourcePDF_pos _)]
    linarith only [mul_le_mul_of_nonneg_left d (show 0 ≤ mass a b from (source_Ioo h).le)]

theorem sens_var (h : a < b) (i : Bool) :
        variance (sensitivity i a b) ≤ distTo i a b *
            (mass a b/sourcePDF (edge i a b)-distTo i a b) := by
    let z := mass a b / sourcePDF (edge i a b)
    have p := small_cont (sens_cont h i)
    have j : avg (fun t => (sensitivity i a b t)^2) ≤
            avg (fun t => z*sensitivity i a b t) := by
        apply integral_mono_ae (p.pow 2).int ((small_const z).mul p).int
        filter_upwards [uniform_ae] with t ht
        obtain ⟨l,r⟩ := (sens_bounds h i ht).1
        rw [pow_two]
        exact mul_le_mul_of_nonneg_right r l
    rw [avg_scale,sens_mean h] at j
    rw [variance,sens_mean h]
    unfold z at j
    linarith only [j]

theorem speed_second (h : a < b) :
        avg (fun t => speed a b t^2) = mass a b * ∫ x in a..b, 1/sourcePDF x := by
    let f (x : ℝ) := 1/sourcePDF x^2
    have c : Continuous f := continuous_const.div (sourcePDF_cont.pow 2)
        (fun x => (sq_pos_of_pos (sourcePDF_pos x)).ne')
    have j := Q_push h c.measurable
    rw [source_integral measurableSet_Ioo] at j
    have e : (fun x => sourcePDF x*f x) = fun x => 1/sourcePDF x := by
        ext x
        unfold f
        have := (sourcePDF_pos x).ne'
        field_simp
    rw [e,Measure.restrict_congr_set Ioo_ae_eq_Ioc,← intervalIntegral.integral_of_le h.le] at j
    rw [j,← mul_assoc,← avg,← avg_scale]
    apply avg_congr
    intro x
    simp only [speed,f,pow_two,mul_one_div,div_mul_div_comm]

def invChord (a b x : ℝ) := Real.exp ((x-a)*(a+b)/50)/sourcePDF a

theorem endpoint_chord (a b : ℝ) :
        invChord a b a = 1/sourcePDF a ∧ invChord a b b = 1/sourcePDF b := by
    refine ⟨by simp [invChord],?_⟩
    rw [invChord,div_eq_div_iff (sourcePDF_pos _).ne' (sourcePDF_pos _).ne',one_mul,
        sourcePDF_exp b,sourcePDF_exp a,mul_left_comm,← Real.exp_add]
    congr 2
    ring

theorem inverse_upper {x : ℝ} (q : x ∈ Icc a b) :
        1/sourcePDF x ≤ invChord a b x := by
    rw [invChord,div_le_div_iff₀ (sourcePDF_pos _) (sourcePDF_pos _),one_mul,sourcePDF_exp a,
        sourcePDF_exp x,mul_left_comm,← Real.exp_add]
    apply mul_le_mul_of_nonneg_left _ (sourcePDF_pos _).le
    exact Real.exp_le_exp.mpr (by
        linarith only [mul_nonneg (sub_nonneg.mpr q.1) (sub_nonneg.mpr q.2)])

theorem inverse_second (h : a < b) (i : Bool)
        (q : 0 < (if i then -(a+b) else a+b)) :
        avg (fun t => speed a b t^2) ≤
            mass a b*50/((if i then -(a+b) else a+b)*sourcePDF (edge i a b)) := by
    have c : Continuous (invChord a b) := by unfold invChord; fun_prop
    have r : Continuous (fun x => 1/sourcePDF x) :=
        continuous_const.div sourcePDF_cont (fun _ => (sourcePDF_pos _).ne')
    have j := intervalIntegral.integral_mono_on (μ := volume) h.le (r.intervalIntegrable a b)
        (c.intervalIntegrable a b) (fun _ => inverse_upper)
    have d (x : ℝ) : HasDerivAt (invChord a b) ((a+b)/50*invChord a b x) x := by
        apply ((((((hasDerivAt_id' x).sub_const a).mul_const (a+b)).div_const 50).exp).div_const
            (sourcePDF a)).congr_deriv
        unfold invChord
        ring
    have l := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := a) (b := b) (fun x _ => d x)
        ((continuous_const.mul c).intervalIntegrable a b)
    rw [intervalIntegral.integral_const_mul,(endpoint_chord a b).1,(endpoint_chord a b).2] at l
    rw [speed_second h,mul_div_assoc,div_mul_eq_div_div_swap]
    apply mul_le_mul_of_nonneg_left (j.trans _) (show 0 ≤ mass a b from (source_Ioo h).le)
    rw [le_div_iff₀ q]
    cases i <;> simp only [Bool.false_eq_true,if_true,if_false,edge]
    · rw [show (50:ℝ)/sourcePDF b = 50*(1/sourcePDF b) by ring]
      linarith only [l,one_div_pos.mpr (sourcePDF_pos a)]
    rw [show (50:ℝ)/sourcePDF a = 50*(1/sourcePDF a) by ring]
    linarith only [l,one_div_pos.mpr (sourcePDF_pos b)]

def span (i : Bool) (a b : ℝ) := if i then -(a+b) else a+b

def testVariance (i : Bool) (a b : ℝ) :=
    let d := distTo i a b
    let cap := mass a b / sourcePDF (edge i a b)
    if 0 < span i a b then min (d*(cap-d)) (cap*50/span i a b-d^2)
    else d*(cap-d)

theorem variance_bound (h : a < b) (i : Bool) :
        variance (sensitivity i a b) ≤ testVariance i a b := by
    have l := sens_var h i
    unfold testVariance
    dsimp only
    split
    next p =>
        refine le_min l ?_
        have m := small_cont (sens_cont h i)
        have k := small_cont (speed_cont h)
        have j : avg (fun t => sensitivity i a b t ^2) ≤ avg (fun t => speed a b t ^2) := by
            apply integral_mono_ae (m.pow 2).int (k.pow 2).int
            filter_upwards [uniform_ae] with t ht
            exact pow_le_pow_left₀ (sens_bounds h i ht).1.1 (sens_bounds h i ht).2 _
        rw [variance,sens_mean h]
        apply sub_le_sub_right
        refine (j.trans (inverse_second h i p)).trans_eq ?_
        unfold span
        ring
    exact l

end Cal

end

end Witsenhausen.Anchor

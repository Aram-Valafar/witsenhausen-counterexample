import AnchorClamp

/-! Leibniz rule with a moving upper endpoint. Joint continuity
controls the extra interval on either side of the fixed endpoint. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral

open Asymptotics

variable {f f' : ℝ → ℝ → ℝ} {b : ℝ → ℝ} {t u : ℝ}

theorem at_edge (h : Continuous (uncurry f)) (g : HasDerivAt b u t) :
        HasDerivAt (fun s => ∫ x in b t..b s, f s x) (u*f t (b t)) t := by
    rw [hasDerivAt_iff_isLittleO]
    have w : (fun s => ∫ x in b t..b s, f s x-f t (b t)) =o[𝓝 t] (fun s => b s-b t) := by
        rw [isLittleO_iff]
        intro c e
        obtain ⟨δ,m,k⟩ := Metric.continuousAt_iff.mp (h.continuousAt (x := (t,b t))) c e
        filter_upwards [Metric.ball_mem_nhds t m,g.continuousAt (Metric.ball_mem_nhds (b t) m)]
            with s hs hb
        rw [Real.norm_eq_abs (b s-b t)]
        apply intervalIntegral.norm_integral_le_of_norm_le_const
        intro x hx
        apply le_of_lt
        rw [← dist_eq_norm]
        change dist (uncurry f (s,x)) (uncurry f (t,b t)) < c
        apply k
        rw [Prod.dist_eq,max_lt_iff]
        refine ⟨hs,?_⟩
        change dist x (b t) < δ
        have i : dist (b s) (b t) < δ := hb
        rw [Real.dist_eq,abs_lt] at i ⊢
        rcases mem_uIcc.mp (uIoc_subset_uIcc hx) with ⟨j,l⟩|⟨j,l⟩ <;>
            constructor <;> linarith
    have y := w.trans_isBigO g.differentiableAt.isBigO_sub
    have z := hasDerivAt_iff_isLittleO.mp (g.mul_const (f t (b t)))
    refine (y.add z).congr' ?_ (Eventually.of_forall fun _ => rfl)
    filter_upwards with s
    have p : Continuous (f s) := h.comp (continuous_const.prodMk continuous_id)
    simp only [intervalIntegral.integral_same,sub_zero,smul_eq_mul]
    rw [intervalIntegral.integral_sub (p.intervalIntegrable _ _) intervalIntegrable_const,
        intervalIntegral.integral_const,smul_eq_mul]
    ring

theorem fixed_limit (h : Continuous (uncurry f)) (k : Continuous (uncurry f'))
        (a : ∀ s x, HasDerivAt (fun r => f r x) (f' s x) s) (v : 0 ≤ u) (t : ℝ) :
        HasDerivAt (fun s => ∫ x in (0:ℝ)..u, f s x) (∫ x in (0:ℝ)..u, f' t x) t := by
    obtain ⟨C,e⟩ := ((isCompact_Icc (a := t-1) (b := t+1)).prod
        (isCompact_Icc (a := (0:ℝ)) (b := u))).exists_bound_of_continuousOn k.continuousOn
    have w (s : ℝ) : Continuous (f s) := h.comp (continuous_const.prodMk continuous_id)
    have y : Continuous (f' t) := k.comp (continuous_const.prodMk continuous_id)
    simp only [intervalIntegral.integral_of_le v]
    refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le (F := f) (F' := f') (x₀ := t)
        (μ := volume.restrict (Ioc 0 u)) (by norm_num : (0:ℝ) < 1)
        (.of_forall fun s => (w s).aestronglyMeasurable)
        ((w t).integrableOn_Icc.mono_set Ioc_subset_Icc_self)
        y.aestronglyMeasurable ?_ (integrable_const C) (.of_forall fun x s _ => a s x)).2
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
    intro s hs
    rw [Metric.mem_ball,Real.dist_eq,abs_lt] at hs
    exact e (s,x) ⟨show s ∈ Icc (t-1) (t+1) by constructor <;> linarith,
        Ioc_subset_Icc_self hx⟩

theorem moving_limit (h : Continuous (uncurry f)) (k : Continuous (uncurry f'))
        (a : ∀ s x, HasDerivAt (fun r => f r x) (f' s x) s)
        (g : HasDerivAt b u t) (v : 0 ≤ b t) :
        HasDerivAt (fun s => ∫ x in (0:ℝ)..b s, f s x)
            ((∫ x in (0:ℝ)..b t, f' t x)+u*f t (b t)) t := by
    refine ((fixed_limit h k a v t).add (at_edge h g)).congr_of_eventuallyEq ?_
    filter_upwards with s
    have p : Continuous (f s) := h.comp (continuous_const.prodMk continuous_id)
    exact (intervalIntegral.integral_add_adjacent_intervals
        (p.intervalIntegrable _ _) (p.intervalIntegrable _ _)).symm

end Lateral

namespace Lateral

namespace Weight

variable {u v f g : ℝ → ℝ} {L : ℝ}

/-! Order of expectations from the pointwise likelihood determinant.
The same two integrations will give the covariance sign. -/

def size (u : ℝ → ℝ) (L : ℝ) := ∫ x in (0:ℝ)..L, u x

def sum (u : ℝ → ℝ) (L : ℝ) (f : ℝ → ℝ) := ∫ x in (0:ℝ)..L, f x*u x

def mean (u : ℝ → ℝ) (L : ℝ) (f : ℝ → ℝ) := sum u L f/size u L

structure Positive (u : ℝ → ℝ) (L : ℝ) : Prop where
    len : 0 < L
    cont : Continuous u
    pos : ∀ x, 0 < u x

theorem Positive.mass (p : Positive u L) : 0 < size u L :=
    intervalIntegral.integral_pos p.len p.cont.continuousOn (fun x _ => (p.pos x).le)
        ⟨0,left_mem_Icc.mpr p.len.le,p.pos _⟩

theorem compare (l : 0 ≤ L) (a : Continuous u) (b : Continuous v)
        (m : MonotoneOn f (Icc 0 L))
        (odds : ∀ x ∈ Icc (0:ℝ) L, ∀ y ∈ Icc (0:ℝ) L, x ≤ y → u y*v x ≤ u x*v y) :
        sum u L f * size v L ≤ size u L * sum v L f := by
    have i : IntervalIntegrable f volume 0 L :=
        MonotoneOn.intervalIntegrable (by rwa [uIcc_of_le l])
    have j := i.mul_continuousOn a.continuousOn
    have k := i.mul_continuousOn b.continuousOn
    have r (x : ℝ) (ex : x ∈ Icc 0 L) :
            sum u L f*v x + size v L*(f x*u x) ≤ size u L*(f x*v x) + sum v L f*u x := by
        unfold size sum
        rw [← intervalIntegral.integral_mul_const,← intervalIntegral.integral_mul_const,
            ← intervalIntegral.integral_mul_const,← intervalIntegral.integral_mul_const,
            ← intervalIntegral.integral_add (j.mul_const _)
                ((b.intervalIntegrable _ _).mul_const _),
            ← intervalIntegral.integral_add ((a.intervalIntegrable _ _).mul_const _)
                (k.mul_const _)]
        apply intervalIntegral.integral_mono_on l
            ((j.mul_const _).add ((b.intervalIntegrable _ _).mul_const _))
            (((a.intervalIntegrable _ _).mul_const _).add (k.mul_const _))
        intro y ey
        rcases le_total x y with e|e
        · linarith only [mul_nonneg (sub_nonneg.mpr (m ex ey e))
            (sub_nonneg.mpr (odds x ex y ey e))]
        linarith only [mul_nonneg (sub_nonneg.mpr (m ey ex e))
            (sub_nonneg.mpr (odds y ey x ex e))]
    have w := intervalIntegral.integral_mono_on l
        (((b.intervalIntegrable _ _).const_mul _).add (j.const_mul _))
        ((k.const_mul _).add ((a.intervalIntegrable _ _).const_mul _)) r
    rw [intervalIntegral.integral_add ((b.intervalIntegrable _ _).const_mul _) (j.const_mul _),
        intervalIntegral.integral_add (k.const_mul _) ((a.intervalIntegrable _ _).const_mul _),
        intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,
        intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul] at w
    unfold sum size at *
    linarith only [w]

theorem dom (a : Positive u L) (b : Positive v L) (m : MonotoneOn f (Icc 0 L))
        (odds : ∀ x ∈ Icc (0:ℝ) L, ∀ y ∈ Icc (0:ℝ) L, x ≤ y → u y*v x ≤ u x*v y) :
        mean u L f ≤ mean v L f := by
    rw [mean,mean,div_le_div_iff₀ a.mass b.mass,mul_comm (sum v L _)]
    exact compare a.len.le a.cont b.cont m odds

theorem covariance (a : Positive u L) (c : Continuous g)
        (m : MonotoneOn f (Icc 0 L)) (n : MonotoneOn g (Icc 0 L)) :
        mean u L f * mean u L g ≤ mean u L (fun x => f x*g x) := by
    have r := compare a.len.le a.cont (c.mul a.cont) m (fun x hx y hy h => by
        linarith only [mul_le_mul_of_nonneg_right (n hx hy h) (mul_pos (a.pos x) (a.pos y)).le])
    rw [mean,mean,mean,div_mul_div_comm,div_le_div_iff₀
        (mul_pos a.mass a.mass) a.mass]
    have e : sum (fun x => g x*u x) L f = sum u L (fun x => f x*g x) := by
        simp only [sum,mul_assoc]
    have i : size (fun x => g x*u x) L = sum u L g := rfl
    rw [e,i] at r
    linarith only [mul_le_mul_of_nonneg_right r a.mass.le]

end Weight

end Lateral

namespace Lateral

namespace Weight

variable {u v f g : ℝ → ℝ} {L : ℝ}

variable (p : Positive u L)

/-! Expectation inequalities for a positive finite-interval weight. -/

include p

theorem const (r : ℝ) : mean u L (fun _ => r) = r := by
    rw [mean,sum,intervalIntegral.integral_const_mul,← size,mul_div_cancel_right₀ _ p.mass.ne']

theorem mono (c : Continuous f) (e : Continuous g)
        (w : ∀ x ∈ Icc 0 L, f x ≤ g x) : mean u L f ≤ mean u L g :=
    div_le_div_of_nonneg_right (intervalIntegral.integral_mono_on p.len.le
        ((c.mul p.cont).intervalIntegrable _ _) ((e.mul p.cont).intervalIntegrable _ _)
        (fun x i => mul_le_mul_of_nonneg_right (w x i) (p.pos x).le)) p.mass.le

theorem nonneg (w : ∀ x ∈ Icc 0 L, 0 ≤ f x) : 0 ≤ mean u L f :=
    div_nonneg (intervalIntegral.integral_nonneg p.len.le
        (fun x i => mul_nonneg (w x i) (p.pos x).le)) p.mass.le

theorem abs_le (c : Continuous f) (e : MonotoneOn g (Icc 0 L))
        (w : ∀ x ∈ Icc 0 L, |f x| ≤ g x) : |mean u L f| ≤ mean u L g := by
    have k : IntervalIntegrable g volume 0 L :=
        MonotoneOn.intervalIntegrable (by rwa [uIcc_of_le p.len.le])
    rw [mean,mean,abs_div,abs_of_pos p.mass]
    apply div_le_div_of_nonneg_right _ p.mass.le
    refine (intervalIntegral.abs_integral_le_integral_abs p.len.le).trans
        (intervalIntegral.integral_mono_on p.len.le ((c.mul p.cont).intervalIntegrable _ _).abs
        (k.mul_continuousOn p.cont.continuousOn) ?_)
    intro x hx
    rw [abs_mul,abs_of_pos (p.pos x)]
    exact mul_le_mul_of_nonneg_right (w x hx) (p.pos x).le

theorem add (a : Continuous f) (b : Continuous g) :
        mean u L (fun x => f x+g x) = mean u L f+mean u L g := by
    simp only [mean,sum,add_mul,intervalIntegral.integral_add
        ((a.mul p.cont).intervalIntegrable 0 L) ((b.mul p.cont).intervalIntegrable 0 L),add_div]

theorem sub (a : Continuous f) (b : Continuous g) :
        mean u L (fun x => f x-g x) = mean u L f-mean u L g := by
    simp only [mean,sum,sub_mul,intervalIntegral.integral_sub
        ((a.mul p.cont).intervalIntegrable 0 L) ((b.mul p.cont).intervalIntegrable 0 L),sub_div]

omit p in
theorem scale (c : ℝ) (f : ℝ → ℝ) :
        mean u L (fun x => c*f x) = c*mean u L f := by
    simp only [mean,sum,mul_assoc,intervalIntegral.integral_const_mul,mul_div_assoc]

omit p in
theorem congr {f g : ℝ → ℝ} (h : ∀ x, f x = g x) : mean u L f = mean u L g :=
    congrArg (mean u L) (funext h)

theorem endpoint (a : Positive v L)
        (h : ∀ x ∈ Icc (0:ℝ) L, u L*v x ≤ u x*v L) :
        u L/size u L ≤ v L/size v L := by
    rw [div_le_div_iff₀ p.mass a.mass,mul_comm (v L),size,size,
        ← intervalIntegral.integral_const_mul,← intervalIntegral.integral_mul_const]
    exact intervalIntegral.integral_mono_on p.len.le
        ((a.cont.intervalIntegrable _ _).const_mul _)
        ((p.cont.intervalIntegrable _ _).mul_const _) h

end Weight

end Lateral

namespace Lateral.Ribbon

open Weight

variable {f g : ℝ → ℝ} {R L y x z : ℝ}

/-! Comparison of a tilted band with the exponential density. The
rate is allowed to be negative on the finite interval. -/

def weight (R y : ℝ) (f : ℝ → ℝ) (x : ℝ) :=
    sourcePDF (R+x)*Real.exp (y*f x-(f x)^2/2)

def mass (R L y : ℝ) (f : ℝ → ℝ) := size (weight R y f) L

def shift (R L y : ℝ) (f : ℝ → ℝ) := mean (weight R y f) L f

def β (R y : ℝ) := R/25-max y 0/23

def density (R y x : ℝ) := Real.exp (-β R y*x)

def upper (R L y : ℝ) := mean (density R y) L

@[fun_prop] theorem weight_cont (R y : ℝ) (c : Continuous f) : Continuous (weight R y f) := by
    unfold weight
    fun_prop

theorem wt_pos (R y : ℝ) (a : 0 < L) (c : Continuous f) : Positive (weight R y f) L :=
    ⟨a,weight_cont R y c,fun _ => mul_pos (sourcePDF_pos _) (Real.exp_pos _)⟩

theorem den_pos (R y : ℝ) (a : 0 < L) : Positive (density R y) L :=
    ⟨a,by unfold density; fun_prop,fun _ => Real.exp_pos _⟩

theorem tilt_le (c : Flat f) (u : 0 ≤ x) (i : x ≤ z) (y : ℝ) :
        y*f z-(f z)^2/2-(y*f x-(f x)^2/2) ≤ max y 0/23*(z-x) := by
    have e := c.ordered i
    have w := c.slope z x
    rw [abs_of_nonneg (sub_nonneg.mpr e),abs_of_nonneg (sub_nonneg.mpr i)] at w
    have g := (c.cap u).1
    have a := mul_le_mul_of_nonneg_right (le_max_left y 0) (sub_nonneg.mpr e)
    have b := mul_le_mul_of_nonneg_left w (le_max_right y 0)
    linarith only [a,b,pow_le_pow_left₀ g e 2]

theorem ratio (R y : ℝ) (c : Flat f) (u : 0 ≤ x) (i : x ≤ z) :
        weight R y f z*density R y x ≤ weight R y f x*density R y z := by
    simp only [weight,density,sourcePDF_exp (R+z),sourcePDF_exp (R+x),β,mul_assoc,← Real.exp_add]
    apply mul_le_mul_of_nonneg_left _ (sourcePDF_pos _).le
    rw [Real.exp_le_exp]
    linarith only [tilt_le c u i y,pow_le_pow_left₀ u i 2]

theorem dom_mean (R y : ℝ) (a : 0 < L) (c : Flat f) (e : MonotoneOn g (Icc 0 L)) :
        mean (weight R y f) L g ≤ upper R L y g :=
    dom (wt_pos _ _ a c.cont) (den_pos _ _ a) e fun _ i _ _ o => ratio _ _ c i.1 o

theorem endpoint_mean (R y : ℝ) (a : 0 < L) (c : Flat f) :
        weight R y f L/mass R L y f ≤ density R y L/size (density R y) L :=
    endpoint (wt_pos _ _ a c.cont) (den_pos _ _ a) fun _ i => ratio _ _ c i.1 i.2

theorem shift_range (R y : ℝ) (a : 0 < L) (c : Flat f) :
        0 ≤ shift R L y f ∧ shift R L y f ≤ f L ∧
        shift R L y f ≤ upper R L y (fun x => x/23) := by
    have p := wt_pos R y a c.cont
    refine ⟨nonneg p (fun x i => (c.cap i.1).1),?_,?_⟩
    · exact (mono p c.cont continuous_const (fun _ i => c.ordered i.2)).trans_eq
          (const p (f L))
    exact (mono p c.cont (continuous_id'.div_const _) (fun x i => (c.cap i.1).2)).trans
        (dom_mean R y a c fun x _ z _ i => div_le_div_of_nonneg_right i (by norm_num))

/-! The exact likelihood score in a moving finite interval, with
its signed boundary term included before normalization. -/

structure Frame where
    start : ℝ
    span : ℝ
    obs : ℝ

structure Reading where
    total : ℝ
    m : ℝ

def read (w : Frame) (f : ℝ → ℝ) : Reading :=
    ⟨mass w.start w.span w.obs f,shift w.start w.span w.obs f⟩

def score (w v : Frame) (f g : ℝ → ℝ) (x : ℝ) :=
    -(w.start+x)*v.start/25+(w.obs-f x)*g x+v.obs*f x

def law (w : Frame) (f : ℝ → ℝ) := weight w.start w.obs f

def boundary (w : Frame) (f : ℝ → ℝ) :=
    law w f w.span / (read w f).total

def offset (w : Frame) (f : ℝ → ℝ) (x : ℝ) := f x-(read w f).m

structure Change where
    log : ℝ
    dm : ℝ

def change (w v : Frame) (f g : ℝ → ℝ) : Change :=
    let E := mean (law w f) w.span
    let e := v.span*boundary w f
    ⟨E (score w v f g)+e,
        E (fun x => g x + offset w f x * score w v f g x)+e*offset w f w.span⟩

variable {w v : Frame}

theorem law_pos (p : 0 < w.span) (a : Continuous f) : Positive (law w f) w.span :=
    wt_pos _ _ p a

theorem total_pos (p : 0 < w.span) (a : Continuous f) : 0 < (read w f).total :=
    (law_pos p a).mass

@[fun_prop] theorem law_cont (w : Frame) (a : Continuous f) : Continuous (law w f) :=
    weight_cont _ _ a

@[fun_prop] theorem score_cont (w v : Frame) (a : Continuous f) (b : Continuous g) :
        Continuous (score w v f g) := by
    unfold score
    fun_prop

@[fun_prop] theorem offset_cont (w : Frame) (a : Continuous f) : Continuous (offset w f) :=
    a.sub continuous_const

def Drift (r : ℝ → Frame) (v : Frame) (t : ℝ) : Prop :=
    HasDerivAt (fun s => (r s).start) v.start t ∧
    HasDerivAt (fun s => (r s).span) v.span t ∧
    HasDerivAt (fun s => (r s).obs) v.obs t

variable {r : ℝ → Frame} {F : ℝ → ℝ → ℝ} {t : ℝ}

theorem law_deriv (i : Drift r v t) (x : ℝ)
        (h : HasDerivAt (fun s => F s x) (g x) t) :
        HasDerivAt (fun s => law (r s) (F s) x)
            (score (r t) v (F t) g x*law (r t) (F t) x) t := by
    have y := ((i.2.2.mul h).sub ((h.pow 2).div_const 2)).exp
    have a := (sourcePDF_deriv ((r t).start+x)).comp t (i.1.add_const x)
    apply (a.mul y).congr_deriv
    simp only [law,weight,score,Pi.sub_apply,Pi.mul_apply,Pi.pow_apply,comp_apply]
    ring

theorem law_joint (i : ∀ t, Drift r v t) (a : Continuous (uncurry F)) :
        Continuous (uncurry fun s => law (r s) (F s)) := by
    have j : Continuous (fun s => (r s).start) := continuous_iff_continuousAt.mpr
        (fun s => (i s).1.continuousAt)
    have k : Continuous (fun s => (r s).obs) := continuous_iff_continuousAt.mpr
        (fun s => (i s).2.2.continuousAt)
    exact (sourcePDF_cont.comp ((j.comp continuous_fst).add continuous_snd)).mul
        (((k.comp continuous_fst).mul a).sub ((a.pow 2).div_const 2)).rexp

theorem score_joint (i : ∀ t, Drift r v t) (a : Continuous (uncurry F)) (b : Continuous g) :
        Continuous (uncurry fun s => score (r s) v (F s) g) := by
    have j : Continuous (fun s => (r s).start) := continuous_iff_continuousAt.mpr
        (fun s => (i s).1.continuousAt)
    have k : Continuous (fun s => (r s).obs) := continuous_iff_continuousAt.mpr
        (fun s => (i s).2.2.continuousAt)
    exact (((((j.comp continuous_fst).add continuous_snd).neg.mul continuous_const).div_const
        25).add (((k.comp continuous_fst).sub a).mul (b.comp continuous_snd))).add
            (continuous_const.mul a)

end Lateral.Ribbon

namespace Lateral.Ribbon

open Weight

variable {f g : ℝ → ℝ} {R L y x z : ℝ}

variable {w v : Frame} {r : ℝ → Frame} {F : ℝ → ℝ → ℝ} {t : ℝ}

/-! Differentiate both moments on the actual moving band. The
normalization subtracts the full score, including the moving-cut mass. -/

structure Transport (r : ℝ → Frame) (v : Frame) (F : ℝ → ℝ → ℝ) (g : ℝ → ℝ) : Prop where
    frame : ∀ t, Drift r v t
    cont : Continuous (uncurry F)
    speed : Continuous g
    point : ∀ s x, HasDerivAt (fun t => F t x) (g x) s

theorem Transport.slice (h : Transport r v F g) (t : ℝ) : Continuous (F t) :=
    h.cont.comp (continuous_const.prodMk continuous_id)

theorem Transport.total (h : Transport r v F g) (i : 0 < (r t).span) :
        HasDerivAt (fun s => (read (r s) (F s)).total)
            (sum (law (r t) (F t)) (r t).span (score (r t) v (F t) g)+
            v.span*law (r t) (F t) (r t).span) t :=
    moving_limit (f := fun s => law (r s) (F s))
        (f' := fun s x => score (r s) v (F s) g x*law (r s) (F s) x)
        (law_joint h.frame h.cont)
        ((score_joint h.frame h.cont h.speed).mul (law_joint h.frame h.cont))
        (fun s x => law_deriv (h.frame s) _ (h.point s x)) (h.frame t).2.1 i.le

theorem Transport.sum (h : Transport r v F g) (i : 0 < (r t).span) :
        HasDerivAt (fun s => Weight.sum (law (r s) (F s)) (r s).span (F s))
            (Weight.sum (law (r t) (F t)) (r t).span
                (fun x => g x+F t x*score (r t) v (F t) g x)+
            v.span*(F t (r t).span*law (r t) (F t) (r t).span)) t := by
    let f := fun s x => F s x*law (r s) (F s) x
    let u := fun s x => (g x+F s x*score (r s) v (F s) g x)*law (r s) (F s) x
    have k := law_joint h.frame h.cont
    apply moving_limit (f := f) (f' := u) (h.cont.mul k)
        (((h.speed.comp continuous_snd).add (h.cont.mul
            (score_joint h.frame h.cont h.speed))).mul k) _ (h.frame t).2.1 i.le
    intro s x
    apply ((h.point s x).mul (law_deriv (h.frame s) _ (h.point s x))).congr_deriv
    unfold u
    ring

theorem Transport.log (h : Transport r v F g) (i : 0 < (r t).span) :
        HasDerivAt (fun s => Real.log (read (r s) (F s)).total)
            (change (r t) v (F t) g).log t := by
    apply ((h.total i).log (total_pos i (h.slice t)).ne').congr_deriv
    simp only [change,boundary,read,mean,mass,law,add_div,mul_div_assoc]

theorem center_sum (w v : Frame) (a : Continuous f) (b : Continuous g) :
        sum (law w f) w.span (fun x => g x + offset w f x * score w v f g x) =
        sum (law w f) w.span (fun x => g x + f x * score w v f g x) -
        (read w f).m*sum (law w f) w.span (score w v f g) := by
    have i := score_cont w v a b
    have j := law_cont w a
    unfold sum
    rw [← intervalIntegral.integral_const_mul,← intervalIntegral.integral_sub
        (((b.add (a.mul i)).mul j).intervalIntegrable _ _)
        (((i.mul j).intervalIntegrable _ _).const_mul _)]
    congr 1
    funext x
    unfold offset
    ring

theorem Transport.mean (h : Transport r v F g) (i : 0 < (r t).span) :
        HasDerivAt (fun s => (read (r s) (F s)).m)
            (change (r t) v (F t) g).dm t := by
    have p := total_pos i (h.slice t)
    apply ((h.sum i).div (h.total i) p.ne').congr_deriv
    simp only [change,Weight.mean,center_sum (r t) v (h.slice t) h.speed,boundary]
    unfold offset
    change 0 < size (law (r t) (F t)) (r t).span at p
    rw [show (read (r t) (F t)).m = Weight.sum (law (r t) (F t)) (r t).span
        (F t)/size (law (r t) (F t)) (r t).span from rfl,
        show (read (r t) (F t)).total = size (law (r t) (F t)) (r t).span from rfl]
    field_simp
    ring

/-! Centering the likelihood and action derivatives. In particular
the two second moments have a definite sign. -/

def avg (w : Frame) (f : ℝ → ℝ) := mean (law w f) w.span

def cov (w : Frame) (f g : ℝ → ℝ) :=
    avg w f (fun x => f x*g x) - (read w f).m*avg w f g

def drive (w : Frame) (f g : ℝ → ℝ) (x : ℝ) := (w.obs-f x)*g x

def flow (w : Frame) (f g : ℝ → ℝ) (x : ℝ) :=
    (1+offset w f x*(w.obs-f x))*g x

theorem logarithm (w v : Frame) (a : Continuous f) (b : Continuous g) (p : 0 < w.span) :
        (change w v f g).log =
        -(w.start+avg w f id)*v.start/25 + avg w f (drive w f g) +
        v.obs*(read w f).m + v.span*boundary w f := by
    have i := law_pos p a
    have y : Continuous (drive w f g) := (continuous_const.sub a).mul b
    have h : score w v f g = fun x =>
            (((-w.start*v.start/25)+(-v.start/25)*id x)+drive w f g x)+v.obs*f x := by
        funext x
        unfold drive score
        simp only [id]
        ring
    have j := continuous_const (y := -w.start*v.start/25) |>.add
        ((continuous_const (y := -v.start/25)).mul (continuous_id (X := ℝ)))
    simp only [change,h,Weight.add i (j.add y) (continuous_const.mul a),
        Weight.add i j y,Weight.add i continuous_const (continuous_const.mul continuous_id),
        Weight.scale,Weight.const i,avg]
    rw [show (read w f).m = mean (law w f) w.span f from rfl]
    ring

theorem velocity_id (w v : Frame) (a : Continuous f) (b : Continuous g) (p : 0 < w.span) :
        (change w v f g).dm =
        avg w f (flow w f g)-v.start/25*cov w f id + v.obs*cov w f f+
            v.span*boundary w f*(f w.span-(read w f).m) := by
    have i := law_pos p a
    have y : Continuous (flow w f g) := by unfold flow; fun_prop
    have o := offset_cont w a
    have j : Continuous (fun x => v.obs*(offset w f x*f x)) := continuous_const.mul (o.mul a)
    have k : Continuous (fun x => v.start/25*(offset w f x*id x)) :=
        continuous_const.mul (o.mul continuous_id)
    have m : Continuous (fun x => -w.start*v.start/25*offset w f x) :=
        continuous_const.mul o
    have h : (fun x => g x + offset w f x*score w v f g x) = fun x =>
            flow w f g x-v.start/25*(offset w f x*id x)+v.obs*(offset w f x*f x)+
            (-w.start*v.start/25)*offset w f x := by
        funext x
        unfold score flow offset
        simp only [id]
        ring
    have u (q : ℝ → ℝ) (c : Continuous q) :
            avg w f (fun x => offset w f x*q x) = cov w f q := by
        unfold cov avg offset
        simp only [sub_mul,Weight.sub i (a.mul c) (continuous_const.mul c),Weight.scale]
    have z : avg w f (offset w f) = 0 := by
        unfold avg offset
        rw [Weight.sub i a continuous_const,Weight.const i]
        exact sub_self _
    simp only [change,h,Weight.add i ((y.sub k).add j) m,Weight.add i (y.sub k) j,
        Weight.sub i y k,Weight.scale]
    unfold avg at u z ⊢
    rw [u id continuous_id,u f a,z,mul_zero,add_zero]
    rfl

theorem cov_nonneg (a : Flat f) (p : 0 < w.span) (b : Continuous g)
        (c : MonotoneOn g (Icc 0 w.span)) : 0 ≤ cov w f g :=
    sub_nonneg.mpr (covariance (law_pos p a.cont) b (a.ordered.monotoneOn _) c)

/-! The only speed functions in the numerical band tests are the
three fixed scalar allowances at the current and preceding branches. -/

inductive Lane
    | here | previous | fifth

def Lane.cap (i : Lane) (x : ℝ) :=
    match i with
    | .here => hereCap x
    | .previous => hereCap x/24
    | .fifth => fifthCap x

theorem Lane.le (i : Lane) {x z : ℝ} (h : x ≤ z) : i.cap x ≤ i.cap z := by
    have u : hereCap x ≤ hereCap z := by
        unfold hereCap extraCap
        have k : min x 8 ≤ min z 8 := min_le_min h le_rfl
        split_ifs <;> linarith
    cases i
    · exact u
    · exact div_le_div_of_nonneg_right u (by norm_num)
    change fifthCap x ≤ fifthCap z
    unfold fifthCap
    split_ifs <;> linarith

theorem Lane.nonneg (i : Lane) (e : 0 ≤ x) : 0 ≤ i.cap x := by
    have u : 0 ≤ i.cap 0 := by
        cases i <;> norm_num [Lane.cap,hereCap,fifthCap,extraCap]
    exact u.trans (i.le e)

def driftCap (y : ℝ) (i : Lane) (x : ℝ) := (|y|+x/23)*i.cap x

def speedCap (y m : ℝ) (i : Lane) (x : ℝ) :=
    (1+(x/23+m)*(|y|+x/23))*i.cap x

theorem abs_trace (a : Flat f) (e : 0 ≤ x) : |y-f x| ≤ |y|+x/23 := by
    refine (abs_sub _ _).trans ?_
    rw [abs_of_nonneg (a.cap e).1]
    exact add_le_add le_rfl (a.cap e).2

theorem mean_sign (p : 0 < w.span) (a : Flat f) : 0 ≤ (read w f).m :=
    (shift_range _ _ p a).1

theorem drive_le (p : 0 < w.span) (a : Flat f) (b : Continuous g) {i : Lane}
        (u : ∀ x ∈ Icc 0 w.span, |g x| ≤ i.cap x) :
        |avg w f (drive w f g)| ≤ upper w.start w.span w.obs (driftCap w.obs i) := by
    have m : MonotoneOn (driftCap w.obs i) (Icc 0 w.span) := by
        intro x hx z _ k
        exact mul_le_mul (add_le_add le_rfl (div_le_div_of_nonneg_right k (by norm_num)))
            (i.le k) (i.nonneg hx.1)
            (add_nonneg (abs_nonneg _) (div_nonneg (hx.1.trans k) (by norm_num)))
    refine (Weight.abs_le (law_pos p a.cont) ((continuous_const.sub a.cont).mul b) m ?_).trans
        (dom_mean _ _ p a m)
    intro x e
    rw [abs_mul]
    exact mul_le_mul (abs_trace a e.1) (u x e) (abs_nonneg _)
        (add_nonneg (abs_nonneg _) (div_nonneg e.1 (by norm_num)))

theorem flow_le (p : 0 < w.span) (a : Flat f) (b : Continuous g) {i : Lane}
        (u : ∀ x ∈ Icc 0 w.span, |g x| ≤ i.cap x) :
        |avg w f (flow w f g)| ≤ upper w.start w.span w.obs (speedCap w.obs (read w f).m i) := by
    have y := mean_sign p a
    have m : MonotoneOn (speedCap w.obs (read w f).m i) (Icc 0 w.span) := by
        intro x hx z _ k
        have hz := hx.1.trans k
        have hx' := hx.1
        unfold speedCap
        have t := i.nonneg hx'
        gcongr
        exact i.le k
    have r : Continuous (flow w f g) := by
        have := a.cont
        unfold flow
        fun_prop
    refine (Weight.abs_le (law_pos p a.cont) r m ?_).trans (dom_mean _ _ p a m)
    intro x e
    have k : |offset w f x| ≤ x/23+(read w f).m := by
        refine (abs_sub _ _).trans ?_
        rw [abs_of_nonneg (a.cap e.1).1,abs_of_nonneg y]
        exact add_le_add (a.cap e.1).2 le_rfl
    rw [flow,abs_mul,speedCap]
    have hx := e.1
    refine mul_le_mul ?_ (u x e) (abs_nonneg _) (by positivity)
    refine (abs_add_le _ _).trans ?_
    rw [abs_one,abs_mul]
    exact add_le_add le_rfl (mul_le_mul k (abs_trace a e.1) (abs_nonneg _) (by positivity))

end Lateral.Ribbon

end

end Witsenhausen.Anchor

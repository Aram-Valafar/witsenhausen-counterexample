import AnchorCrossBands

/-! Differentiate the score once in the observation. The resulting
mixed derivative is the velocity of the mean, with the sign of the tilt. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Ribbon

open Weight

variable {f g : ℝ → ℝ} {R L y x z : ℝ}

variable {w v : Frame} {r : ℝ → Frame} {F : ℝ → ℝ → ℝ} {t : ℝ}

def Frame.left (w : Frame) (x : ℝ) : Frame := ⟨w.start,w.span,w.obs-x⟩

def scan : Frame := ⟨0,0,-1⟩

theorem drift (w : Frame) (z : ℝ) : Drift w.left scan z :=
    ⟨hasDerivAt_const _ _,hasDerivAt_const _ _,by
        simpa only [Frame.left,scan] using (hasDerivAt_id' z).const_sub w.obs⟩

theorem fixed (a : Continuous f) (w : Frame) :
        Transport w.left scan (fun _ => f) (fun _ => 0) :=
    ⟨drift w,a.comp continuous_snd,continuous_const,fun _ _ => hasDerivAt_const _ _⟩

theorem tilt_deriv (a : Continuous f) (w : Frame) (e : 0 < w.span) (z : ℝ) :
        HasDerivAt (fun x => Real.log (read (w.left x) f).total) (-(read (w.left z) f).m) z := by
    apply ((fixed a w).log (t := z) e).congr_deriv
    have u : drive (w.left z) f (fun _ => 0) = fun _ => 0 := by
        funext x
        simp only [drive,mul_zero]
    rw [logarithm _ _ a continuous_const (show 0 < (w.left z).span from e),u,avg,
        Weight.const (law_pos (show 0 < (w.left z).span from e) a)]
    simp [scan]

theorem light_deriv (a : Continuous f) (w : Frame) (e : 0 < w.span) (z : ℝ) :
        HasDerivAt (fun x => (read (w.left x) f).total)
            ((read (w.left z) f).total * (-(read (w.left z) f).m)) z := by
    have k (x : ℝ) : 0 < (read (w.left x) f).total := total_pos e a
    simpa only [Real.exp_log (k _)] using (tilt_deriv a w e z).exp

theorem weight_deriv (w : Frame) (f : ℝ → ℝ) (z x : ℝ) :
        HasDerivAt (fun y => law (w.left y) f x) (-f x*law (w.left z) f x) z := by
    apply (law_deriv (F := fun _ => f) (g := fun _ => 0) (drift w z) x
        (hasDerivAt_const _ _)).congr_deriv
    simp [score,scan]

def work (w v : Frame) (f g : ℝ → ℝ) :=
    sum (law w f) w.span (score w v f g) + v.span*law w f w.span

def moment (w v : Frame) (f g : ℝ → ℝ) :=
    sum (law w f) w.span (fun x => g x+f x*score w v f g x) +
        v.span*(f w.span*law w f w.span)

theorem work_deriv (a : Continuous f) (b : Continuous g)
        (w v : Frame) (e : 0 < w.span) (z : ℝ) :
        HasDerivAt (fun x => work (w.left x) v f g) (-moment (w.left z) v f g) z := by
    have k := law_joint (drift w) (F := fun _ => f) (a.comp continuous_snd)
    have j : Continuous (uncurry fun y => score (w.left y) v f g) := by
        unfold score Frame.left uncurry
        fun_prop
    have d := fixed_limit (u := w.span)
        (f := fun y x => score (w.left y) v f g x*law (w.left y) f x)
        (f' := fun y x => -(g x+f x*score (w.left y) v f g x)*law (w.left y) f x)
        (j.mul k) (((b.comp continuous_snd).add ((a.comp continuous_snd).mul j)).neg.mul k)
    have p (y x : ℝ) : HasDerivAt (fun r => score (w.left r) v f g x) (-(g x)) y := by
        have l := (((((hasDerivAt_id' y).const_sub w.obs).sub_const (f x)).mul_const
            (g x)).const_add (-(w.start+x)*v.start/25)).add_const (v.obs*f x)
        simpa only [score,Frame.left,neg_one_mul] using l
    have s := d (fun y x => ((p y x).mul (weight_deriv w f y x)).congr_deriv (by ring)) e.le z
    apply (s.add ((weight_deriv w f z w.span).const_mul v.span)).congr_deriv
    simp only [moment,Frame.left,sum,neg_mul,intervalIntegral.integral_neg]
    ring

/-! Exact mixed derivative of the log likelihood. Varying the
observation needs no derivative of the signal trace. -/

theorem as_log (w v : Frame) (f g : ℝ → ℝ) :
        (change w v f g).log = work w v f g / (read w f).total := by
    simp only [change,boundary,work,read,mean,mass,law,add_div,mul_div_assoc]

theorem as_dm (w v : Frame) (a : Continuous f) (b : Continuous g) :
        (change w v f g).dm =
        (moment w v f g-(read w f).m*work w v f g)/(read w f).total := by
    simp only [change,mean,center_sum w v a b,work,moment,boundary]
    rw [show (read w f).total = size (law w f) w.span from rfl]
    unfold offset
    ring

theorem mixed (a : Continuous f) (b : Continuous g) (w v : Frame)
        (e : 0 < w.span) (z : ℝ) :
        HasDerivAt (fun x => (change (w.left x) v f g).log) (-(change (w.left z) v f g).dm) z := by
    have p : 0 < (read (w.left z) f).total := total_pos e a
    simp only [as_log,as_dm _ _ a b]
    apply ((work_deriv a b w v e z).div (light_deriv a w e z) p.ne').congr_deriv
    field_simp
    ring

theorem shift_cont (a : Continuous f) (w : Frame) (p : 0 < w.span) :
        Continuous (fun x => (read (w.left x) f).m) :=
    continuous_iff_continuousAt.mpr fun x => ((fixed a w).mean (t := x) p).continuousAt

theorem moment_cont (a : Continuous f) (b : Continuous g) (w v : Frame) :
        Continuous (fun x => moment (w.left x) v f g) := by
    have k := law_joint (drift w) (F := fun _ => f) (a.comp continuous_snd)
    have j : Continuous (uncurry fun y => score (w.left y) v f g) := by
        unfold score Frame.left uncurry
        fun_prop
    let u := fun y x => (g x+f x*score (w.left y) v f g x)*law (w.left y) f x
    have u₀ : Continuous (uncurry u) :=
        ((b.comp continuous_snd).add ((a.comp continuous_snd).mul j)).mul k
    have h : Continuous (fun y => ∫ x in (0:ℝ)..w.span, u y x) :=
        intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' u₀ 0 w.span
    have y : Continuous (fun z => law (w.left z) f w.span) :=
        continuous_iff_continuousAt.mpr (fun z => (weight_deriv w f z w.span).continuousAt)
    exact h.add ((continuous_const (y := v.span)).mul ((continuous_const (y := f w.span)).mul y))

theorem dm_cont (a : Continuous f) (b : Continuous g) (w v : Frame) (e : 0 < w.span) :
        Continuous (fun x => (change (w.left x) v f g).dm) := by
    have h : Continuous (fun z => work (w.left z) v f g) :=
        continuous_iff_continuousAt.mpr (fun z => (work_deriv a b w v e z).continuousAt)
    have m : Continuous (fun z => (read (w.left z) f).total) :=
        continuous_iff_continuousAt.mpr (fun z => (light_deriv a w e z).continuousAt)
    simp only [as_dm _ _ a b]
    exact ((moment_cont a b w v).sub ((shift_cont a w e).mul h)).div m
        fun x => (total_pos (w := w.left x) e a).ne'

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

variable {A B V : Pairing}

/-! Log odds anchored at the independent crossing and their two
derivatives. The additive constant vanishes at each physical endpoint. -/

def balance (A : Pairing) (x : ℝ) :=
    Real.log (A.earlier x).total - Real.log (A.current x).total

def balanceRate (A V : Pairing) (x : ℝ) :=
    (A.earlierRate V x).log - (A.currentRate V x).log

def logit (A : Pairing) (x : ℝ) :=
    A.atPoint.D*x+(balance A x-balance A 0)

def logitRate (A V : Pairing) (x : ℝ) :=
    V.atPoint.D*x+(balanceRate A V x-balanceRate A V 0)

theorem Coord.past_left (w : Coord) (x : ℝ) :
        (w.past 0).left x = w.past x := by simp [past,Frame.left]

theorem Coord.now_left (w : Coord) (x : ℝ) :
        (w.now 0).left x = w.now x := by simp [now,Frame.left]

theorem balance_derivative (a : Fit i A) (x : ℝ) :
        HasDerivAt (balance A) ((A.current x).m-(A.earlier x).m) x := by
    have y := (tilt_deriv a.past.cont (A.atPoint.past 0) a.domain.pos.2.1 x).sub
        (tilt_deriv a.now.cont (A.atPoint.now 0) a.domain.pos.2.2 x)
    simp only [Coord.past_left,Coord.now_left,neg_sub_neg] at y
    exact y

theorem balance_mixed (a : Fit i A) (g : Motion i V) (x : ℝ) :
        HasDerivAt (balanceRate A V)
            ((A.currentRate V x).dm-(A.earlierRate V x).dm) x := by
    have y := (mixed a.past.cont g.cp (A.atPoint.past 0) (V.atPoint.past 0)
        a.domain.pos.2.1 x).sub (mixed a.now.cont g.cn (A.atPoint.now 0) (V.atPoint.now 0)
        a.domain.pos.2.2 x)
    simp only [Coord.past_left,Coord.now_left,neg_sub_neg] at y
    exact y

theorem logit_deriv (a : Fit i A) (x : ℝ) :
        HasDerivAt (logit A) (A.atPoint.D+((A.current x).m-(A.earlier x).m)) x := by
    simpa only [mul_one] using ((hasDerivAt_id' x).const_mul A.atPoint.D).add
        ((balance_derivative a x).sub_const (balance A 0))

theorem Ray.balance (h : Ray i A B t) (m : z ∈ Icc 0 t) (x : ℝ) :
        HasDerivAt (fun y => balance (A.slide B t y) x)
            (balanceRate (A.slide B t z) (A.step B t) x) z :=
    ((h.past x).log (t := z) (h.fit m).domain.pos.2.1).sub
        ((h.now x).log (t := z) (h.fit m).domain.pos.2.2)

theorem Ray.logit (h : Ray i A B t) (m : z ∈ Icc 0 t) (x : ℝ) :
        HasDerivAt (fun y => Ribbon.logit (A.slide B t y) x)
            (logitRate (A.slide B t z) (A.step B t) x) z :=
    ((cast_deriv t A.atPoint.D B.atPoint.D z).mul_const x).add
        ((h.balance m x).sub (h.balance m 0))

theorem increment {F F' : ℝ → ℝ} (h : ∀ z, HasDerivAt F (F' z) z) (x y : ℝ) :
        ∃ z ∈ uIcc x y, F y-F x = F' z*(y-x) := by
    have c := continuous_iff_continuousAt.mpr fun z => (h z).continuousAt
    rcases lt_trichotomy x y with r|r|r
    · obtain ⟨z,i,j⟩ := exists_hasDerivAt_eq_slope F F' r c.continuousOn (fun z _ => h z)
      rw [uIcc_of_le r.le]
      exact ⟨z,Ioo_subset_Icc_self i,((eq_div_iff (sub_pos.mpr r).ne').mp j).symm⟩
    · exact ⟨x,left_mem_uIcc,by simp [r]⟩
    obtain ⟨z,i,j⟩ := exists_hasDerivAt_eq_slope F F' r c.continuousOn (fun z _ => h z)
    rw [uIcc_of_ge r.le]
    rw [eq_div_iff (sub_pos.mpr r).ne'] at j
    exact ⟨z,Ioo_subset_Icc_self i,by linarith only [j]⟩

end Lateral.Ribbon

namespace Lateral.Ribbon

open Weight

namespace Decay

variable {b s t y x k u v a r L D Y A B C : ℝ} {j : Lane} {w M : Frame} {m : ℝ}
    {z : Moments} {f : ℝ → ℝ}

variable {p : ℝ}

/-! Uniform change of the mean profile. The speed of the observation
enters through the conditional variance. The moving upper endpoint
retains its relative density. -/

def profile (j : Lane) (a r p k : ℝ) :=
    cost₀ j a r p + k*r*(cost₁ j a r p+cost₀ j a r p)/23 +
        (cost₂ j a r p+cost₁ j a r p)/(23*a)^2

def motion (j : Lane) (a r p k x y t : ℝ) :=
    profile j a r p k + 2*r/(23*a)*(x/25+y/23) + t*r*a^2*7.24*p/(23*(1-p))

theorem rate_total (v : Frame) (i : Check w j m z) (g : 0 ≤ D) :
        D*|(z.rates w v m).dm| ≤
        D*|z.speed| + |v.start| /25*(D*z.cross) + |v.obs| *(D*z.variance) +
            |v.span| *(D*z.endDensity*(w.span/23)) := by
    have a := abs_add_le (z.speed-v.start/25*z.cross+v.obs*z.variance)
        (v.span*z.endDensity*(z.endValue-m))
    have b := abs_add_le (z.speed-v.start/25*z.cross) (v.obs*z.variance)
    have c := abs_sub z.speed (v.start/25*z.cross)
    simp only [abs_mul,abs_div,abs_of_nonneg i.density.1,abs_of_nonneg i.variance.1,
        abs_of_nonneg i.cross.1,abs_of_nonneg (sub_nonneg.mpr i.last),
        abs_of_pos (by norm_num : (0:ℝ) < 25)] at a b c
    have k := mul_le_mul_of_nonneg_left
        (show z.endValue-m ≤ w.span/23 by linarith only [i.lower,i.high])
        (mul_nonneg (abs_nonneg v.span) i.density.1)
    simp only [Moments.rates]
    linarith only [mul_le_mul_of_nonneg_left a g,mul_le_mul_of_nonneg_left b g,
        mul_le_mul_of_nonneg_left c g,mul_le_mul_of_nonneg_left k g]

namespace Control

variable (h : Control j D b L a r p)
include h

theorem amount (i : Check w j m z) (r₁ : β w.start w.obs = b) (r₂ : w.span = L) :
        D*m ≤ r/23 := by
    have g := (le_div_iff₀ (mul_pos (by norm_num) h.pos)).mp (h.center i r₁ r₂)
    have s := mul_le_mul_of_nonneg_left h.scale i.lower
    linarith only [s,mul_le_mul_of_nonneg_left g h.ratio.le]

theorem budget (i : Check w j m z) (r₁ : β w.start w.obs = b) (r₂ : w.span = L)
        (y₀ : |w.obs| ≤ k*D) : D*|z.speed| ≤ profile j a r p k := by
    have d := h.pos
    have c := h.start
    have t := h.positive
    have e := h.ratio
    have q := nonneg_of_mul_nonneg_left ((abs_nonneg _).trans y₀) t
    have v : |z.speed| ≤ (1+m*|w.obs|)*zero j b +
            ((m+|w.obs|)/23)*one j b + (1/23^2)*two j b := by
        refine i.speed.trans ?_
        rw [upper,density_as_weight,r₁,r₂]
        exact flow h.wide d i.lower
    obtain ⟨o,f,g⟩ := nonneg j
    have w₀ : 0 < weight b 7.24 := Real.exp_pos _
    have s : 0 ≤ zero j b := by unfold zero; positivity
    have u : 0 ≤ one j b := by unfold one; positivity
    have y : 0 ≤ two j b := by unfold two; positivity
    have l₁ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left y₀ i.lower)
        (mul_nonneg t.le s)
    have l₂ := mul_le_mul (h.amount i r₁ r₂) h.flat_cap (mul_nonneg t.le s) (by positivity)
    have l₃ : |w.obs| ≤ k*r*b := by linarith only [y₀,mul_le_mul_of_nonneg_left h.scale q]
    have l₄ := mul_le_mul_of_nonneg_right l₃ (mul_nonneg t.le u)
    have l₅ := mul_le_mul_of_nonneg_left h.linear_cap (mul_nonneg q e.le)
    have m₀ := (le_div_iff₀ (mul_pos (by norm_num) d)).mp (h.center i r₁ r₂)
    have l₆ : (D*m*one j b/23 + D*two j b/23^2) ≤
            (cost₂ j a r p+cost₁ j a r p)/(23*a)^2 := by
        rw [le_div_iff₀ (by positivity)]
        have g₁ := mul_le_mul_of_nonneg_right m₀ (show 0 ≤ D*one j b*b by positivity)
        have g₂ := pow_le_pow_left₀ c.le h.rate 2
        have g₃ := mul_le_mul_of_nonneg_left g₂
            (show 0 ≤ D*m*one j b/23 + D*two j b/23^2 by have := i.lower; positivity)
        linarith only [g₁,g₃,h.square_cap,h.linear_cap]
    unfold profile
    linarith only [h.flat_cap,mul_le_mul_of_nonneg_left v t.le,l₁,
        mul_le_mul_of_nonneg_left l₂ q,l₄,l₅,l₆]

theorem change (i : Check w j m z) (r₁ : β w.start w.obs = b) (r₂ : w.span = L)
        (q : |w.obs| ≤ k*D) (e : |M.start| ≤ x) (g : |M.obs| ≤ y) (t₀ : |M.span| ≤ t) :
        D*|(z.rates w M m).dm| ≤ motion j a r p k x y t := by
    have o := h.pos
    have d := h.positive
    have c := h.start
    have n := h.ratio
    have b₀ := h.prob
    have s := h.span
    have u := h.small
    have v : D*(2/b^2) ≤ 2*r/a := by
        rw [← mul_div_assoc,div_le_div_iff₀ (by positivity) c]
        linarith only [mul_le_mul_of_nonneg_left h.rate d.le,
            mul_le_mul_of_nonneg_right h.scale o.le]
    obtain ⟨l₁,l₂⟩ := h.second i r₁ r₂
    have m : D*z.cross ≤ (2*r/a)/23 := by
        have j₀ := mul_le_mul_of_nonneg_left l₁ d.le
        simp only [div_eq_mul_inv,mul_inv_rev] at v j₀ ⊢
        linarith only [j₀,v]
    have l : D*z.variance ≤ (2*r/a)/23^2 := by
        have j₀ := mul_le_mul_of_nonneg_left l₂ d.le
        simp only [div_eq_mul_inv,mul_inv_rev] at v j₀ ⊢
        linarith only [j₀,v]
    have j₁ : D*z.endDensity*(w.span/23) ≤ r*a^2*7.24*p/(23*(1-p)) := by
        rw [r₂]
        have j₀ := i.density.2
        rw [density_as_weight,r₁,r₂] at j₀
        exact (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left j₀ d.le)
            (by positivity : 0 ≤ L/23)).trans h.weighted_end
    have j₂ := mul_le_mul e m (mul_nonneg d.le i.cross.1) ((abs_nonneg _).trans e)
    have j₃ := mul_le_mul g l (mul_nonneg d.le i.variance.1) ((abs_nonneg _).trans g)
    have j₄ := mul_le_mul t₀ j₁
        (mul_nonneg (mul_nonneg d.le i.density.1)
            (div_nonneg (r₂.symm ▸ s.le) (by norm_num))) ((abs_nonneg _).trans t₀)
    have m₀ := h.budget i r₁ r₂ q
    have l₀ := rate_total M i d.le
    unfold motion
    simp only [div_eq_mul_inv,mul_inv_rev] at j₂ j₃ j₄ l₀ ⊢
    linarith only [l₀,m₀,j₂,j₃,j₄]

end Control

end Decay

end Lateral.Ribbon

namespace Lateral.Ribbon

open Weight

namespace Decay

variable {w v : Coord} {i : Bool} {m n x y P : ℝ} {X Y : Moments}

/-! The two scaled derivative bounds in crossing coordinates, in the
region where both bands have a positive uniform decay rate. -/

theorem now_rate (a : Domain i w) (d : -w.D/4 ≤ w.c+x) :
        Control .here w.D (β (w.now x).start (w.now x).obs)
            (w.now x).span 1.4913 6.706 0.00002048 := by
    have s : max (-w.c-x) 0 ≤ w.D/4 := max_le (by linarith only [d])
        (div_nonneg a.pos.1.le (by norm_num))
    refine ⟨a.pos.1,a.next,by norm_num,?_,?_,by norm_num [base],?_,by norm_num⟩
    · simp only [β,Coord.now]
      linarith only [a.level,s,a.front]
    · simp only [β,Coord.now]
      linarith only [a.level,s,a.lower]
    rw [weight,neg_mul]
    apply Budget.discount 10 0.797 <;> norm_num

def slow (i : Bool) : ℝ := if i then 0.79836 else 0.94782
def ratio (i : Bool) : ℝ := if i then 11.073 else 12.661
def tail (i : Bool) : ℝ := if i then 0.00309 else 0.001047

theorem past_rate (a : Domain i w) (d : -w.D/4 ≤ w.c+x) :
        Control (baseLane i) w.D (β (w.past x).start (w.past x).obs)
            (w.past x).span (slow i) (ratio i) (tail i) := by
    have s : max (w.D-w.c-x) 0 ≤ 1.25*w.D := max_le (by linarith only [d])
        (mul_nonneg (by norm_num) a.pos.1.le)
    cases i
    · refine ⟨a.pos.1,a.past,by norm_num [slow],?_,?_,by norm_num [base,baseLane],?_,
          by norm_num [tail]⟩
      · norm_num [slow,β,Coord.past]
        linarith only [s,a.others rfl,a.near]
      · norm_num [ratio,β,Coord.past]
        linarith only [s,a.lower,a.near]
      change weight 0.94782 7.24 ≤ 0.001047
      rw [weight,neg_mul]
      apply Budget.discount 6 0.8622 <;> norm_num
    refine ⟨a.pos.1,a.past,by norm_num [slow],?_,?_,?_,?_,by norm_num [tail]⟩
    · norm_num [slow,β,Coord.past]
      linarith only [s,(a.first rfl).1,(a.first rfl).2]
    · norm_num [ratio,β,Coord.past]
      linarith only [s,(a.first rfl).1,(a.first rfl).2]
    · exact mul_le_mul_of_nonneg_right (a.first rfl).2 (nonneg _).1
    change weight 0.79836 7.24 ≤ 0.00309
    rw [weight,neg_mul]
    apply Budget.discount 5 0.78 <;> norm_num

theorem now_size (a : Domain i w) :
        |(w.now x).obs| ≤ (0.38+|x|/w.D)*w.D := by
    rw [add_mul,div_mul_cancel₀ _ a.pos.1.ne']
    change |-w.c-x| ≤ _
    have v := abs_sub (-w.c) x
    rw [abs_neg,abs_of_nonneg (show 0 ≤ w.c by linarith only [a.angle.1])] at v
    exact v.trans (add_le_add a.angle.2 le_rfl)

theorem past_size (a : Domain i w) :
        |(w.past x).obs| ≤ (1.25+|x|/w.D)*w.D := by
    rw [add_mul,div_mul_cancel₀ _ a.pos.1.ne']
    have v := abs_sub (w.D-w.c) x
    rw [abs_of_nonneg (show 0 ≤ w.D-w.c by linarith only [a.angle.2,a.lower])] at v
    exact v.trans (add_le_add (by linarith only [a.angle.1,a.lower]) le_rfl)

theorem near_move (a : Domain i w) (b : Rates i v) (d : -w.D/4 ≤ w.c+x)
        (g : Check (w.now x) .here m X) (h : Check (w.past x) (baseLane i) n Y) :
        w.D*(|(X.rates (w.now x) (v.now 0) m).dm| +
            |(Y.rates (w.past x) (v.past 0) n).dm|) ≤ 0.75+0.38*(|x|/w.D)+0.07*|v.c| := by
    have k : |(v.now 0).obs| ≤ |v.c| := by simp [Coord.now]
    have l : |(v.past 0).obs| ≤ 25/24+|v.c| := by
        simp only [Coord.past,sub_zero]
        exact (abs_sub _ _).trans (add_le_add b.speed le_rfl)
    have f := (now_rate a d).change g rfl rfl (now_size a) b.main k b.length
    have r := (past_rate a d).change h rfl rfl (past_size a) b.early l b.step
    rw [mul_add]
    refine (add_le_add f r).trans ?_
    have e : 0 ≤ |x|/w.D := div_nonneg (abs_nonneg _) a.pos.1.le
    cases i <;> norm_num [motion,profile,baseLane,base,slope,edge,cost₀,cost₁,cost₂,tail,
        slow,ratio] <;> linarith only [abs_nonneg v.c,e]

end Decay

end Lateral.Ribbon

namespace Lateral.Ribbon

open Weight

namespace Decay

variable {b s t y x k u v a r L D Y A B C : ℝ} {j : Lane} {w M : Frame} {m : ℝ}
    {z : Moments} {f : ℝ → ℝ}

variable {p : ℝ}

/-! Bounds when the exponential rate can change sign. A backwards
density comparison controls the endpoint on a finite interval. -/

theorem boundary {q : ℝ} (h : 0 < L) (v : 0 ≤ q) (e : -q ≤ b) :
        weight b L/size (weight b) L ≤ 1/L+q := by
    refine (Weight.endpoint (live b h) (live (-q) h) ?_).trans ?_
    · intro x hx
      unfold weight
      rw [← Real.exp_add,← Real.exp_add,Real.exp_le_exp]
      linarith only [mul_le_mul_of_nonneg_right e (sub_nonneg.mpr hx.2)]
    have d : L ≤ size (weight (-q)) L := by
        have t : (∫ _ in (0:ℝ)..L, (1:ℝ)) = L := by simp
        refine t.symm.trans_le (intervalIntegral.integral_mono_on h.le
            intervalIntegrable_const ((cont _).intervalIntegrable _ _) ?_)
        intro x hx
        rw [weight,neg_neg]
        exact Real.one_le_exp (mul_nonneg v hx.1)
    rw [div_le_iff₀ (live _ h).mass,add_mul,one_div,inv_mul_eq_div,
        ← sub_le_iff_le_add,le_div_iff₀ h]
    linarith only [d,congrArg (fun x => x*L) (mass (-q) L)]

theorem ceiling (d : 0 < L) (g : MonotoneOn f (Icc (0:ℝ) L)) :
        mean (weight b) L f ≤ f L := by
    have v := live b d
    refine le_trans ?_ (Weight.const v (f L)).le
    rw [mean,mean]
    have i : IntervalIntegrable f volume 0 L :=
        MonotoneOn.intervalIntegrable (by rwa [uIcc_of_le d.le])
    refine div_le_div_of_nonneg_right (intervalIntegral.integral_mono_on d.le
        (i.mul_continuousOn v.cont.continuousOn)
        ((v.cont.intervalIntegrable _ _).const_mul _) ?_) v.mass.le
    intro x hx
    exact mul_le_mul_of_nonneg_right (g hx (right_mem_Icc.mpr d.le) hx.2) (v.pos _).le

theorem speed (z : 0 ≤ m) : MonotoneOn (speedCap y m j) (Icc (0:ℝ) L) := by
    intro x hx t ht e
    unfold speedCap
    have := hx.1
    have := ht.1
    have := j.nonneg hx.1
    gcongr
    exact j.le e

def wide (X W G S T Y Z : ℝ) :=
    (1+2*W*(Y+W))*G + S/25*(W*X) + Z*W^2 + T*(1/23+Y/23*W)

theorem wide_movement (e : Check w j m z) (i : 0 < w.span) (h : 0 ≤ w.start)
        (a : w.span ≤ L) (c : w.span/23 ≤ A) (g : j.cap w.span ≤ B)
        (d : |M.start| ≤ x) (f : |M.span| ≤ t) (o : |w.obs| ≤ y) (u : |M.obs| ≤ s) :
        |(z.rates w M m).dm| ≤ wide L A B x t y s := by
    have r := i.le
    have m₀ := e.lower
    have m₁ := (e.last.trans e.high).trans c
    have k := j.nonneg r
    have q := (abs_nonneg _).trans d
    have v := (abs_nonneg _).trans f
    have n := (abs_nonneg _).trans u
    have y₀ := (abs_nonneg _).trans o
    have a₀ : 0 ≤ w.span/23 := by positivity
    have p := a₀.trans c
    have g₀ := k.trans g
    have p₁ : |z.speed| ≤ (1+2*A*(y+A))*B := by
        refine e.speed.trans ((ceiling i (speed m₀)).trans ?_)
        rw [speedCap]
        have j₁ : w.span/23+m ≤ 2*A := by linarith only [m₁,c]
        gcongr
    have p₂ : z.cross ≤ A*L := by
        refine e.cross.2.trans (le_trans (ceiling i ?_) (mul_le_mul c a r p))
        intro t ht l hl b
        exact mul_le_mul (div_le_div_of_nonneg_right b (by norm_num)) b ht.1
            (div_nonneg hl.1 (by norm_num))
    have p₃ : z.variance ≤ A^2 := by
        rw [sq]
        refine e.variance.2.trans (le_trans (ceiling i ?_) (mul_le_mul c c a₀ p))
        intro t ht l hl b
        have e := div_le_div_of_nonneg_right b (by norm_num : (0:ℝ) ≤ 23)
        exact mul_le_mul e e (div_nonneg ht.1 (by norm_num)) (div_nonneg hl.1 (by norm_num))
    have p₄ : z.endDensity*(w.span/23) ≤ 1/23+y/23*A := by
        have k₁ : - (y/23) ≤ β w.start w.obs := by
            have t := max_le ((le_abs_self _).trans o) y₀
            unfold β
            linarith only [t,h]
        refine (mul_le_mul_of_nonneg_right
            (e.density.2.trans (boundary i (by positivity) k₁)) a₀).trans ?_
        rw [add_mul,one_div,← mul_div_assoc,inv_mul_cancel₀ i.ne']
        exact add_le_add le_rfl (mul_le_mul_of_nonneg_left c (by positivity))
    have p₀ := rate_total M e (show (0:ℝ) ≤ 1 from zero_le_one)
    simp only [one_mul] at p₀
    unfold wide
    refine p₀.trans (add_le_add (add_le_add (add_le_add p₁ ?_) ?_) ?_)
    · exact mul_le_mul (div_le_div_of_nonneg_right d (by norm_num)) p₂ e.cross.1
          (div_nonneg q (by norm_num))
    · exact mul_le_mul u p₃ e.variance.1 n
    exact mul_le_mul f p₄ (mul_nonneg e.density.1 a₀) v

end Decay

end Lateral.Ribbon

namespace Lateral.Ribbon

open Weight

namespace Decay

variable {w v : Coord} {i : Bool} {m n x y P : ℝ} {X Y : Moments}

/-! Both band velocities outside the main observation region.
The estimates here require no lower bound on the rate. -/

theorem current_cap (x : ℝ) : Lane.here.cap x ≤ 1.42 := by
    simp only [Lane.cap,hereCap,extraCap]
    split <;> linarith only [min_le_right x (8:ℝ)]

theorem old_cap (i : Bool) (x : ℝ) : (baseLane i).cap x ≤ 0.264 := by
    cases i
    · change Lane.here.cap x/24 ≤ _
      linarith only [current_cap x]
    change fifthCap x ≤ _
    unfold fifthCap
    split <;> norm_num

theorem past_speed (a : Rates i v) : |v.S| ≤ 1/24 := by
    refine a.early.trans ?_
    cases i <;> norm_num

theorem behind (a : Domain i w) (d : w.c+x < -w.D/4) :
        4*w.D*|x| ≥ w.D^2 ∧ 38 < w.D*|x| ∧ 3*w.D ≤ w.D*|x| := by
    have y : w.D/4+2.54 < |x| := by linarith only [d,a.angle.1,neg_le_abs x]
    have h := mul_lt_mul_of_pos_left y a.pos.1
    have b := pow_le_pow_left₀ (by norm_num) a.lower 2
    exact ⟨by linarith only [a.lower,h],by linarith only [a.lower,h,b],
        by
            rw [mul_comm 3]
            exact mul_le_mul_of_nonneg_left (by linarith only [a.lower,y]) a.pos.1.le⟩

theorem far_move (a : Domain i w) (b : Rates i v) (d : w.c+x < -w.D/4)
        (g : Check (w.now x) .here m X) (h : Check (w.past x) (baseLane i) n Y) :
        |(X.rates (w.now x) (v.now 0) m).dm| + |(Y.rates (w.past x) (v.past 0) n).dm| ≤
            3+0.8*(w.D*|x|)+0.058*(w.D*|x|)*|v.c| := by
    have r : |(v.now 0).obs| ≤ |v.c| := by simp [Coord.now]
    have s : |(v.past 0).obs| ≤ 25/24+|v.c| := by
        simp only [Coord.past,sub_zero]
        exact (abs_sub _ _).trans (add_le_add b.speed le_rfl)
    have e : |(w.now x).obs| ≤ |x| := by
        rw [Coord.now,abs_of_nonneg (show 0 ≤ -w.c-x by linarith only [d,a.lower])]
        linarith only [a.angle.1,neg_le_abs x]
    have f : |(w.past x).obs| ≤ w.D+|x| := by
        rw [Coord.past,abs_of_nonneg (show 0 ≤ w.D-w.c-x by linarith only [a.angle.2,d,a.lower])]
        linarith only [a.angle.1,neg_le_abs x]
    have a₀ : (w.now x).span/23 ≤ 0.107*w.D :=
        by simp only [Coord.now]; linarith only [a.extent,a.lower]
    have b₀ : (w.past x).span/23 ≤ 0.054*w.D :=
        by simp only [Coord.past]; linarith only [a.high,a.lower]
    have c := wide_movement g a.pos.2.2 (by simp only [Coord.now]; linarith only [a.front])
        a.extent a₀ (current_cap _) b.main b.length e r
    have j := wide_movement h a.pos.2.1
        (by simp only [Coord.past]; linarith only [a.near,a.lower])
        a.high b₀ (old_cap _ _) (past_speed b) b.step f s
    obtain ⟨l,t,_⟩ := behind a d
    unfold wide at c j
    linarith only [c,j,t,l,mul_le_mul_of_nonneg_right l (abs_nonneg v.c),
        mul_nonneg (mul_nonneg a.pos.1.le (abs_nonneg x)) (abs_nonneg v.c)]

theorem far_cost (a : Domain i w) (d : w.c+x < -w.D/4) (y : ℝ) :
        w.D*(3+0.8*(w.D*|x|)+0.058*(w.D*|x|)*|y|) ≤
            (0.75+0.07*|y|)*(1+|w.D*x|)^2 := by
    obtain ⟨_,b,c⟩ := behind a d
    rw [abs_mul,abs_of_pos a.pos.1]
    have j : 0 ≤ w.D*|x| := mul_nonneg a.pos.1.le (abs_nonneg _)
    have v := mul_le_mul_of_nonneg_right c j
    linarith only [abs_nonneg y,j,v,c,sq_nonneg (w.D*|x|),
        mul_le_mul_of_nonneg_right v (abs_nonneg y),
        mul_nonneg j (abs_nonneg y),mul_nonneg (sq_nonneg (w.D*|x|)) (abs_nonneg y)]

end Decay

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

variable {A B V : Pairing}

/-! Scalar tests on the two exponential moment boxes. The
velocity allowance distinguishes the omitted negative half-line. -/

def budget (D C : ℝ) := (0.75+0.07*|C|)/D

def profileCap (D C x : ℝ) :=
    budget D C * if -38 ≤ D*x then 1+3*|x|/D else (1+|D*x|)^2

structure Means (D x m n : ℝ) : Prop where
    now : m ∈ Icc 0 (0.107*D)
    past : n ∈ Icc 0 (0.054*D)
    near : -38 ≤ D*x → m ≤ 0.30/D ∧ n ≤ 0.56/D

structure ProfileCells : Prop where
    shape : ∀ i w, Domain i w → ∀ x m n M N,
        Check (w.now x) .here m M → Check (w.past x) (baseLane i) n N →
        Means w.D x m n
    rate : ∀ i w v, Domain i w → Rates i v → ∀ x m n X Y,
        Range (w.now x) (v.now 0) .here m X →
        Range (w.past x) (v.past 0) (baseLane i) n Y →
        |X.dm|+|Y.dm| ≤ profileCap w.D v.c x

theorem profileCells : ProfileCells where
    shape i w a x m n X Y g h := by
        have e := a.pos.1
        refine ⟨⟨g.lower,?_⟩,⟨h.lower,?_⟩,?_⟩
        · exact g.last.trans (g.high.trans (by
            simp only [Coord.now]
            linarith only [a.extent,a.lower]))
        · exact h.last.trans (h.high.trans (by
            simp only [Coord.past]
            linarith only [a.high,a.lower]))
        intro d
        have k : -w.D/4 ≤ w.c+x := by
            by_contra! i
            have t : x < 0 := by linarith only [i,a.lower,a.angle.1]
            have r := (Decay.behind a i).2.1
            rw [abs_of_neg t] at r
            linarith only [d,r]
        have b := (Decay.now_rate a k).amount g rfl rfl
        have v := (Decay.past_rate a k).amount h rfl rfl
        rw [le_div_iff₀ e,le_div_iff₀ e]
        cases i <;> norm_num [Decay.ratio] at v <;>
            constructor <;> linarith only [b,v]
    rate := by
        rintro i w v a b x m n _ _ ⟨X,g,rfl⟩ ⟨Y,h,rfl⟩
        unfold profileCap budget
        rw [div_mul_eq_mul_div,le_div_iff₀ a.pos.1,mul_comm _ w.D]
        rcases le_or_gt (-w.D/4) (w.c+x) with d|d
        · refine (Decay.near_move a b d g h).trans ?_
          have e : 0 ≤ |x|/w.D := div_nonneg (abs_nonneg _) a.pos.1.le
          have c : 0.75+0.38*(|x|/w.D)+0.07*|v.c| ≤
                  (0.75+0.07*|v.c|)*(1+3*|x|/w.D) := by
              simp only [div_eq_mul_inv] at e ⊢
              linarith only [e,mul_nonneg e (abs_nonneg v.c)]
          refine c.trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
          split
          · exact le_rfl
          rw [abs_mul,abs_of_pos a.pos.1]
          have j : 3*|x|/w.D ≤ w.D*|x| := by
              rw [div_le_iff₀ a.pos.1]
              linarith only [abs_nonneg x,mul_le_mul_of_nonneg_right
                  (pow_le_pow_left₀ (by norm_num) a.lower 2) (abs_nonneg x)]
          linarith only [j,mul_nonneg a.pos.1.le (abs_nonneg x),sq_nonneg (w.D*|x|)]
        have j : x < 0 := by linarith only [d,a.lower,a.angle.1]
        have k := (Decay.behind a d).2.1
        rw [abs_of_neg j] at k
        rw [if_neg (by linarith only [k] : ¬ -38 ≤ w.D*x)]
        exact (mul_le_mul_of_nonneg_left (Decay.far_move a b d g h)
            a.pos.1.le).trans (Decay.far_cost a d _)

theorem Fit.means (h : Fit i A) (r : ProfileCells) (x : ℝ) :
        Means A.atPoint.D x (A.current x).m (A.earlier x).m := by
    have z : Continuous (fun _ : ℝ => (0:ℝ)) := continuous_const
    refine r.shape _ _ h.domain x _ _ _ _ (check h.domain.pos.2.2 h.now z ?_)
        (check h.domain.pos.2.1 h.past z ?_)
    all_goals
        intro y hy
        rw [abs_zero]
        exact Lane.nonneg _ hy.1

theorem Fit.change (h : Fit i A) (k : Motion i V) (r : ProfileCells) (x : ℝ) :
        |(A.currentRate V x).dm|+|(A.earlierRate V x).dm| ≤
            profileCap A.atPoint.D V.atPoint.c x :=
    r.rate _ _ _ h.domain k.rates x _ _ _ _ (current_range h k x) (earlier_range h k x)

theorem short_slope {D x m n : ℝ} (p : 8.4 ≤ D) (h : Means D x m n) (e : -38 ≤ D*x) :
        D+(m-n) ∈ Icc (0.992*D) (1.0043*D) := by
    obtain ⟨a,b⟩ := h.near e
    have i : 0 < D := by linarith only [p]
    have u := (le_div_iff₀ i).mp a
    have v := (le_div_iff₀ i).mp b
    have k := pow_le_pow_left₀ (by norm_num) p 2
    constructor <;> apply (mul_le_mul_iff_left₀ i).mp <;>
        linarith only [k,u,v,mul_nonneg h.now.1 i.le,mul_nonneg h.past.1 i.le]

theorem profile_mono {D C x y : ℝ} (p : 8.4 ≤ D) (e : y ∈ uIcc 0 x) :
        profileCap D C y ≤ profileCap D C x := by
    have j : 0 < D := lt_of_lt_of_le (by norm_num) p
    have w : |y| ≤ |x| := by
        rcases mem_uIcc.mp e with h|h
        · rw [abs_of_nonneg h.1,abs_of_nonneg (h.1.trans h.2)]
          exact h.2
        rw [abs_of_nonpos h.2,abs_of_nonpos (h.1.trans h.2)]
        exact neg_le_neg h.1
    unfold profileCap budget
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    split
    · split
      · gcongr
      rw [abs_mul,abs_of_pos j]
      have l : 3*|y|/D ≤ D*|x| := by
          rw [div_le_iff₀ j]
          linarith only [w,abs_nonneg x,mul_le_mul_of_nonneg_right
              (pow_le_pow_left₀ (by norm_num) p 2) (abs_nonneg x)]
      have m := mul_nonneg j.le (abs_nonneg x)
      linarith only [m,l,sq_nonneg (D*|x|)]
    next r =>
        have k : D*x ≤ D*y := by
            rcases mem_uIcc.mp e with h|h
            · linarith only [r,mul_nonneg j.le h.1]
            exact mul_le_mul_of_nonneg_left h.1 j.le
        rw [if_neg (not_le.mpr (lt_of_le_of_lt k (not_le.mp r))),abs_mul,abs_mul]
        gcongr

theorem Fit.adapt (h : Fit i A) (k : Motion i V) (r : ProfileCells) (x : ℝ) :
        |logitRate A V x - V.atPoint.D*x| ≤
        profileCap A.atPoint.D V.atPoint.c x*|x| := by
    obtain ⟨y,e,w⟩ := increment (balance_mixed h k) 0 x
    rw [logitRate,add_sub_cancel_left,w,sub_zero,abs_mul]
    exact mul_le_mul_of_nonneg_right ((abs_sub _ _).trans ((h.change k r y).trans
        (profile_mono h.domain.lower e))) (abs_nonneg _)

end Lateral.Ribbon

end

end Witsenhausen.Anchor

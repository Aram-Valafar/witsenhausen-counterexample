import AnchorProfileCell

/-! The two-sided odds estimate up to the negative truncation and
the one-sided continuation using the larger global envelopes. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

variable {A B V : Pairing}

def oddsCap (X l : ℝ) : Prop :=
    if -38 ≤ X then l ∈ uIcc (0.992*X) (1.0043*X)
    else l ≤ -0.992*38+0.946*(X+38)

theorem logit_zero (A : Pairing) : logit A 0 = 0 := by simp [logit]

theorem Fit.near (h : Fit i A) (r : ProfileCells) (x : ℝ) (w : -38 ≤ A.atPoint.D*x) :
        logit A x ∈ uIcc (0.992*(A.atPoint.D*x)) (1.0043*(A.atPoint.D*x)) := by
    obtain ⟨z,k,u⟩ := increment (logit_deriv h) 0 x
    have j := h.domain.pos.1
    have e : -38 ≤ A.atPoint.D*z := by
        rcases mem_uIcc.mp k with y|y
        · linarith only [mul_nonneg j.le y.1]
        exact w.trans (mul_le_mul_of_nonneg_left y.1 j.le)
    obtain ⟨a,b⟩ := short_slope h.domain.lower (h.means r z) e
    rw [logit_zero,sub_zero,sub_zero] at u
    rw [u,mem_uIcc]
    rcases le_total 0 x with g|g
    · left
      constructor <;> linarith only [mul_le_mul_of_nonneg_right a g,
          mul_le_mul_of_nonneg_right b g]
    right
    constructor <;> linarith only [mul_le_mul_of_nonpos_right a g,mul_le_mul_of_nonpos_right b g]

theorem Fit.odds (h : Fit i A) (r : ProfileCells) (x : ℝ) :
        oddsCap (A.atPoint.D*x) (logit A x) := by
    unfold oddsCap
    split
    · next w => exact h.near r x w
    next w =>
        let y := -38/A.atPoint.D
        have d := h.domain.pos.1
        have e : A.atPoint.D*y = -38 := mul_div_cancel₀ _ d.ne'
        have c : x ≤ y := (mul_le_mul_iff_right₀ d).mp (e.symm ▸ (not_le.mp w).le)
        have v := h.near r y e.ge
        rw [e,uIcc_of_ge (by norm_num : (1.0043:ℝ)* -38 ≤ 0.992* -38)] at v
        obtain ⟨z,_,s⟩ := increment (logit_deriv h) x y
        have k := h.means r z
        have f : 0.946*A.atPoint.D ≤ A.atPoint.D+((A.current z).m-(A.earlier z).m) := by
            linarith only [k.now.1,k.past.2]
        linarith only [s,v.2,e,mul_le_mul_of_nonneg_right f (sub_nonneg.mpr c)]

structure Profile where
    m : ℝ
    n : ℝ
    odds : ℝ

def sample (A : Pairing) (x : ℝ) : Profile :=
    ⟨(A.current x).m,(A.earlier x).m,logit A x⟩

def sampleRate (A V : Pairing) (x : ℝ) : Profile :=
    ⟨(A.currentRate V x).dm,(A.earlierRate V x).dm,logitRate A V x⟩

structure ProfilePoint (D C R x : ℝ) (p q : Profile) : Prop where
    means : Means D x p.m p.n
    angle : oddsCap (D*x) p.odds
    velocity : |q.m|+|q.n| ≤ profileCap D C x
    log : |q.odds-R*x| ≤ profileCap D C x*|x|

theorem sampled (h : Fit i A) (k : Motion i V) (r : ProfileCells) (x : ℝ) :
        ProfilePoint A.atPoint.D V.atPoint.c V.atPoint.D x (sample A x) (sampleRate A V x) :=
    ⟨h.means r x,h.odds r x,h.change k r x,h.adapt k r x⟩

end Lateral.Ribbon

namespace Lateral.Ribbon

variable {t z : ℝ} {f g h f' g' : ℝ → ℝ} {F G : ℝ → ℝ → ℝ}

/-! Differentiation of the finite-band price integrals. The
parameter stays on a closed interval, with derivatives in its interior. -/

structure Guard (t : ℝ) (F : ℝ → ℝ → ℝ) : Prop where
    meas : ∀ z ∈ Icc 0 t, Measurable (F z)
    major : ∃ g, Moderate g ∧ ∀ z ∈ Icc 0 t, ∀ x, |F z x| ≤ g x

structure Varies (t : ℝ) (f f' : ℝ → ℝ) : Prop where
    cont : ContinuousOn f (Icc 0 t)
    deriv : ∀ z ∈ Ioo 0 t, HasDerivAt f (f' z) z

def normalAvg (F : ℝ → ℝ → ℝ) (z : ℝ) := ∫ x, F z x ∂noise

namespace Guard

theorem const (t a : ℝ) : Guard t (fun _ _ => a) :=
    ⟨fun _ _ => measurable_const,_,moderate_const |a|,fun _ _ _ => le_rfl⟩

theorem function (t : ℝ) (a : Moderate f) : Guard t (fun _ => f) :=
    ⟨fun _ _ => a.measurable,_,a.abs,fun _ _ _ => le_rfl⟩

theorem factor (a : ContinuousOn f (Icc 0 t)) : Guard t (fun z _ => f z) := by
    obtain ⟨r,u⟩ := isCompact_Icc.exists_bound_of_continuousOn a
    exact ⟨fun _ _ => measurable_const,_,moderate_const r,fun z e _ => u z e⟩

theorem neg (a : Guard t F) : Guard t (fun z x => -(F z x)) := by
    obtain ⟨g,m,u⟩ := a.major
    exact ⟨fun z e => (a.meas z e).neg,_,m,fun z e x => by rw [abs_neg]; exact u z e x⟩

theorem add (a : Guard t F) (b : Guard t G) :
        Guard t (fun z x => F z x+G z x) := by
    obtain ⟨_,m,u⟩ := a.major
    obtain ⟨_,n,v⟩ := b.major
    exact ⟨fun z e => (a.meas z e).add (b.meas z e),_,m.add n,
        fun z e x => (abs_add_le _ _).trans (add_le_add (u z e x) (v z e x))⟩

theorem sub (a : Guard t F) (b : Guard t G) :
        Guard t (fun z x => F z x-G z x) := by
    simpa only [sub_eq_add_neg] using a.add b.neg

theorem mul (a : Guard t F) (b : Guard t G) :
        Guard t (fun z x => F z x*G z x) := by
    obtain ⟨_,m,u⟩ := a.major
    obtain ⟨_,n,v⟩ := b.major
    refine ⟨fun z e => (a.meas z e).mul (b.meas z e),_,m.mul n,fun z e x => ?_⟩
    rw [abs_mul]
    exact mul_le_mul (u z e x) (v z e x) (abs_nonneg _) ((abs_nonneg _).trans (u z e x))

theorem sq (a : Guard t F) : Guard t (fun z x => F z x^2) := by
    simpa only [pow_two] using a.mul a

theorem div (a : Guard t F) (b : ℝ) : Guard t (fun z x => F z x/b) := by
    simpa only [div_eq_mul_inv] using a.mul (const t b⁻¹)

theorem tilt (k : ContinuousOn f (Icc 0 t)) :
        Guard t (fun z x => Real.exp (f z*x)) := by
    obtain ⟨r,u⟩ := isCompact_Icc.exists_bound_of_continuousOn k
    refine ⟨fun _ _ => by fun_prop,_,moderate_abs_exp r,fun z e x => ?_⟩
    rw [abs_of_pos (Real.exp_pos _),Real.exp_le_exp]
    refine (le_abs_self _).trans ?_
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_right (u z e) (abs_nonneg _)

theorem moderate (a : Guard t F) (i : z ∈ Icc 0 t) : Moderate (F z) := by
    obtain ⟨_,m,u⟩ := a.major
    exact m.majorant (a.meas z i) (u z i)

theorem integral (a : Guard t F) (b : Guard t G)
        (r : ∀ z ∈ Icc 0 t, ∀ x, HasDerivAt (fun y => F y x) (G z x) z) :
        Varies t (normalAvg F) (normalAvg G) := by
    constructor
    · obtain ⟨g,m,u⟩ := a.major
      exact continuousOn_of_dominated (fun z e => (a.meas z e).aestronglyMeasurable)
          (fun z e => .of_forall fun x => by rw [Real.norm_eq_abs]; exact u z e x)
          (m.integrable 0 1) (.of_forall fun x z e => (r z e x).continuousAt.continuousWithinAt)
    intro z e
    obtain ⟨g,m,u⟩ := b.major
    have i := Ioo_subset_Icc_self e
    have j := Icc_mem_nhds e.1 e.2
    obtain ⟨δ,p,q⟩ := Metric.mem_nhds_iff.mp j
    exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le (F := F) (F' := G) (μ := noise) p
        (Eventually.mono j fun y hy => (a.meas y hy).aestronglyMeasurable)
        ((a.moderate i).integrable 0 1) (b.meas z i).aestronglyMeasurable
        (.of_forall fun x y h => by rw [Real.norm_eq_abs]; exact u y (q h) x)
        (m.integrable 0 1) (.of_forall fun x y h => r y (q h) x)).2

end Guard

/-! Algebra of dominated columns on the probability space. Each
column comes with the exact derivative at every parameter. -/

structure Column (t : ℝ) (F G : ℝ → ℝ → ℝ) : Prop where
    val : Guard t F
    rate : Guard t G
    point : ∀ z ∈ Icc 0 t, ∀ x, HasDerivAt (fun y => F y x) (G z x) z

namespace Column

variable {P Q : ℝ → ℝ → ℝ}

theorem sum (a : Column t F G) (b : Column t P Q) :
        Column t (fun z x => F z x+P z x) (fun z x => G z x+Q z x) :=
    ⟨a.val.add b.val,a.rate.add b.rate,fun z e x => (a.point z e x).add (b.point z e x)⟩

theorem sub (a : Column t F G) (b : Column t P Q) :
        Column t (fun z x => F z x-P z x) (fun z x => G z x-Q z x) :=
    ⟨a.val.sub b.val,a.rate.sub b.rate,fun z e x => (a.point z e x).sub (b.point z e x)⟩

theorem mul (a : Column t F G) (b : Column t P Q) :
        Column t (fun z x => F z x*P z x) (fun z x => G z x*P z x + F z x*Q z x) :=
    ⟨a.val.mul b.val,(a.rate.mul b.val).add (a.val.mul b.rate),
        fun z e x => (a.point z e x).mul (b.point z e x)⟩

theorem scale (a : Column t F G) (c : ℝ) :
        Column t (fun z x => c*F z x) (fun z x => c*G z x) :=
    ⟨(Guard.const _ c).mul a.val,(Guard.const _ c).mul a.rate,
        fun z e x => (a.point z e x).const_mul _⟩

theorem minus (a : Column t F G) (c : ℝ) :
        Column t (fun z x => c-F z x) (fun z x => -G z x) :=
    ⟨(Guard.const _ c).sub a.val,a.rate.neg,fun z e x => (a.point z e x).const_sub _⟩

theorem affine (m : ∀ z ∈ Icc 0 t, HasDerivAt f (g z) z) (v : ContinuousOn g (Icc 0 t)) :
        Column t (fun z _ => f z) (fun z _ => g z) :=
    ⟨Guard.factor (show ContinuousOn f (Icc 0 t) from fun z e =>
        (m z e).continuousAt.continuousWithinAt),Guard.factor v,fun z e _ => m z e⟩

theorem sq (a : Column t F G) : Column t (fun z x => (F z x)^2)
        (fun z x => 2*F z x*G z x) := by
    refine ⟨a.val.sq,((Guard.const _ _).mul a.val).mul a.rate,fun z e x => ?_⟩
    simpa using (a.point z e x).pow 2

theorem add_fixed (a : Column t F G) (k : Moderate f) :
        Column t (fun z x => F z x+f x) G :=
    ⟨a.val.add (Guard.function _ k),a.rate,fun z e x => (a.point z e x).add_const _⟩

theorem integral (a : Column t F G) : Varies t (normalAvg F) (normalAvg G) :=
    a.val.integral a.rate a.point

end Column

namespace Varies

theorem constant (t c : ℝ) : Varies t (fun _ => c) (fun _ => 0) :=
    ⟨continuousOn_const,fun _ _ => hasDerivAt_const _ _⟩

theorem sub (a : Varies t f f') (b : Varies t g g') :
        Varies t (fun z => f z-g z) (fun z => f' z-g' z) :=
    ⟨a.cont.sub b.cont,fun z e => (a.deriv z e).sub (b.deriv z e)⟩

theorem mul (a : Varies t f f') (b : Varies t g g') :
        Varies t (fun z => f z*g z) (fun z => f' z*g z+f z*g' z) :=
    ⟨a.cont.mul b.cont,fun z e => (a.deriv z e).mul (b.deriv z e)⟩

theorem scale (a : Varies t f f') (c : ℝ) :
        Varies t (fun z => c*f z) (fun z => c*f' z) :=
    ⟨continuousOn_const.mul a.cont,fun z e => (a.deriv z e).const_mul _⟩

theorem log (a : Varies t f f') (p : ∀ z ∈ Icc 0 t, 0 < f z) :
        Varies t (fun z => Real.log (f z)) (fun z => f' z/f z) :=
    ⟨a.cont.log (fun z e => (p z e).ne'),
        fun z e => (a.deriv z e).log (p z (Ioo_subset_Icc_self e)).ne'⟩

theorem div (a : Varies t f f') (b : Varies t g g') (p : ∀ z ∈ Icc 0 t, 0 < g z) :
        Varies t (fun z => f z/g z) (fun z => (f' z*g z-f z*g' z)/(g z)^2) :=
    ⟨a.cont.div b.cont (fun z e => (p z e).ne'),
        fun z e => (a.deriv z e).div (b.deriv z e) (p z (Ioo_subset_Icc_self e)).ne'⟩

theorem mvt (a : Varies t f f') (h : 0 < t) : ∃ z ∈ Ioo 0 t, Delta t (f t) (f 0) = f' z := by
    obtain ⟨z,e,k⟩ := exists_hasDerivAt_eq_slope _ _ h a.cont a.deriv
    exact ⟨z,e,by rw [Delta,← sub_zero t]; simpa using k.symm⟩

end Varies

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

variable {A B V : Pairing}

/-! Uniform Gaussian domination on each parameter chord for the
two means and their derivatives, including the omitted half-line. -/

theorem cap_major {D C M : ℝ} (a : 8.4 ≤ D) (b : D ≤ M) (x : ℝ) :
        profileCap D C x ≤ (0.75+0.07*|C|)*(1+3*|x|+(1+M*|x|)^2) := by
    have c : 1 ≤ D := by linarith only [a]
    have k : 0 < D := by linarith
    have y : 0 ≤ M := k.le.trans b
    unfold profileCap budget
    apply mul_le_mul (div_le_self (by positivity) c) _ _ (by positivity)
    · split
      · have w := div_le_self (show 0 ≤ 3*|x| by positivity) c
        linarith only [w,sq_nonneg (1+M*|x|)]
      rw [abs_mul,abs_of_pos k]
      exact (show (1+D*|x|)^2 ≤ (1+M*|x|)^2 by gcongr).trans
          (le_add_of_nonneg_left (by positivity))
    split <;> positivity

theorem profile_cont (h : Fit i A) :
        Continuous (fun x => (A.current x).m) ∧ Continuous (fun x => (A.earlier x).m) := by
    have a := shift_cont h.now.cont (A.atPoint.now 0) h.domain.pos.2.2
    have b := shift_cont h.past.cont (A.atPoint.past 0) h.domain.pos.2.1
    simp only [Coord.now_left,Coord.past_left] at a b
    exact ⟨a,b⟩

theorem profile_rate_cont (h : Fit i A) (k : Motion i V) :
        Continuous (fun x => (A.currentRate V x).dm) ∧
        Continuous (fun x => (A.earlierRate V x).dm) := by
    have a := dm_cont h.now.cont k.cn (A.atPoint.now 0) (V.atPoint.now 0) h.domain.pos.2.2
    have b := dm_cont h.past.cont k.cp (A.atPoint.past 0) (V.atPoint.past 0) h.domain.pos.2.1
    simp only [Coord.now_left,Coord.past_left] at a b
    exact ⟨a,b⟩

def ceiling (A B : Pairing) := max A.atPoint.D B.atPoint.D

theorem Ray.top (h : Ray i A B t) (e : z ∈ Icc 0 t) :
        (A.slide B t z).atPoint.D ≤ ceiling A B := by
    obtain ⟨m,n⟩ := cast_coeff h.pos e
    change cast _ _ _ _ ≤ _
    rw [cast_eq]
    refine (add_le_add (mul_le_mul_of_nonneg_left (le_max_left _ B.atPoint.D) m)
        (mul_le_mul_of_nonneg_left (le_max_right A.atPoint.D _) n)).trans_eq ?_
    unfold ceiling
    ring

def roof (A B V : Pairing) (x : ℝ) :=
    (0.75+0.07*|V.atPoint.c|)*(1+3*|x|+(1+ceiling A B*|x|)^2)

theorem roof_mod (A B V : Pairing) : Moderate (roof A B V) := by
    unfold roof
    fun_prop

theorem Ray.high (h : Ray i A B t) (r : ProfileCells) (e : z ∈ Icc 0 t) (x : ℝ) :
        |((A.slide B t z).currentRate (A.step B t) x).dm|+
        |((A.slide B t z).earlierRate (A.step B t) x).dm| ≤ roof A B (A.step B t) x :=
    ((h.fit e).change h.speed r x).trans (cap_major (h.fit e).domain.lower (h.top e) x)

theorem Ray.means (h : Ray i A B t) (r : ProfileCells) :
        Column t (fun z x => ((A.slide B t z).current x).m)
            (fun z x => ((A.slide B t z).currentRate (A.step B t) x).dm) ∧
        Column t (fun z x => ((A.slide B t z).earlier x).m)
            (fun z x => ((A.slide B t z).earlierRate (A.step B t) x).dm) := by
    refine ⟨⟨⟨fun z e => (profile_cont (h.fit e)).1.measurable,_,
        moderate_const (0.107*ceiling A B),?_⟩,⟨fun z e =>
        (profile_rate_cont (h.fit e) h.speed).1.measurable,_,roof_mod A B (A.step B t),
        fun z e x => (le_add_of_nonneg_right (abs_nonneg _)).trans (h.high r e x)⟩,
        fun z e x => (h.now x).mean (t := z) (h.fit e).domain.pos.2.2⟩,
        ⟨⟨fun z e => (profile_cont (h.fit e)).2.measurable,_,
        moderate_const (0.054*ceiling A B),?_⟩,⟨fun z e =>
        (profile_rate_cont (h.fit e) h.speed).2.measurable,_,roof_mod A B (A.step B t),
        fun z e x => (le_add_of_nonneg_left (abs_nonneg _)).trans (h.high r e x)⟩,
        fun z e x => (h.past x).mean (t := z) (h.fit e).domain.pos.2.1⟩⟩
    · intro z e x
      have m := ((h.fit e).means r x).now
      rw [abs_of_nonneg m.1]
      exact m.2.trans (mul_le_mul_of_nonneg_left (h.top e) (by norm_num))
    intro z e x
    have m := ((h.fit e).means r x).past
    rw [abs_of_nonneg m.1]
    exact m.2.trans (mul_le_mul_of_nonneg_left (h.top e) (by norm_num))

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

variable {A B V : Pairing}

open Cloud

/-! Differentiate the anchored posterior fraction. Only the log
odds derivative needs a growth estimate, since the fraction lies in [0,1]. -/

theorem logistic_mem (x : ℝ) : logistic x ∈ Icc (0:ℝ) 1 := by
    have h := Real.exp_pos x
    unfold logistic
    exact ⟨by positivity,(div_le_iff₀ (by positivity)).mpr (by linarith)⟩

theorem logistic_deriv (x : ℝ) :
        HasDerivAt logistic (logistic x*(1-logistic x)) x := by
    have h := Real.exp_pos x
    apply ((Real.hasDerivAt_exp x).div ((Real.hasDerivAt_exp x).const_add 1)
        (by positivity)).congr_deriv
    unfold logistic
    field_simp

theorem Fit.logit_cont (h : Fit i A) : Continuous (logit A) :=
    continuous_iff_continuousAt.mpr fun x => (logit_deriv h x).continuousAt

theorem Fit.logit_rate_cont (h : Fit i A) (k : Motion i V) : Continuous (logitRate A V) := by
    have j : Continuous (balanceRate A V) :=
        continuous_iff_continuousAt.mpr fun x => (balance_mixed h k x).continuousAt
    exact (continuous_const.mul continuous_id').add (j.sub continuous_const)

theorem Ray.rate_guard (h : Ray i A B t) (r : ProfileCells) :
        Guard t (fun z => logitRate (A.slide B t z) (A.step B t)) := by
    let v := A.step B t
    refine ⟨fun z e => ((h.fit e).logit_rate_cont h.speed).measurable,_,
        ((roof_mod A B v).mul moderate_id.abs).add
            ((moderate_const |v.atPoint.D|).mul moderate_id.abs),fun z e x => ?_⟩
    have d := ((h.fit e).adapt h.speed r x).trans
        (mul_le_mul_of_nonneg_right (cap_major (h.fit e).domain.lower (h.top e) x)
            (abs_nonneg x))
    rw [← abs_mul]
    have u := abs_sub_le (logitRate (A.slide B t z) v x) (v.atPoint.D*x) 0
    rw [sub_zero,sub_zero] at u
    exact u.trans (add_le_add d le_rfl)

def chance (p : Profile) := logistic p.odds

def chanceRate (p q : Profile) := chance p*(1-chance p)*q.odds

theorem Ray.chance (h : Ray i A B t) (r : ProfileCells) :
        Column t (fun z x => Ribbon.chance (sample (A.slide B t z) x))
            (fun z x => chanceRate (sample (A.slide B t z) x)
                (sampleRate (A.slide B t z) (A.step B t) x)) := by
    have k : Continuous logistic :=
        continuous_iff_continuousAt.mpr fun x => (logistic_deriv x).continuousAt
    have f : Guard t (fun z x => Ribbon.chance (sample (A.slide B t z) x)) := by
        refine ⟨fun z e => (k.comp (h.fit e).logit_cont).measurable,_,
            moderate_const 1,fun z e x => ?_⟩
        have m := logistic_mem (Ribbon.logit (A.slide B t z) x)
        exact (abs_of_nonneg m.1).trans_le m.2
    exact ⟨f,(f.mul ((Guard.const t 1).sub f)).mul (h.rate_guard r),fun z e x =>
        (logistic_deriv _).comp z (h.logit e x)⟩

end Lateral.Ribbon

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

variable {A B V : Pairing}

/-! Adjacent price columns and their exact scalar rates. The
Gaussian density at the crossing is factored out of all three entries. -/

def dinv (D R : ℝ) := -R/D^2

def gain (D : ℝ) (p : Profile) := 1+(p.m-p.n)*D⁻¹

def gainRate (D R : ℝ) (p q : Profile) :=
    (q.m-q.n)*D⁻¹ + (p.m-p.n)*dinv D R

def ell (D : ℝ) (p : Profile) := gain D p*chance p

def ellRate (D R : ℝ) (p q : Profile) :=
    gainRate D R p q*chance p+gain D p*chanceRate p q

def slide (D u : ℝ) (p : Profile) := (u-p.m)*D⁻¹

def slideRate (D R u : ℝ) (p q : Profile) := -q.m*D⁻¹+(u-p.m)*dinv D R

def priceQ (D u : ℝ) (p : Profile) := (ell D p)^2+2*slide D u p*ell D p

def rateQ (D R u : ℝ) (p q : Profile) :=
    2*ell D p*ellRate D R p q+
        (2*slideRate D R u p q*ell D p+2*slide D u p*ellRate D R p q)

def priceJ (D c u x : ℝ) (p : Profile) :=
    (c+u+x)*priceQ D u p-2*D⁻¹*ell D p

def rateJ (D c R C u x : ℝ) (p q : Profile) :=
    (C*priceQ D u p+(c+u+x)*rateQ D R u p q)-
        (2*dinv D R*ell D p+2*D⁻¹*ellRate D R p q)

def factor (c u x : ℝ) := (phi 0)⁻¹*Real.exp (-(c+u)*x)
def factorRate (c C u x : ℝ) := (phi 0)⁻¹*(Real.exp (-(c+u)*x)*(-C*x))

structure Packet where
    q : ℝ
    j : ℝ
    p : ℝ

def packet (D c u x : ℝ) (p : Profile) : Packet :=
    ⟨factor c 0 x*priceQ D 0 p,factor c 0 x*priceJ D c 0 x p,
        factor c u x*priceJ D c u x p⟩

def packetRate (D c R C u x : ℝ) (p q : Profile) : Packet :=
    ⟨factorRate c C 0 x*priceQ D 0 p + factor c 0 x*rateQ D R 0 p q,
        factorRate c C 0 x*priceJ D c 0 x p + factor c 0 x*rateJ D c R C 0 x p q,
        factorRate c C u x*priceJ D c u x p + factor c u x*rateJ D c R C u x p q⟩

def kernel (A : Pairing) (u x : ℝ) :=
    packet A.atPoint.D A.atPoint.c u x (sample A x)

def kernelRate (A V : Pairing) (u x : ℝ) :=
    packetRate A.atPoint.D A.atPoint.c V.atPoint.D V.atPoint.c u x
        (sample A x) (sampleRate A V x)

theorem ray_distance (A B : Pairing) (t : ℝ) :
        Varies t (fun z => (A.slide B t z).atPoint.D) (fun _ => (A.step B t).atPoint.D) := by
    have d (z : ℝ) := cast_deriv t A.atPoint.D B.atPoint.D z
    exact ⟨fun z _ => (d z).continuousAt.continuousWithinAt,fun z _ => d z⟩

theorem ray_angle (A B : Pairing) (t : ℝ) :
        Continuous (fun z => (A.slide B t z).atPoint.c) :=
    continuous_iff_continuousAt.mpr fun z => (cast_deriv t A.atPoint.c B.atPoint.c z).continuousAt

theorem Ray.recip (h : Ray i A B t) :
        Column t (fun z _ => (A.slide B t z).atPoint.D⁻¹)
            (fun z _ => dinv (A.slide B t z).atPoint.D (A.step B t).atPoint.D) := by
    apply Column.affine
    · intro z e
      exact (cast_deriv t A.atPoint.D B.atPoint.D z).inv (h.fit e).domain.pos.1.ne'
    exact continuousOn_const.div ((ray_distance A B t).cont.pow 2)
        (fun z e => pow_ne_zero _ (h.fit e).domain.pos.1.ne')

theorem ray_factor (A B : Pairing) (t u : ℝ) :
        Column t (fun z x => factor (A.slide B t z).atPoint.c u x)
            (fun z x => factorRate (A.slide B t z).atPoint.c (A.step B t).atPoint.c u x) := by
    have k := Guard.tilt (t := t) ((ray_angle A B t).add continuous_const
        (g := fun _ => u)).neg.continuousOn
    refine Column.scale (G := fun z x => Real.exp (-((A.slide B t z).atPoint.c+u)*x)*
        (-(A.step B t).atPoint.c*x)) ⟨k,k.mul ((Guard.const _ _).mul
            (Guard.function _ moderate_id)),?_⟩ _
    intro z _ x
    exact ((((cast_deriv t A.atPoint.c B.atPoint.c z).add_const u).neg).mul_const x).exp

/-! Domination and differentiation for Q(0), J(0), and J(u).
All three columns use the same two profiles at each observation. -/

theorem Ray.ell (h : Ray i A B t) (r : ProfileCells) :
        Column t (fun z x => Ribbon.ell (A.slide B t z).atPoint.D (sample (A.slide B t z) x))
            (fun z x => ellRate (A.slide B t z).atPoint.D (A.step B t).atPoint.D
                (sample (A.slide B t z) x) (sampleRate (A.slide B t z) (A.step B t) x)) := by
    obtain ⟨a,b⟩ := h.means r
    have k := (a.sub b).mul h.recip
    have w := k.add_fixed (moderate_const 1)
    simp only [add_comm _ (1:ℝ)] at w
    exact w.mul (h.chance r)

theorem Ray.priceQ (h : Ray i A B t) (r : ProfileCells) (u : ℝ) :
        Column t (fun z x => Ribbon.priceQ (A.slide B t z).atPoint.D u (sample (A.slide B t z) x))
            (fun z x => rateQ (A.slide B t z).atPoint.D (A.step B t).atPoint.D u
                (sample (A.slide B t z) x) (sampleRate (A.slide B t z) (A.step B t) x)) := by
    have k := h.ell r
    have s := (((h.means r).1.minus u).mul h.recip).scale 2
    exact k.sq.sum (s.mul k)

theorem Ray.priceJ (h : Ray i A B t) (r : ProfileCells) (u : ℝ) :
        Column t (fun z x => Ribbon.priceJ (A.slide B t z).atPoint.D
                (A.slide B t z).atPoint.c u x (sample (A.slide B t z) x))
            (fun z x => rateJ (A.slide B t z).atPoint.D (A.slide B t z).atPoint.c
                (A.step B t).atPoint.D (A.step B t).atPoint.c u x
                (sample (A.slide B t z) x) (sampleRate (A.slide B t z) (A.step B t) x)) := by
    have c := Column.affine (t := t) (g := fun _ => (A.step B t).atPoint.c)
        (fun z _ => (cast_deriv t A.atPoint.c B.atPoint.c z).add_const u)
        continuousOn_const
    exact ((c.add_fixed moderate_id).mul (h.priceQ r u)).sub ((h.recip.scale 2).mul (h.ell r))

def columns (A B : Pairing) (t u : ℝ) (f : Packet → ℝ) :=
    Column t (fun z x => f (kernel (A.slide B t z) u x))
        (fun z x => f (kernelRate (A.slide B t z) (A.step B t) u x))

theorem Ray.columns (h : Ray i A B t) (r : ProfileCells) (u : ℝ) :
        Ribbon.columns A B t u Packet.q ∧
        Ribbon.columns A B t u Packet.j ∧
        Ribbon.columns A B t u Packet.p :=
    ⟨(ray_factor A B t 0).mul (h.priceQ r 0),(ray_factor A B t 0).mul (h.priceJ r 0),
        (ray_factor A B t u).mul (h.priceJ r u)⟩

def collect (F : ℝ → Packet) : Packet :=
    ⟨∫ x, (F x).q ∂noise,∫ x, (F x).j ∂noise,∫ x, (F x).p ∂noise⟩

def packetOf (A : Pairing) (u : ℝ) := collect (kernel A u)

def rateOf (A V : Pairing) (u : ℝ) := collect (kernelRate A V u)

def finite (F : ℝ → Packet) :=
    Integrable (fun x => (F x).q) noise ∧ Integrable (fun x => (F x).j) noise ∧
    Integrable (fun x => (F x).p) noise

theorem Ray.finite (h : Ray i A B t) (r : ProfileCells) (u : ℝ) (e : z ∈ Icc 0 t) :
        Ribbon.finite (kernel (A.slide B t z) u) ∧
        Ribbon.finite (kernelRate (A.slide B t z) (A.step B t) u) := by
    obtain ⟨q,j,p⟩ := h.columns r u
    exact ⟨⟨(q.val.moderate e).integrable 0 1,(j.val.moderate e).integrable 0 1,
        (p.val.moderate e).integrable 0 1⟩,⟨(q.rate.moderate e).integrable 0 1,
        (j.rate.moderate e).integrable 0 1,(p.rate.moderate e).integrable 0 1⟩⟩

end Lateral.Ribbon

end

end Witsenhausen.Anchor

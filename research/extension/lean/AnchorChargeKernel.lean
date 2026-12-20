import AnchorFlux

/-! Signed and absolute upper certificates for a scalar support test.
The selected value at each site need not be a measurable function. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Quad

variable {μ : Measure ℝ} {S : ℝ → ℝ → Prop} {f : ℝ → ℝ} {r d : ℝ}

theorem Below.bound (a : Below μ S r) (i : Integrable f μ)
        (k : ∀ᵐ x ∂μ, ∀ v, S x v → v ≤ f x) : r ≤ ∫ x, f x ∂μ := by
    have b : ENNReal.ofReal r + (∫⁻ x, ENNReal.ofReal (-f x) ∂μ) ≤
            ENNReal.ofReal (-r) + (∫⁻ x, ENNReal.ofReal (f x) ∂μ) := by
        refine (add_le_add le_rfl (lintegral_mono_ae ?_)).trans
            (a.trans (add_le_add le_rfl (lintegral_mono_ae ?_)))
        · filter_upwards [k] with x h
          exact le_iInf fun v => ENNReal.ofReal_le_ofReal (neg_le_neg (h _ v.2))
        filter_upwards [k] with x h
        exact iSup_le fun v => ENNReal.ofReal_le_ofReal (h _ v.2)
    have n := signed_finite (f := fun x => -f x) i.neg
    have p := signed_finite i
    rw [← ENNReal.toReal_le_toReal (ENNReal.add_ne_top.mpr ⟨ENNReal.ofReal_ne_top,n⟩)
        (ENNReal.add_ne_top.mpr ⟨ENNReal.ofReal_ne_top,p⟩),
        ENNReal.toReal_add ENNReal.ofReal_ne_top n, ENNReal.toReal_add ENNReal.ofReal_ne_top p,
        ENNReal.toReal_ofReal',ENNReal.toReal_ofReal'] at b
    rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part i]
    rcases le_total 0 r with h|h
    · rw [max_eq_left h,max_eq_right (neg_nonpos.mpr h)] at b
      linarith only [b]
    rw [max_eq_right h,max_eq_left (neg_nonneg.mpr h)] at b
    linarith only [b]

theorem Below.nonpos (a : Below μ S r) (k : ∀ᵐ x ∂μ, ∀ v, S x v → v ≤ 0) : r ≤ 0 := by
    simpa only [integral_zero] using a.bound (integrable_zero _ _ _) k

theorem Below.charge (a : Below μ S r) {w : ℝ → ℝ≥0∞}
        (k : ∀ x v, S x v → ENNReal.ofReal v ≤ w x)
        (i : (∫⁻ x, w x ∂μ) ≤ ENNReal.ofReal d) (p : 0 ≤ d) : r ≤ d := by
    rcases le_total r 0 with h|h
    · exact h.trans p
    apply (ENNReal.ofReal_le_ofReal_iff p).mp
    have b := (le_self_add.trans a)
    rw [ENNReal.ofReal_of_nonpos (neg_nonpos.mpr h),zero_add] at b
    exact b.trans ((lintegral_mono (fun x => iSup_le fun v => k x _ v.2)).trans i)

theorem Hull.charge (a : Hull μ S r) {w : ℝ → ℝ≥0∞}
        (k : ∀ x v, S x v → ENNReal.ofReal |v| ≤ w x)
        (i : (∫⁻ x, w x ∂μ) ≤ ENNReal.ofReal d) (p : 0 ≤ d) : |r| ≤ d := by
    have g (c : ℝ) (e : |c| = 1) : c*r ≤ d := by
        refine (a c).charge ?_ i p
        rintro x _ ⟨v,h,rfl⟩
        apply le_trans _ (k x v h)
        apply ENNReal.ofReal_le_ofReal
        exact (le_abs_self _).trans_eq (by rw [abs_mul,e,one_mul])
    have low : -r ≤ d := by simpa using g (-1) (by norm_num)
    exact abs_le.mpr ⟨neg_le.mp low,by simpa using g 1 abs_one⟩

end Quad

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

/-! The three Gaussian kernels for the addition of a population.
The derivative in u holds at a fixed relative observation. -/

inductive Order
    | risk | force | slope

def step (r : Bool) (f g : Flux) :=
    if r then (f+g).rate-f.rate else (f+g).mean-f.mean

def square (r : Bool) (f g : Flux) (u : ℝ) :=
    if r then 2*((f+g).mean-u)*(f+g).rate-2*(f.mean-u)*f.rate
    else ((f+g).mean-u)^2-(f.mean-u)^2

def kernel (r : Bool) (f g : Flux) (u x : ℝ) : Order → ℝ
    | .risk => square r f g u
    | .force => -(x-u)*square r f g u+2*step r f g
    | .slope => (1-(x-u)^2)*square r f g u+4*(x-u)*step r f g

def shifted (r : Bool) (f g : Flux) (x : ℝ) (o : Order) (u : ℝ) :=
    Anchor.tilt u x*kernel r f g u x o

theorem at_risk (u x : ℝ) (r : Bool) (f g : Flux) :
        readAt u r .risk x (f+g)-readAt u r .risk x f = shifted r f g x .risk 0 := by
    cases r <;> simp [readAt,Item.read,onePacket,oneRate,shifted,Anchor.tilt,kernel,square]

theorem at_force (u x : ℝ) (r : Bool) (f g : Flux) :
        readAt u r .force x (f+g)-readAt u r .force x f = shifted r f g x .force u := by
    cases r <;> simp only [readAt,Item.read,onePacket,oneRate,shifted,kernel,square,step,
        atForce,atRate,force,if_true,Bool.false_eq_true,if_false] <;> ring

theorem at_start (u x : ℝ) (r : Bool) (f g : Flux) :
        readAt u r .start x (f+g)-readAt u r .start x f = shifted r f g x .force 0 := by
    rw [← at_force]
    cases r <;> rfl

theorem at_change (u x : ℝ) (r : Bool) (f g : Flux) :
        readAt u r .change x (f+g)-readAt u r .change x f =
            shifted r f g x .force u-shifted r f g x .force 0 := by
    rw [← at_force,← at_start u]
    cases r <;> simp [readAt,Item.read] <;> ring

theorem change (r : Bool) (f g : Flux) (x u : ℝ) :
        HasDerivAt (shifted r f g x .force) (shifted r f g x .slope u) u := by
    have h := hasDerivAt_id' u
    have t := ((h.mul_const x).sub ((h.pow 2).div_const 2)).exp
    have q : HasDerivAt (square r f g) (-2*step r f g) u := by
        cases r
        · apply (((h.const_sub (f+g).mean).pow 2).sub
              ((h.const_sub f.mean).pow 2)).congr_deriv
          simp only [step,Bool.false_eq_true,if_false]
          ring
        apply ((((h.const_sub (f+g).mean).const_mul 2).mul_const (f+g).rate).sub
            (((h.const_sub f.mean).const_mul 2).mul_const f.rate)).congr_deriv
        simp only [step,if_true]
        ring
    apply (t.mul ((((h.const_sub x).neg).mul q).add_const (2*step r f g))).congr_deriv
    simp only [shifted,Anchor.tilt,kernel,Pi.neg_apply,Pi.mul_apply,Pi.sub_apply,Pi.pow_apply]
    ring

theorem integrate (r : Bool) (f g : Flux) (x : ℝ) (h : 0 ≤ u) :
        shifted r f g x .force u-shifted r f g x .force 0 =
            ∫ v in Ioc 0 u, shifted r f g x .slope v := by
    have v : Continuous (fun v => shifted r f g x .slope v) := by
        cases r <;> simp only [shifted,kernel,square,Anchor.tilt,if_true,Bool.false_eq_true,
            if_false] <;> fun_prop
    rw [← intervalIntegral.integral_of_le h]
    exact (intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le h
        (fun y _ => (change r f g x y).continuousAt.continuousWithinAt)
        (fun y _ => change r f g x y) (v.intervalIntegrable _ _)).symm

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

variable {S : ℝ → Flux → Flux → Prop} {o : Order}
variable {W : Order → ℝ → ℝ → ℝ}

/-! Normalize the two masses once. The velocity of the increment
contains the share derivative as well as both mean derivatives. -/

def share (f g : Flux) := g.mass/(f.mass+g.mass)
def logSpeed (f : Flux) := f.dm/f.mass

structure Mix (f g : Flux) : Prop where
    base : 0 < f.mass
    extra : 0 < g.mass

namespace Mix

variable (h : Mix f g)
include h

theorem total : 0 < f.mass+g.mass := add_pos h.base h.extra

theorem portion : share f g ∈ Ioo (0:ℝ) 1 :=
    ⟨div_pos h.extra h.total,(div_lt_one h.total).mpr (lt_add_of_pos_left _ h.base)⟩

theorem odds : share f g/(1-share f g) = g.mass/f.mass := by
    have d := h.base.ne'
    have e := h.total.ne'
    rw [div_eq_iff (sub_pos.mpr h.portion.2).ne']
    unfold share
    field_simp
    ring

theorem shift : step false f g = share f g*(g.mean-f.mean) := by
    have a := h.base.ne'
    have b := h.extra.ne'
    have c := h.total.ne'
    simp only [step,Bool.false_eq_true,if_false,share,Flux.mean,Flux.mass_add,Flux.first_add]
    field_simp
    ring

theorem derivative : step true f g =
        share f g*(g.rate-f.rate) +
        share f g*(1-share f g)*(g.mean-f.mean)*(logSpeed g-logSpeed f) := by
    have a := h.base.ne'
    have b := h.extra.ne'
    have c := h.total.ne'
    simp only [step,if_true,share,Flux.rate,logSpeed,Flux.mean,Flux.mass_add,Flux.first_add,
        Flux.dn_add,Flux.dm_add]
    field_simp
    ring

theorem movement {L : ℝ} (w : |g.mean-f.mean| ≤ L) :
        |step false f g| ≤ share f g*L := by
    rw [h.shift,abs_mul,abs_of_pos h.portion.1]
    exact mul_le_mul_of_nonneg_left w h.portion.1.le

theorem drift {L R W : ℝ} (m : |g.rate-f.rate| ≤ R)
        (k : |g.mean-f.mean| ≤ L) (i : |logSpeed g-logSpeed f| ≤ W) :
        |step true f g| ≤ share f g*R+share f g*(1-share f g)*L*W := by
    have q := h.portion.1
    have l := sub_pos.mpr h.portion.2
    rw [h.derivative]
    apply (abs_add_le _ _).trans
    simp only [abs_mul,abs_of_pos q,abs_of_pos l]
    exact add_le_add (mul_le_mul_of_nonneg_left m q.le)
        (mul_le_mul (mul_le_mul_of_nonneg_left k (by positivity)) i (abs_nonneg _)
            (mul_nonneg (by positivity) ((abs_nonneg _).trans k)))

end Mix

theorem pair : square false f g u =
        step false f g*((f+g).mean-u+(f.mean-u)) := by
    simp only [square,step,Bool.false_eq_true,if_false]
    ring

theorem path : square true f g u =
        2*(step false f g*f.rate+((f+g).mean-u)*step true f g) := by
    simp only [square,step,Bool.false_eq_true,if_false,if_true]
    ring

theorem joint {L : ℝ} (h : |f.mean-v| ≤ L) {w : ℝ} (k : |step false f g| ≤ w) :
        |(f+g).mean-v| ≤ L+w := by
    rw [show (f+g).mean-v = f.mean-v+step false f g by
        simp only [step,Bool.false_eq_true,if_false]
        ring]
    exact (abs_add_le _ _).trans (add_le_add h k)

theorem undotted (h : |step false f g| ≤ a)
        (w : |(f+g).mean-v| ≤ b) (u : |f.mean-v| ≤ c) :
        |square false f g v| ≤ a*(b+c) := by
    rw [pair,abs_mul]
    exact mul_le_mul h ((abs_add_le _ _).trans (add_le_add w u)) (abs_nonneg _)
        ((abs_nonneg _).trans h)

theorem dotted {s : ℝ} (h : |step false f g| ≤ a) (k : |f.rate| ≤ s)
        (w : |(f+g).mean-v| ≤ b) (u : |step true f g| ≤ c) :
        |square true f g v| ≤ 2*(a*s+b*c) := by
    rw [path,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 2)]
    refine mul_le_mul_of_nonneg_left ((abs_add_le _ _).trans ?_) (by norm_num)
    rw [abs_mul,abs_mul]
    exact add_le_add (mul_le_mul h k (abs_nonneg _) ((abs_nonneg _).trans h))
        (mul_le_mul w u (abs_nonneg _) ((abs_nonneg _).trans w))

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

variable {S : ℝ → Flux → Flux → Prop} {o : Order}
variable {W : Order → ℝ → ℝ → ℝ}

namespace Front

/-! The four fractional-odds maxima are checked by raising to the
twentieth power. Only positive logarithm arguments occur. -/

theorem maximum {p : ℝ} (e : p ∈ Ioo (0:ℝ) 1)
        (m n : ℕ) (i : 0 < a) (j : a < 1) (b : (m:ℝ)*(1-a) = n*a) :
        p^m*(1-p)^n ≤ a^m*(1-a)^n := by
    have k := e.1
    have h := sub_pos.mpr e.2
    have d := sub_pos.mpr j
    have s (x y : ℝ) (x₀ : 0 < x) (y₀ : 0 < y) :
            Real.log x-Real.log y ≤ (x-y)/y := by
        rw [← Real.log_div x₀.ne' y₀.ne',sub_div,div_self y₀.ne']
        exact Real.log_le_sub_one_of_pos (div_pos x₀ y₀)
    rw [← Real.log_le_log_iff (by positivity) (by positivity),
        Real.log_mul (by positivity) (by positivity),Real.log_mul (by positivity) (by positivity),
        Real.log_pow,Real.log_pow,Real.log_pow,Real.log_pow]
    have w : m*((p-a)/a)+n*((1-p-(1-a))/(1-a)) = (0:ℝ) := by
        field_simp
        linear_combination (p-a)*b
    linarith only [w,mul_le_mul_of_nonneg_left (s p a k i) (Nat.cast_nonneg (α := ℝ) m),
        mul_le_mul_of_nonneg_left (s _ _ h d) (Nat.cast_nonneg (α := ℝ) n)]

theorem oddsPower {p t : ℝ} (e : p ∈ Ioo (0:ℝ) 1)
        (k : p/(1-p) ≤ Real.exp t) (m n : ℕ) (w : 0 ≤ b)
        (h : (p^m*(1-p)^n)^20 ≤ (p/(1-p))^13*b^20) :
        p^m*(1-p)^n ≤ b*Real.exp (0.65*t) := by
    have g := pow_le_pow_left₀ (div_nonneg e.1.le (sub_nonneg.mpr e.2.le)) k 13
    apply le_of_pow_le_pow_left₀ (by decide : 20 ≠ 0) (by positivity)
    refine h.trans ((mul_le_mul_of_nonneg_right g (pow_nonneg w 20)).trans_eq ?_)
    rw [mul_pow,← Real.exp_nat_mul,← Real.exp_nat_mul,mul_comm _ (b^20)]
    push_cast
    ring_nf

structure Powers (p s : ℝ) : Prop where
    one : p ≤ 0.524*s
    mixed : p*(1-p) ≤ 0.396*s
    two : p^2 ≤ 0.284*s
    cubic : p^2*(1-p) ≤ 0.127*s

theorem powers {p t : ℝ} (e : p ∈ Ioo (0:ℝ) 1) (k : p/(1-p) ≤ Real.exp t) :
        Powers p (Real.exp (0.65*t)) := by
    have j := sub_pos.mpr e.2
    have r {a b : ℝ} (m n : ℕ) (w : 0 ≤ b) (l h : ℕ) (d : 0 < a) (u : a < 1)
            (g : (l:ℝ)*(1-a) = h*a) (x : a^l*(1-a)^h ≤ b^20)
            (y : m*20 = 13+l) (z : n*20+13 = h) :
            p^m*(1-p)^n ≤ b*Real.exp (0.65*t) := by
        apply oddsPower e k m n w
        rw [div_pow,div_mul_eq_mul_div,le_div_iff₀ (by positivity : 0 < (1-p)^13),
            mul_pow,← pow_mul,← pow_mul,y,pow_add,mul_assoc,mul_assoc,← pow_add,z]
        exact mul_le_mul_of_nonneg_left ((maximum e l h d u g).trans x) (pow_nonneg e.1.le _)
    constructor
    · simpa only [pow_one,pow_zero,mul_one] using r (a := 0.35) (b := 0.524)
          1 0 (by norm_num) 7 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
          (by decide) (by decide)
    · simpa only [pow_one] using r (a := 0.175) (b := 0.396)
          1 1 (by norm_num) 7 33 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
          (by decide) (by decide)
    · simpa only [pow_zero,mul_one] using r (a := 0.675) (b := 0.284)
          2 0 (by norm_num) 27 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
          (by decide) (by decide)
    simpa only [pow_one] using r (a := 0.45) (b := 0.127)
        2 1 (by norm_num) 27 33 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
        (by decide) (by decide)

end Front

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

variable {S : ℝ → Flux → Flux → Prop} {W : ℝ → ℝ → ℝ≥0∞}

/-! Uniform integration in the test displacement. Tonelli applies to a
nonnegative Borel majorant before taking any support supremum. -/

structure Covers (S : ℝ → Flux → Flux → Prop) (r : Bool)
        (o : Order) (v : ℝ) (w : ℝ → ℝ≥0∞) (c : ℝ) : Prop where
    pos : 0 ≤ c
    bounded : ∀ x f g, S x f g → ENNReal.ofReal |shifted r f g x o v| ≤ w x
    price : (∫⁻ x, w x ∂noise) ≤ ENNReal.ofReal c

theorem incremental (e : 0 ≤ u) (m : Measurable (uncurry W))
        (h : ∀ v ∈ Icc 0 u, Covers S r .slope v (W v) c) :
        Toll S u r .change (c*u) := by
    intro y q
    let w x := ∫⁻ v in Ioc 0 u, W v x
    have p := (h 0 ⟨le_rfl,e⟩).pos
    refine q.charge (w := w) ?_ ?_ (mul_nonneg p e)
    · rintro x _ ⟨f,g,k,rfl⟩
      rw [at_change,integrate r f g x e,← Real.enorm_eq_ofReal_abs]
      refine (enorm_integral_le_lintegral_enorm _).trans (lintegral_mono_ae ?_)
      filter_upwards [ae_restrict_mem measurableSet_Ioc] with v i
      rw [Real.enorm_eq_ofReal_abs]
      exact (h v (Ioc_subset_Icc_self i)).bounded x f g k
    have n : Measurable (uncurry fun x v => W v x) := m.comp measurable_swap
    unfold w
    rw [lintegral_lintegral_swap n.aemeasurable]
    refine (lintegral_mono_ae (g := fun _ => ENNReal.ofReal c) ?_).trans_eq ?_
    · filter_upwards [ae_restrict_mem measurableSet_Ioc] with v i
      exact (h v (Ioc_subset_Icc_self i)).price
    rw [lintegral_const,Measure.restrict_apply_univ,Real.volume_Ioc,sub_zero,ENNReal.ofReal_mul p]

theorem separate {B A : ℝ → ℝ≥0∞} (m : Measurable B)
        (h : Covers S r .force u B b) (k : Covers S r .force 0 A a) :
        Toll S u r .change (b+a) := by
    intro y q
    refine q.charge (w := fun x => B x+A x) ?_ ?_ (add_nonneg h.pos k.pos)
    · rintro x _ ⟨f,g,i,rfl⟩
      rw [at_change]
      refine (ENNReal.ofReal_le_ofReal (abs_sub _ _)).trans ?_
      rw [ENNReal.ofReal_add (abs_nonneg _) (abs_nonneg _)]
      exact add_le_add (h.bounded x f g i) (k.bounded x f g i)
    rw [lintegral_add_left m,ENNReal.ofReal_add h.pos k.pos]
    exact add_le_add h.price k.price

def cost (r : Bool) (x w : ℝ) := (if r then x else x/200)*w

structure Series (S : ℝ → Flux → Flux → Prop) (r : Bool) (u : ℝ) (p : Bill)
        (w : ℝ) (F : Order → ℝ → ℝ → ℝ≥0∞) : Prop where
    measurable : ∀ o, Measurable (uncurry (F o))
    first : Covers S r .risk 0 (F .risk 0) (cost r p.risk w)
    start : Covers S r .force 0 (F .force 0) (cost r p.start w)
    force : Covers S r .force u (F .force u) (cost r p.force w)
    slope : u ≤ 8/23 → ∀ v ∈ Icc 0 u, Covers S r .slope v (F .slope v) (cost r p.change w)

theorem Series.toll {F : Order → ℝ → ℝ → ℝ≥0∞} {p : Bill}
        (h : Series S r u p z F) (e : 0 ≤ u) (k : Item) :
        Toll S u r k (p.price u r k*z) := by
    cases k
    · intro y q
      refine q.charge ?_ h.first.price h.first.pos
      rintro x _ ⟨f,g,i,rfl⟩
      rw [at_risk]
      exact h.first.bounded _ _ _ i
    · intro y q
      refine q.charge ?_ h.start.price h.start.pos
      rintro x _ ⟨f,g,i,rfl⟩
      rw [at_start]
      exact h.start.bounded _ _ _ i
    · intro y q
      refine q.charge ?_ h.force.price h.force.pos
      rintro x _ ⟨f,g,i,rfl⟩
      rw [at_force]
      exact h.force.bounded _ _ _ i
    by_cases a : u ≤ 8/23
    · convert incremental e (h.measurable .slope) (h.slope a) using 1
      cases r <;> simp [cost,Bill.price,Bill.limit,a] <;> ring
    have n : Measurable (F .force u) :=
        (h.measurable .force).comp (measurable_const.prodMk measurable_id)
    convert separate n h.force h.start using 1
    cases r <;> simp [cost,Bill.price,Bill.limit,a] <;> ring

end Charge

end Lateral.Distant

namespace Lateral.Distant

open Ribbon

namespace Charge

variable {D E t x y u v z d a b c : ℝ} {f g : Flux} {r : Bool}

variable {S : ℝ → Flux → Flux → Prop} {o : Order}
variable {W : Order → ℝ → ℝ → ℝ}

/-! Change from the fixed observation x to standard noise x−u.
One envelope pays for both path speeds and the two endpoint values. -/

def scale : Bool → ℝ
    | true => 1
    | false => 200

theorem scale_pos (r : Bool) : 0 < scale r := by cases r <;> norm_num [scale]

theorem bill (r : Bool) (a d : ℝ) : cost r a d = a*d/scale r := by
    cases r <;> simp [cost,scale]
    ring

def cover (r : Bool) (W : Order → ℝ → ℝ → ℝ) (o : Order) (v x : ℝ) :=
    ENNReal.ofReal ((W o v (x-v)*Anchor.tilt v x)/scale r)

structure Fee (w : ℝ → ℝ) (a : ℝ) : Prop where
    unsigned : ∀ x, 0 ≤ w x
    regular : Moderate w
    total : (∫ x, w x ∂noise) ≤ a

theorem Fee.pos {w : ℝ → ℝ} (h : Fee w a) : 0 ≤ a :=
    (integral_nonneg h.unsigned).trans h.total

theorem Fee.mono {w : ℝ → ℝ} (h : Fee w a) (e : a ≤ b) : Fee w b :=
    ⟨h.unsigned,h.regular,h.total.trans e⟩

theorem Fee.add {w v : ℝ → ℝ} (h : Fee w a) (k : Fee v b) :
        Fee (fun x => w x+v x) (a+b) := by
    refine ⟨fun x => add_nonneg (h.unsigned x) (k.unsigned x),h.regular.add k.regular,?_⟩
    rw [integral_add (h.regular.integrable 0 1) (k.regular.integrable 0 1)]
    exact add_le_add h.total k.total

theorem Fee.mul {w : ℝ → ℝ} (h : Fee w a) (p : 0 ≤ b) :
        Fee (fun x => b*w x) (b*a) := by
    refine ⟨fun x => mul_nonneg p (h.unsigned x),(moderate_const b).mul h.regular,?_⟩
    rw [integral_const_mul]
    exact mul_le_mul_of_nonneg_left h.total p

theorem Fee.covers (p : Fee (W o v) (a*d))
        (h : ∀ x f g, S x f g → scale r * |kernel r f g v x o| ≤ W o v (x-v)) :
        Covers S r o v (cover r W o v) (cost r a d) := by
    rw [bill]
    have s := scale_pos r
    refine ⟨div_nonneg p.pos s.le,?_,?_⟩
    · intro x f g k
      apply ENNReal.ofReal_le_ofReal
      have t : 0 < Anchor.tilt v x := Real.exp_pos _
      rw [shifted,abs_mul,abs_of_pos t,le_div_iff₀ s]
      convert mul_le_mul_of_nonneg_right (h x f g k) t.le using 1
      ring
    let w x := W o v (x-v)
    have m : Moderate w := by
        simpa only [w,sub_eq_neg_add] using p.regular.translate (-v)
    have j := (m.mul (moderate_tilt v)).div_const (scale r)
    unfold cover
    rw [← ofReal_integral_eq_lintegral_ofReal (j.integrable 0 1) (.of_forall fun x =>
        div_nonneg (mul_nonneg (p.unsigned _) (Real.exp_pos _).le) s.le)]
    apply ENNReal.ofReal_le_ofReal
    rw [integral_div,show (∫ x, w x * Anchor.tilt v x ∂noise) =
        ∫ x, W o v x ∂noise by
            simpa only [w,add_sub_cancel_left] using smooth_eq m.measurable v]
    exact div_le_div_of_nonneg_right p.total s.le

theorem measurable_cover (h : Measurable (uncurry (W o))) (r : Bool) :
        Measurable (uncurry (cover r W o)) := by
    have j : Measurable (fun x : ℝ × ℝ => W o x.1 (x.2-x.1)) :=
        h.comp (measurable_fst.prodMk (measurable_snd.sub measurable_fst))
    exact (j.mul (show Measurable (fun x : ℝ × ℝ => Anchor.tilt x.1 x.2) by
        unfold Anchor.tilt
        fun_prop) |>.div_const _).ennreal_ofReal

theorem tolls {p : Bill} (e : 0 ≤ u)
        (m : ∀ o, Measurable (uncurry (W o)))
        (k : ∀ o v, v ∈ Icc 0 u → ∀ x f g, S x f g →
            scale r * |kernel r f g v x o| ≤ W o v (x-v))
        (a : Fee (W .risk 0) (p.risk*d)) (b : Fee (W .force 0) (p.start*d))
        (c : Fee (W .force u) (p.force*d))
        (h : u ≤ 8/23 → ∀ v ∈ Icc 0 u, Fee (W .slope v) (p.change*d)) (o : Item) :
        Toll S u r o (p.price u r o*d) := by
    have j : Series S r u p d (cover r W) :=
        ⟨fun i => measurable_cover (m i) _,a.covers (k _ _ ⟨le_rfl,e⟩),
            b.covers (k _ _ ⟨le_rfl,e⟩),c.covers (k _ _ ⟨e,le_rfl⟩),
            fun l v i => (h l v i).covers (k _ _ i)⟩
    exact j.toll e o

end Charge

end Lateral.Distant

end

end Witsenhausen.Anchor

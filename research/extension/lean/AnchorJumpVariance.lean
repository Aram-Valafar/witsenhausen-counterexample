import AnchorStageF
import AnchorRows

/-! The derivative of the posterior at an observation is a conditional
variance. The support exclusion here is precisely the single jump, not
the distance between the starts of two consecutive branches. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral

variable {s g : ℝ → ℝ} {a b T : ℝ} {p : Policy} {l : Bool}

theorem variance_gap (A : Cloud) (j : a ≤ b) (h : ∀ᵐ u ∂A.μ, u ≤ a ∨ b ≤ u) (y : ℝ) :
        (b-A.predict y) * (A.predict y-a) ≤ A.spread y := by
    have k : A.raw (fun u => (a+b)*u-a*b) y ≤ A.raw (fun u => u^2) y := by
        apply A.raw_mono (((moderate_const _).mul moderate_id).sub (moderate_const _))
            moderate_id.sq
        filter_upwards [h] with x hx
        rcases hx with c|c
        · nlinarith only [mul_nonneg (sub_nonneg.mpr c) (sub_nonneg.mpr (c.trans j))]
        nlinarith only [mul_nonneg (sub_nonneg.mpr c) (sub_nonneg.mpr (j.trans c))]
    rw [A.raw_sub ((moderate_const _).mul moderate_id) (moderate_const _),
        A.raw_scale,A.raw_const] at k
    change (a+b)*A.num y - a*b*A.den y ≤ _ at k
    have j : (a+b)*A.predict y - a*b ≤ A.second y := by
        rw [Cloud.second,le_div_iff₀ (A.den_pos y),sub_mul,mul_assoc,Cloud.predict,
            div_mul_cancel₀ _ (A.den_pos y).ne']
        exact k
    unfold Cloud.spread
    linarith

theorem source_gap (m : Monotone s) (T : ℝ) :
        ∀ᵐ u ∂(population m.measurable (show 0 < source.real univ by simp)).μ,
            u ≤ leftLim s T ∨ rightLim s T ≤ u := by
    haveI := no_atoms
    simp only [population,Measure.restrict_univ]
    apply (ae_map_iff m.measurable.aemeasurable (measurableSet_Iic.union measurableSet_Ici)).mpr
    filter_upwards [show ∀ᵐ x ∂source, x ≠ T by rw [ae_iff]; simp] with x hx
    exact (lt_or_gt_of_ne hx).imp (fun i => m.le_leftLim i) (fun i => m.rightLim_le i)

def residue (g : ℝ → ℝ) (b z : ℝ) := b-g (b-z)

theorem residue_mono (m : Stationary p) (l : Bool) (b : ℝ) :
        Monotone (residue (dec p l) b) := by
    have k : Monotone (dec p l) := by
        rw [m.side_bayes]; exact posterior_mono (m.ordered_side _).measurable
    exact fun _ _ h => sub_le_sub_left (k (sub_le_sub_left h _)) _

theorem residue_mod (m : Moderate g) (b : ℝ) : Moderate (residue g b) := by
    have e : residue g b = reflect (err g b) := by
        funext z
        simp only [residue,reflect,err,sub_eq_add_neg,neg_add,neg_neg,add_comm]
    rw [e]
    exact (m.err b).reflect

theorem residue_diff (m : Stationary p) (l : Bool) (T z : ℝ) :
        let b := after p l T
        let f := residue (dec p l) b
        ∃ d, HasDerivAt f d z ∧ gap p l T*f z-f z^2 ≤ d := by
    let b := after p l T
    let A := population (m.ordered_side l).measurable (show 0 < source.real univ by simp)
    have e : dec p l = A.predict := by
        rw [m.side_bayes]
        funext y
        unfold A
        rw [Cloud.predict,population_num,population_den,Measure.restrict_univ]
        rfl
    refine ⟨A.spread (b-z),?_,?_⟩
    · rw [e]
      have g := (A.predict_deriv (b-z)).comp z ((hasDerivAt_id' z).const_sub b)
      exact (g.const_sub b).congr_deriv (by ring)
    have k := variance_gap (a := before p l T) (b := b) A
        ((m.ordered_side l).leftLim_le_rightLim le_rfl) (source_gap (m.ordered_side l) T)
        (b-z)
    change (b-before p l T)*residue (dec p l) b z - residue (dec p l) b z ^ 2 ≤ _
    rw [e,residue]
    linarith only [k]

end Lateral

namespace Lateral

variable {f : ℝ → ℝ} {d h z : ℝ}

/-! A one-sided Gaussian integration by parts inequality for the
positive part. Difference quotients avoid differentiating the positive
part at zero, and only moments of the posterior mean are needed. -/

def rebate (d z r : ℝ) := z*max r 0 + (max r 0)^2 - d*max r 0

theorem increment (p : 0 ≤ d) (m : Monotone f)
        (g : ∀ x, ∃ v, HasDerivAt f v x ∧ d*f x - f x^2 ≤ v) (k : 0 < h) (z : ℝ) :
        d * max (f z) 0 - (max (f (h+z)) 0)^2 ≤
            (max (f (h+z)) 0 - max (f z) 0)/h := by
    have j : z < h+z := by linarith
    rcases le_total (f z) 0 with u|u
    · rw [max_eq_right u,mul_zero,sub_zero]
      exact le_trans (sub_nonpos.mpr (sq_nonneg _))
          (div_nonneg (le_max_right _ _) k.le)
    have e := m j.le
    rw [max_eq_left u,max_eq_left (u.trans e)]
    have r (x : ℝ) : HasDerivAt f (deriv f x) x := by
        obtain ⟨v,w,_⟩ := g x
        exact w.differentiableAt.hasDerivAt
    obtain ⟨x,b,q⟩ := exists_hasDerivAt_eq_slope f (deriv f) j
        (continuous_iff_continuousAt.mpr fun x => (r x).continuousAt).continuousOn
        (fun x _ => r x)
    rw [add_sub_cancel_right] at q
    obtain ⟨v,w,t⟩ := g x
    rw [← q,w.deriv]
    exact le_trans (sub_le_sub (mul_le_mul_of_nonneg_left (m b.1.le) p)
        (pow_le_pow_left₀ (u.trans (m b.1.le)) (m b.2.le) _)) t

theorem increment_avg (p : 0 ≤ d) (m : Monotone f) (a : Moderate f)
        (g : ∀ x, ∃ v, HasDerivAt f v x ∧ d*f x - f x^2 ≤ v) (k : 0 < h) :
        let v := fun x => max (f x) 0
        d*smooth v 0 - smooth (fun x => v x^2) h ≤ h⁻¹*(smooth v (0+h)-smooth v 0) := by
    have v := a.positivePart
    have j := (v.integrable 0 1)
    have u := v.sq.shift h
    have t := v.shift h
    have e := integral_mono ((j.const_mul d).sub u) ((t.sub j).div_const h)
        (fun x => increment p m g k x)
    simp only [Pi.sub_apply,div_eq_mul_inv] at e
    rw [integral_sub (j.const_mul d) u,integral_const_mul,integral_mul_const,
        integral_sub t j] at e
    dsimp only
    rw [zero_add,smooth_zero,smooth_eq v.sq.measurable,smooth_eq v.measurable,mul_comm h⁻¹]
    exact e

theorem rebate_mod (a : Moderate f) (d : ℝ) : Moderate (fun z => rebate d z (f z)) :=
    ((moderate_id.mul a.positivePart).add a.positivePart.sq).sub
        ((moderate_const d).mul a.positivePart)

theorem stein_positive (p : 0 ≤ d) (m : Monotone f) (a : Moderate f)
        (g : ∀ x, ∃ v, HasDerivAt f v x ∧ d*f x - f x^2 ≤ v) :
        0 ≤ ∫ z, rebate d z (f z) ∂noise := by
    let v (x : ℝ) := max (f x) 0
    have j : Moderate v := a.positivePart
    have t := (smooth_deriv j 0).tendsto_slope_zero_right
    simp only [smul_eq_mul] at t
    have s := ((smooth_continuous j.sq).tendsto 0).mono_left
        (nhdsWithin_le_nhds (s := Ioi 0))
    have u := le_of_tendsto_of_tendsto
        (tendsto_const_nhds (x := d*smooth v 0) |>.sub s) t
        (by filter_upwards [self_mem_nhdsWithin] with h k; exact increment_avg p m a g k)
    simp only [smooth_zero,zero_mul,sub_zero] at u
    have i := (moderate_id.mul j).integrable 0 1
    have k := j.sq.integrable 0 1
    have l := (j.integrable 0 1).const_mul d
    change 0 ≤ ∫ z, z*v z+v z^2-d*v z ∂noise
    rw [integral_sub (show Integrable (fun z => z*v z+v z^2) noise from i.add k) l,
        integral_add i k,integral_const_mul]
    linarith only [u]

end Lateral

namespace Lateral

/-! Three successive source cuts on one side, with both traces
at the middle cut and the outgoing actions at the other two. -/

structure Triple where
    S : ℝ
    T : ℝ
    V : ℝ
    B : ℝ
    a : ℝ
    b : ℝ
    next : ℝ

namespace Triple

variable (j : Triple)

def D := j.b-j.B
def E := j.next-j.b
def height := j.b-j.a
def h := j.b-j.T
def prior := j.B-j.S
def c := crossing j.S j.T j.D
def length := j.V-j.T
def width := j.T-j.S

def allowed (early : Bool) (k : ℝ) (x u : ℝ) :=
    |u| ≤ 2*|x|+6 ∧
    (x < j.S → u ≤ j.B-6) ∧
    (x ∈ Ioo j.S j.T → j.B ≤ u ∧ u ≤ j.a ∧ u-j.B ≤ (x-j.S)/k) ∧
    (x ∈ Ioo j.T j.V → j.b ≤ u ∧ u-j.b ≤ (x-j.T)/k) ∧
    (j.V < x → j.next ≤ u) ∧
    (early = true → (u-x)^2 ≤ (j.b-x)^2+2.5*j.h+1)

def probe (p k L R x y u v : ℝ) : Prop :=
    0 ≤ v-p ∧ v-p ≤ (y-L)/k ∧
    (x ∈ Ioo L R → |u-v| ≤ (1/k)*|x-y| ∧ (x ≤ y → u ≤ v) ∧ (y ≤ x → v ≤ u))

end Triple

def atCuts (p : Policy) (l : Bool) (s t v : ℝ) : Triple :=
    ⟨s,t,v,after p l s,before p l t,after p l t,after p l v⟩

def band (p : Policy) (a : Chart) (l : Bool) (n : ℕ) :=
    atCuts p l (a.prev l n) (a.cut l n) (a.cut l (n+1))

structure Physical (p : Policy) (l : Bool) (j : Triple) (early : Bool) (k : ℝ) : Prop where
    stat : Stationary p
    same : j = atCuts p l j.S j.T j.V
    growth : ∀ x, |p.signal x| ≤ 2*|x|+6
    positive : 0 < k
    lo : j.S < j.T
    hi : j.T < j.V
    past : PhysicalLip p l j.S j.T (1/k)
    here : PhysicalLip p l j.T j.V (1/k)
    first : 6 ≤ gap p l j.S
    density : DensityTest p l j.S ∧ DensityTest p l j.T
    entry : early = true → Regular p ∧ risk (dec p l) j.b ≤ 0.1*j.h+0.04

variable {p : Policy} {l : Bool} {x u v k r t : ℝ} {j : Triple} {early : Bool}

theorem trace_between (m : Monotone (enc p l)) (d : u < v) (e : x ∈ Icc u v) :
        trace p l u v x ∈ Icc (after p l u) (before p l v) := by
    have a : after p l u ≤ before p l v := m.rightLim_le_leftLim d
    rcases e.1.eq_or_lt with w|w
    · rw [← w,trace,if_pos rfl]
      exact left_mem_Icc.mpr a
    rcases e.2.eq_or_lt with y|y
    · rw [y,trace,if_neg d.ne',if_pos rfl]
      exact right_mem_Icc.mpr a
    rw [Panel.trace_inside p l ⟨w,y⟩]
    exact ⟨m.rightLim_le w,m.le_leftLim y⟩

theorem trace_mono (m : Monotone (enc p l)) (d : u < v) :
        MonotoneOn (trace p l u v) (Icc u v) := by
    intro x hx y hy e
    rcases hx.1.eq_or_lt with a|a
    · rw [← a,trace,if_pos rfl]
      exact (trace_between m d hy).1
    rcases hy.2.eq_or_lt with b|b
    · rw [b,show trace p l u v v = before p l v by rw [trace,if_neg d.ne',if_pos rfl]]
      exact (trace_between m d hx).2
    rw [Panel.trace_inside p l ⟨a,e.trans_lt b⟩,Panel.trace_inside p l ⟨a.trans_le e,b⟩]
    exact m e

theorem probe_at (m : Monotone (enc p l)) (h : PhysicalLip p l u v (1/k))
        (d : u < v) (e : r ∈ Icc u v) (x : ℝ) :
        Triple.probe (after p l u) k u v x r (enc p l x) (trace p l u v r) := by
    have a := h r e u (left_mem_Icc.mpr d.le)
    rw [show trace p l u v u = after p l u from if_pos rfl,
        abs_of_nonneg (sub_nonneg.mpr e.1),one_div,inv_mul_eq_div] at a
    refine ⟨sub_nonneg.mpr (trace_between m d e).1,(le_abs_self _).trans a,?_⟩
    intro y
    rw [← Panel.trace_inside p l y]
    have b := Ioo_subset_Icc_self y
    exact ⟨h x b r e,trace_mono m d b e,trace_mono m d e b⟩

namespace Physical

theorem actions (h : Physical p l j early k) :
        j.B = after p l j.S ∧ j.a = before p l j.T ∧ j.b = after p l j.T ∧
        j.next = after p l j.V := by rw [h.same]; exact ⟨rfl,rfl,rfl,rfl⟩

theorem local_at (h : Physical p l j early k) (x : ℝ) :
        j.allowed early k x (enc p l x) := by
    have m := h.stat.ordered_side l
    obtain ⟨A,B,C,D⟩ := h.actions
    refine ⟨?_,?_,?_,?_,?_,?_⟩
    · cases l
      · exact h.growth x
      simpa [enc,turn,reflect] using h.growth (-x)
    · intro e
      have v : enc p l x ≤ before p l j.S := m.le_leftLim e
      rw [A]
      linarith only [v,show 6 ≤ after p l j.S-before p l j.S from h.first]
    · intro e
      have a := probe_at m h.past h.lo (Ioo_subset_Icc_self e) x
      rw [Panel.trace_inside p l e] at a
      rw [A,B]
      exact ⟨m.rightLim_le e.1,m.le_leftLim e.2,a.2.1⟩
    · intro e
      have a := probe_at m h.here h.hi (Ioo_subset_Icc_self e) x
      rw [Panel.trace_inside p l e] at a
      rw [C]
      exact ⟨m.rightLim_le e.1,a.2.1⟩
    · rw [D]
      exact fun e => m.rightLim_le e
    intro e
    obtain ⟨r,d⟩ := h.entry e
    have w := (r.facing l).response x j.b
    unfold conditional at w
    linarith only [w,d,risk_nonneg (dec p l) (enc p l x)]

end Physical

end Lateral

namespace Lateral

open Triple

variable {p : Policy} {l : Bool} {x u v k r t : ℝ} {j : Triple} {early : Bool}

/-! Bayes balance and reflection of the frozen risk and velocity. -/

theorem Physical.balance (h : Physical p l j early k) (y u : ℝ) :
        (∫ x, influence (enc p l) y u x ∂source) =
            Witsenhausen.Anchor.density (enc p l) y * (dec p l y-u) := by
    have m := (h.stat.ordered_side l).measurable
    simp only [influence,sub_mul]
    rw [integral_sub (numerator_integrable m y) ((kernel_integrable m y).const_mul u),
        integral_const_mul]
    change numerator (enc p l) y-u*Witsenhausen.Anchor.density (enc p l) y = _
    rw [← density_mul_posterior m, ← h.stat.side_bayes l]
    ring

def force (z r : ℝ) := z*r^2-2*r

theorem risk_residue {g : ℝ → ℝ} (m : Moderate g) (b : ℝ) :
        (∫ z, residue g b z ^ 2 ∂noise) = risk g b := by
    have i := (m.err b).sq.measurable
    change _ = ∫ z, (err g b z)^2 ∂noise
    rw [← symmetric_integral (v := 1) i]
    apply integral_congr_ae
    filter_upwards with z
    unfold residue err
    rw [sub_eq_add_neg b z,sub_sq_comm]

theorem force_residue {g : ℝ → ℝ} (m : Moderate g) (b : ℝ) :
        (∫ z, force z (residue g b z) ∂noise) = -velocity g b := by
    rw [velocity_integral m]
    have e : Measurable (fun z => z*(err g b z)^2-2*err g b z) :=
        ((moderate_id.mul (m.err b).sq).sub ((moderate_const _).mul (m.err b))).measurable
    have u := symmetric_integral e 1
    rw [← u,← integral_neg]
    apply integral_congr_ae
    filter_upwards with z
    unfold force residue err
    rw [sub_eq_add_neg b z]
    ring

end Lateral

namespace Lateral

open Excess

variable {p : Policy} {l : Bool} {j : Triple} {w : ℝ → ℝ} {q : ℝ}

/-! The part of the error above the outgoing action. Keep the conditional
law on the full exterior. The earlier mass only improves the inequality. -/

def excess (p : Policy) (l : Bool) (j : Triple) (x : ℝ) := enc p l x-j.b

theorem Physical.moderate {early : Bool} {k : ℝ} (h : Physical p l j early k) :
        Moderate (enc p l) := by
    refine LinearGrowth.moderate ⟨6,fun x => ?_⟩ (h.stat.ordered_side l).measurable
    linarith only [(h.local_at x).1,abs_nonneg x]

theorem Physical.excess_nonneg {early : Bool} {k : ℝ} (h : Physical p l j early k) :
        ∀ᵐ x ∂law j.T, 0 ≤ excess p l j x := by
    filter_upwards [above j.T] with x hx
    rw [excess,h.actions.2.2.1]
    exact sub_nonneg.mpr ((h.stat.ordered_side l).rightLim_le hx)

theorem Physical.earlier {early : Bool} {k : ℝ} (h : Physical p l j early k) {r : ℝ}
        (w : j.b ≤ r) (y : ℝ) :
        (∫ x, influence (enc p l) y r x ∂source) ≤
            survival j.T * ∫ x, influence (enc p l) y r x ∂law j.T := by
    have i := influence_int (h.stat.ordered_side l).measurable y r
    rw [physical,← source_split j.T,integral_add_measure i.integrableOn i.integrableOn,
        source_split]
    apply add_le_of_nonpos_left
    apply integral_nonpos_of_ae
    filter_upwards [ae_restrict_mem measurableSet_Iio] with x hx
    refine mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (le_trans ?_ w)) (phi_pos _).le
    rw [h.actions.2.2.1]
    exact (h.stat.ordered_side l).le_rightLim (show x ≤ j.T from le_of_lt hx)

theorem Physical.raw (h : Physical p l j true 13) (c : ChainStep p l j.T j.V) :
        (∫ x, excess p l j x ^ 2 ∂law j.T) ≤ 0.046 := by
    have m := signal_lp ((h.entry rfl).1.facing l) j.T
    have e : (∫ x, enc p l x ∂law j.T) = tailMean p l j.T := integral _ _
    have v : variance (enc p l) (law j.T) = tailVar p l j.T := by
        rw [variance_eq_integral m.aemeasurable,e,integral]
        rfl
    unfold excess
    rw [Moments.square m,e,v,h.actions.2.2.1]
    obtain ⟨a,b⟩ := c.mean
    nlinarith only [a,b,c.var]

theorem Physical.left (h : Physical p l j true 13) (c : ChainStep p l j.T j.V)
        (r : q ≤ 0) : dec p l (j.b+q) ≤ j.b+0.055 := by
    let s := enc p l
    let b := j.b + 0.055
    have w := (h.entry rfl).1.facing l
    have i := (h.moderate.sub (moderate_const b)).integrable 0 25
    have e := integral_mono_ae
        (Excess.integrable j.T (influence_int w.measurable (j.b+q) b))
        ((Excess.integrable j.T i).mul_const (phi (q-0.055))) (by
            filter_upwards [h.excess_nonneg] with x hx
            change 0 ≤ s x-j.b at hx
            change (s x-b)*phi (j.b+q-s x) ≤ (s x-b)*phi (q-0.055)
            unfold b
            rcases le_total (s x) (j.b+0.055) with d|d
            · exact mul_le_mul_of_nonpos_left (phi_mono (by
                  rw [abs_of_nonpos (by linarith : j.b+q-s x ≤ 0),
                      abs_of_nonpos (by linarith : q-0.055 ≤ 0)]
                  linarith)) (sub_nonpos.mpr d)
            exact mul_le_mul_of_nonneg_left (phi_mono (by
                rw [abs_of_nonpos (by linarith : j.b+q-s x ≤ 0),
                    abs_of_nonpos (by linarith : q-0.055 ≤ 0)]
                linarith)) (sub_nonneg.mpr d))
    rw [integral_mul_const,integral_sub (Excess.moderate j.T h.moderate)
        (integrable_const _),Moments.constant,integral j.T (enc p l)] at e
    have a : tailMean p l j.T ≤ b := by unfold b; rw [h.actions.2.2.1]; exact c.mean.2
    have d := (h.earlier (show j.b ≤ b by unfold b; linarith) (j.b+q)).trans
        (mul_nonpos_of_nonneg_of_nonpos (source_Ioi j.T).le
            (e.trans (mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr a) (phi_pos _).le)))
    rw [w.influence_eq] at d
    exact sub_nonpos.mp (nonpos_of_mul_nonpos_right d (density_pos w.measurable _))

theorem tilt_comp (m : Measurable w) (q : ℝ) : Moderate (fun x => tilt (w x) q) := by
    refine ⟨by unfold tilt; fun_prop,Real.exp (q^2/2),0,(Real.exp_pos _).le,fun x => ?_⟩
    rw [zero_mul,Real.exp_zero,mul_one,abs_of_pos (tilt_pos _ _)]
    exact Real.exp_le_exp.mpr (by linarith only [sq_nonneg (q-w x)])

theorem Physical.low (h : Physical p l j true 13) (c : ChainStep p l j.T j.V)
        (r : 0 ≤ q) : 0.977 ≤ ∫ x, tilt (excess p l j x) q ∂law j.T := by
    have m : Moderate (excess p l j) := h.moderate.sub (moderate_const _)
    have i := (Excess.moderate j.T m.sq).div_const 2
    have e := integral_mono_ae ((integrable_const 1).sub' i)
        (Excess.moderate j.T (tilt_comp m.measurable q)) (by
            filter_upwards [h.excess_nonneg] with x hx
            exact le_trans (by linarith only [mul_nonneg hx r])
                (Real.add_one_le_exp (excess p l j x*q-excess p l j x^2/2)))
    rw [integral_sub (integrable_const _) i,Moments.constant,integral_div] at e
    linarith only [e,h.raw c]

end Lateral

namespace Lateral

open Excess

variable {p : Policy} {l : Bool} {j : Triple} {q : ℝ}

/-! Conditional Jensen on the outgoing half. The numerical factor comes
from the lower likelihood, before integrating against observation noise. -/

theorem Physical.residual (h : Physical p l j true 13) (r : j.b ≤ dec p l (j.b+q)) :
        0 ≤ ∫ x, (excess p l j x-(dec p l (j.b+q)-j.b))*tilt (excess p l j x) q ∂law j.T := by
    have a := h.earlier r (j.b+q)
    rw [((h.entry rfl).1.facing l).influence_eq,sub_self,mul_zero] at a
    refine nonneg_of_mul_nonneg_right ?_ (phi_pos q)
    rw [← integral_const_mul]
    refine (nonneg_of_mul_nonneg_right a (source_Ioi j.T)).trans_eq ?_
    apply integral_congr_ae
    filter_upwards with x
    rw [influence,show j.b+q-enc p l x = q-excess p l j x by unfold excess; ring,phi_tilt]
    unfold excess
    ring

theorem Physical.jensen (h : Physical p l j true 13) (c : ChainStep p l j.T j.V)
        (r : 0 ≤ q) : (max (dec p l (j.b+q)-j.b) 0)^2 ≤
        1.024 * ∫ x, excess p l j x ^ 2 * tilt (excess p l j x) q ∂law j.T := by
    let w := excess p l j
    let u := dec p l (j.b+q)-j.b
    rcases le_total (dec p l (j.b+q)) j.b with e|e
    · rw [max_eq_right (sub_nonpos.mpr e),zero_pow (by decide : 2 ≠ 0)]
      exact mul_nonneg (by norm_num) (integral_nonneg fun x =>
          mul_nonneg (sq_nonneg _) (tilt_pos _ _).le)
    rw [max_eq_left (sub_nonneg.mpr e)]
    have m : Moderate w := h.moderate.sub (moderate_const _)
    have t := tilt_comp m.measurable q
    have a := (Excess.moderate j.T t).const_mul (u^2)
    have b := (Excess.moderate j.T ((m.sub (moderate_const u)).mul t)).const_mul (2*u)
    have d := integral_mono (a.add b) (Excess.moderate j.T (m.sq.mul t)) (fun x => by
        simp only [Pi.add_apply]
        linarith only [mul_nonneg (sq_nonneg (w x-u)) (tilt_pos (w x) q).le])
    rw [integral_add' a b,integral_const_mul,integral_const_mul] at d
    have f := mul_le_mul_of_nonneg_left (h.low c r) (sq_nonneg u)
    have g := mul_nonneg (show 0 ≤ 2*u from mul_nonneg (by norm_num) (sub_nonneg.mpr e))
        (h.residual e)
    change u^2 ≤ 1.024 * ∫ x, w x ^ 2 * tilt (w x) q ∂law j.T
    unfold w u at *
    linarith only [d,f,g,sq_nonneg (dec p l (j.b+q)-j.b)]

def hinge (t q : ℝ) := 1+t*max q 0

theorem hinge_pos {t : ℝ} (d : 0 ≤ t) (q : ℝ) : 0 ≤ hinge t q :=
    add_nonneg zero_le_one (mul_nonneg d (le_max_right _ _))

theorem hinge_mod (t : ℝ) : Moderate (hinge t) :=
    (moderate_const 1).add ((moderate_const t).mul moderate_id.positivePart)

theorem shifted_hinge {t : ℝ} (d : 0 ≤ t) (z : (∫ q, max q 0 ∂noise) ≤ 0.4)
        (u : ℝ) : smooth (hinge t) u ≤ 1+t*(|u|+0.4) := by
    rw [smooth_eq (hinge_mod t).measurable]
    apply le_trans (b := ∫ q, 1+t*(|u|+max q 0) ∂noise)
    · apply integral_mono ((hinge_mod t).shift u)
          ((integrable_const _).add (((integrable_const _).add
              (moderate_id.positivePart.integrable 0 1)).const_mul _))
      intro q
      apply add_le_add le_rfl
      exact mul_le_mul_of_nonneg_left (max_le (add_le_add (le_abs_self _) (le_max_left _ _))
          (add_nonneg (abs_nonneg _) (le_max_right _ _))) d
    have i : Integrable (fun q => t*(|u|+max q 0)) noise :=
        ((integrable_const _).add (moderate_id.positivePart.integrable 0 1)).const_mul _
    rw [integral_add (integrable_const _) i,Moments.constant,
        integral_const_mul,integral_add (integrable_const _)
        (moderate_id.positivePart.integrable 0 1),Moments.constant]
    gcongr

end Lateral

namespace Lateral

open Excess

variable {p : Policy} {l : Bool} {j : Triple} {q t : ℝ}

/-! Integrate both negative-error moments with a nonnegative scalar
multiplier. Tonelli precedes every exchange of the two integrals. -/

def debit (g : ℝ → ℝ) (b t q : ℝ) := hinge t q * max (g (b+q)-b) 0 ^ 2

def tariff (t u : ℝ) := 1.024 * (u^2 * (1+t*(|u|+0.4)))

theorem tariff_nonneg (r : 0 ≤ t) (u : ℝ) : 0 ≤ tariff t u := by unfold tariff; positivity

theorem tariff_mod {w : ℝ → ℝ} (m : Moderate w) (t : ℝ) :
        Moderate (fun x => tariff t (w x)) :=
    (moderate_const _).mul (m.sq.mul ((moderate_const _).add
        ((moderate_const _).mul (m.abs.add (moderate_const _)))))

theorem Physical.debit_ici (h : Physical p l j true 13) (c : ChainStep p l j.T j.V)
        (r : 0 ≤ t) (z : (∫ q, max q 0 ∂noise) ≤ 0.4) :
        (∫ q in Ici 0, debit (dec p l) j.b t q ∂noise) ≤
            ∫ x, tariff t (excess p l j x) ∂law j.T := by
    let w := excess p l j
    let g := dec p l
    let b := j.b
    have m : Moderate w := h.moderate.sub (moderate_const _)
    have d : Moderate (debit g b t) :=
        (hinge_mod t).mul (((h.stat.side_mod l).err b).positivePart.sq)
    let f (q x : ℝ) := 1.024 * (w x^2 * (hinge t q * tilt (w x) q))
    have pos (q x : ℝ) : 0 ≤ f q x := mul_nonneg (by norm_num)
        (mul_nonneg (sq_nonneg _) (mul_nonneg (hinge_pos r q) (tilt_pos _ _).le))
    rw [← integral_indicator measurableSet_Ici]
    refine swap_le (u := f) ((d.integrable 0 1).indicator measurableSet_Ici)
        (Excess.moderate j.T (tariff_mod m t)) ?_ (fun _ => tariff_nonneg r _) ?_ pos ?_ ?_ ?_ ?_
    · intro x
      exact indicator_nonneg (fun y _ => mul_nonneg (hinge_pos r y) (sq_nonneg _)) x
    · have e := m.measurable
      unfold f uncurry hinge tilt
      fun_prop
    · intro q
      exact Excess.moderate _ ((moderate_const _).mul (m.sq.mul
          ((moderate_const _).mul (tilt_comp m.measurable q))))
    · intro x
      exact ((moderate_const _).mul ((moderate_const _).mul
          ((hinge_mod t).mul (moderate_tilt (w x))))).integrable 0 1
    · intro q
      by_cases a : q ∈ Ici (0:ℝ)
      · rw [indicator_of_mem a,debit]
        refine (mul_le_mul_of_nonneg_left (h.jensen c a) (hinge_pos r _)).trans_eq ?_
        rw [← integral_const_mul,← integral_const_mul]
        apply integral_congr_ae
        filter_upwards with x
        unfold f w
        ring
      rw [indicator_of_notMem a]
      exact integral_nonneg (pos _)
    filter_upwards with x
    unfold f tariff
    rw [integral_const_mul,integral_const_mul]
    exact mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left (shifted_hinge r z _) (sq_nonneg _)) (by norm_num)

def cap (T l x : ℝ) :=
    if x-T < l then (x-T)/13 else 2*(x-T)-4.4

def credit (T l t : ℝ) :=
    noise.real (Iio 0)*0.055^2 + ∫ x, tariff t (cap T l x) ∂law T

theorem cap_mod (T L : ℝ) : Moderate (cap T L) := by
    apply LinearGrowth.moderate _ (by
        unfold cap
        exact Measurable.ite (measurableSet_lt (by fun_prop) measurable_const)
            (by fun_prop) (by fun_prop))
    refine ⟨2*|T|+6,fun x => ?_⟩
    unfold cap
    split <;> rw [abs_le] <;> constructor <;>
        linarith only [le_abs_self T,neg_le_abs T,le_abs_self x,neg_le_abs x,
            mul_nonneg (abs_nonneg T) (abs_nonneg x)]

theorem Physical.cap_le (h : Physical p l j true 13) (c : ChainStep p l j.T j.V)
        {L : ℝ} (a : 5.2 ≤ L) (b : L ≤ j.length) :
        ∀ᵐ x ∂law j.T, excess p l j x ≤ cap j.T L x := by
    filter_upwards [above j.T] with x hx
    unfold cap
    split
    next e =>
        exact ((h.local_at x).2.2.2.1 ⟨hx,by unfold Triple.length at b; linarith⟩).2
    next e =>
        have v : 2.922 < j.b-j.T := by rw [h.actions.2.2.1]; exact c.shift.1
        have i := (h.local_at x).2.2.2.2.2 rfl
        unfold Triple.h at i
        by_contra! q
        unfold excess at q
        have d : 0 ≤ 2*(x-j.T)-4.4+j.b-x := by linarith
        have u := pow_le_pow_left₀ d
            (show 2*(x-j.T)-4.4+j.b-x ≤ enc p l x-x by linarith) 2
        nlinarith only [i,u,v,a,e,
            mul_nonneg (show 0 ≤ x-j.T-5.2 by linarith) (show 0 ≤ j.b-j.T-2.922 by linarith)]

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {t L : ℝ}

/-! Control of both negative-part integrals and the positive-part
integration by parts inequality for a physical jump. -/

def negative (t z r : ℝ) := hinge t (-z) * max (-r) 0 ^ 2

theorem negative_mod {f : ℝ → ℝ} (h : Moderate f) (t : ℝ) :
        Moderate (fun z => negative t z (f z)) :=
    ((moderate_const _).add ((moderate_const t).mul moderate_id.neg.positivePart)).mul
        h.neg.positivePart.sq

theorem Physical.debit_le (h : Physical p l j true 13) (c : ChainStep p l j.T j.V)
        (r : 0 ≤ t) (z : (∫ q, max q 0 ∂noise) ≤ 0.4) (a : 5.2 ≤ L) (b : L ≤ j.length) :
        (∫ x, negative t x (residue (dec p l) j.b x) ∂noise) ≤ credit j.T L t := by
    let f := debit (dec p l) j.b t
    have m : Moderate f :=
        (hinge_mod t).mul (((h.stat.side_mod l).err j.b).positivePart.sq)
    have k : (∫ x, negative t x (residue (dec p l) j.b x) ∂noise) = ∫ q, f q ∂noise := by
        rw [← symmetric_integral m.measurable]
        apply integral_congr_ae
        filter_upwards with x
        simp only [negative,residue,f,debit,sub_eq_add_neg]
        ring_nf
    rw [k,credit,← integral_add_compl measurableSet_Iio (m.integrable 0 1),compl_Iio]
    apply add_le_add
    · rw [← smul_eq_mul,← setIntegral_const]
      apply integral_mono_ae (m.integrable 0 1).integrableOn (integrable_const _)
      filter_upwards [ae_restrict_mem measurableSet_Iio] with q hq
      have u : q ≤ 0 := le_of_lt hq
      unfold f debit hinge
      rw [max_eq_right u,mul_zero,add_zero,one_mul]
      exact pow_le_pow_left₀ (le_max_right _ _)
          (max_le (by linarith only [h.left c u]) (by norm_num)) _
    refine (h.debit_ici c r z).trans ?_
    apply integral_mono_ae (Excess.moderate _ (tariff_mod
        (h.moderate.sub (moderate_const j.b)) t))
        (Excess.moderate _ (tariff_mod (cap_mod _ _) t))
    filter_upwards [h.excess_nonneg,h.cap_le c a b] with x hx ex
    change tariff t (excess p l j x) ≤ _
    unfold tariff
    rw [abs_of_nonneg hx,abs_of_nonneg (hx.trans ex)]
    gcongr

theorem Physical.stein (h : Physical p l j true 13) :
        0 ≤ ∫ z, rebate j.height z (residue (dec p l) j.b z) ∂noise := by
    let F := residue (dec p l) j.b
    have m := h.stat.side_mod l
    have y : 0 ≤ j.height := by
        rw [height,h.actions.2.1,h.actions.2.2.1]
        exact sub_nonneg.mpr ((h.stat.ordered_side l).leftLim_le_rightLim le_rfl)
    have z (x : ℝ) : ∃ d, HasDerivAt F d x ∧ j.height*F x-F x^2 ≤ d := by
        unfold F
        rw [height,h.actions.2.1,h.actions.2.2.1]
        exact residue_diff h.stat l _ _
    have n : Moderate F := residue_mod m _
    exact stein_positive y (residue_mono h.stat l j.b) n z

theorem Physical.euler (h : Physical p l j true 13) :
        (∫ z, force z (residue (dec p l) j.b z) ∂noise) = 0.08*j.h := by
    rw [force_residue (h.stat.side_mod l),h.stat.side_euler (Or.inr h.actions.2.2.1),Triple.h]
    ring

end Lateral

end

end Witsenhausen.Anchor

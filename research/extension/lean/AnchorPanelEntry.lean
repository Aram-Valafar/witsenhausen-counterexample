import AnchorScalarHull

/-! Stationary equations in outward coordinates. These identities use
the two limiting values, without invoking a pointwise best response. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

section

variable {p : Policy} {l : Bool} {a : Chart} {u v k x y : ℝ}

namespace Stationary

theorem reflected_before (m : Stationary p) (x : ℝ) :
        before p true x = -rightLim p.signal (-x) := by
    have h := ((m.ordered.tendsto_rightLim (-x)).comp
        (tendsto_neg_nhdsLT (a := x))).neg
    exact tendsto_nhds_unique ((m.ordered_side true).tendsto_leftLim x) h

theorem reflected_after (m : Stationary p) (x : ℝ) :
        after p true x = -leftLim p.signal (-x) := by
    have h := ((m.ordered.tendsto_leftLim (-x)).comp
        (tendsto_neg_nhdsGT (a := x))).neg
    exact tendsto_nhds_unique ((m.ordered_side true).tendsto_rightLim x) h

theorem moderate (m : Stationary p) : Moderate p.receiver :=
    m.growth.moderate p.measurable_receiver

theorem side_mod (m : Stationary p) (l : Bool) : Moderate (dec p l) := by
    cases l
    · exact m.moderate
    exact m.moderate.reflect

theorem side_bayes (m : Stationary p) (l : Bool) : dec p l = posterior (enc p l) := by
    cases l
    · exact m.bayes
    change reflect p.receiver = posterior (reflect p.signal)
    rw [m.bayes,reflect_posterior p.measurable_signal]

theorem side_tie (m : Stationary p) (l : Bool) (x : ℝ) :
        conditional (dec p l) x (before p l x) = conditional (dec p l) x (after p l x) := by
    cases l
    · exact m.tie x
    rw [m.reflected_before,m.reflected_after]
    have h := m.tie (-x)
    unfold conditional at h ⊢
    simp only [dec,turn,if_true,risk_reflect p.measurable_receiver,neg_neg]
    linarith

theorem side_euler (m : Stationary p) (e : y = before p l x ∨ y = after p l x) :
        velocity (dec p l) y = 0.08*(x-y) := by
    cases l
    · exact (m.euler _ _ e).deriv
    have g : -y = leftLim p.signal (-x) ∨ -y = rightLim p.signal (-x) := by
        rw [m.reflected_before,m.reflected_after] at e
        rcases e with h|h <;> simp [h]
    change velocity (reflect p.receiver) y = _
    rw [velocity_reflect m.moderate]
    have w : velocity p.receiver (-y) = _ := (m.euler _ _ g).deriv
    dsimp only
    rw [w]
    ring

theorem trace_euler (m : Stationary p) (l : Bool) (u v x : ℝ) :
        velocity (dec p l) (trace p l u v x) = 0.08*(x-trace p l u v x) := by
    apply m.side_euler
    rw [trace]
    split
    · next e => exact Or.inr (by rw [e])
    split
    · next e => exact Or.inl (by rw [e])
    cases l
    · exact Or.inr (m.right x)
    exact Or.inl (m.left_trace x)

end Stationary

theorem Shape.Ramp.physical (h : Shape.Ramp (enc p l) u v k) : PhysicalLip p l u v k := by
    intro x hx y hy
    rcases le_total y x with d|d
    · have g : trace p l u v x - trace p l u v y ∈ Icc (0:ℝ) (k*(x-y)) :=
          Cal.closed_lip h hy hx d
      rw [abs_of_nonneg g.1,abs_of_nonneg (sub_nonneg.mpr d)]
      exact g.2
    have g : trace p l u v y - trace p l u v x ∈ Icc (0:ℝ) (k*(y-x)) :=
        Cal.closed_lip h hx hy d
    rw [abs_sub_comm,abs_sub_comm x,abs_of_nonneg g.1,abs_of_nonneg (sub_nonneg.mpr d)]
    exact g.2

theorem PhysicalLip.cont (h : PhysicalLip p l u v k) :
        ContinuousOn (trace p l u v) (Icc u v) := by
    apply LipschitzOnWith.continuousOn (K := Real.toNNReal k)
    refine LipschitzOnWith.of_dist_le_mul fun x hx y hy => ?_
    rw [Real.dist_eq,Real.dist_eq]
    exact (h x hx y hy).trans (mul_le_mul_of_nonneg_right (Real.le_coe_toNNReal k)
        (abs_nonneg _))

namespace Panel

open Reference

structure Ready (p : Policy) (a : Chart) : Prop where
    stat : Stationary p
    basic : Basic a.atCut
    growth : ∀ x, |p.signal x| ≤ 2*|x|+6
    lip : ∀ l i, PhysicalLip p l (a.atPrev l i) (a.atCut l i)
        (if i = 5 then 0.041 else 0.05)
    outer : ∀ l, a.h l ∈ Icc (40.3123:ℝ) 40.4314
    out : ∀ l, after p l (a.h l) ∈ Icc (44.441:ℝ) 44.709
    strip : ∀ l, ∀ x ∈ Ioo (a.h l) (a.h l + 5.2),
        enc p l x - after p l (a.h l) ≤ (1/13)*(x-a.h l)

theorem Ready.cont (m : Ready p a) (l : Bool) (i : Index) (r : Bool) :
        ContinuousOn (sample p a l i r) (Icc 0 1) :=
    (m.lip l i).cont.comp (show Continuous (point a.atCut l i r) by
        unfold point pos mix; fun_prop).continuousOn
        (fun _ k => cast_mem (m.basic.valid l i) r k)

theorem of_root (m : Root p a) : Ready p a := by
    refine ⟨m.equations,m.core.entry,m.core.growth,fun l => (m.core.sides l).lip,
        fun l => (m.core.sides l).sixth,fun l => (m.core.sides l).action,?_⟩
    intro l x k
    have g := m.geometry l 0
    rw [a.start] at g
    have j : x ∈ Ioo (a.h l) (a.cut l 1) := ⟨k.1,by linarith [g.length,k.2]⟩
    have w := g.lip x (Ioo_subset_Icc_self j) _ (left_mem_Icc.mpr (j.1.trans j.2).le)
    rw [trace_inside p l j,trace,if_pos rfl,abs_of_pos (sub_pos.mpr j.1)] at w
    exact (le_abs_self _).trans (w.trans (mul_le_mul_of_nonneg_right (by norm_num)
        (sub_nonneg.mpr k.1.le)))

end Panel

end

namespace Panel

open Reference

variable {p : Policy} {a : Chart} {side : Bool → ℝ}

/-! The calibrated profile and a closed stationary root enter the same
comparison domain. The linear growth constant follows from the two
central ties and the width of the middle branch. -/

theorem growth_of_center (r : Regular p) (h : Calibrated p a side) (x : ℝ) :
        |p.signal x| ≤ 2*|x| + 6 := by
    have price (l : Bool) : conditional (dec p l) (a.t l) (before p l (a.t l)) < 0.59 := by
        rw [r.side_tie]
        exact (h.located.ranked.initial.center.incident l).tie_lt
    have low (l : Bool) : -1 ≤ before p l (a.t l) := by
        have i : (3.29462228:ℝ) < a.t l := (h.sharp.inner l 0).1
        have e := price l
        unfold conditional at e
        by_contra! w
        nlinarith only [e,risk_nonneg (dec p l) (before p l (a.t l)),i,w,
            sq_nonneg (before p l (a.t l)-a.t l+4)]
    let b := before p false (a.t false)
    have j : |b| ≤ 2 := by
        have k := low true
        rw [r.reflected_before] at k
        have w := h.located.ranked.middle.band.width_lt
        change b - rightLim p.signal (-a.t true) < 0.294 at w
        rw [abs_le]
        exact ⟨by linarith only [show -1 ≤ b from low false],by linarith only [k,w]⟩
    have q : risk p.receiver b ≤ 0.59 := by
        have w : conditional p.receiver (a.t false) b < 0.59 := price false
        unfold conditional at w
        linarith only [w,sq_nonneg (b-a.t false)]
    have w := r.response x b
    unfold conditional at w
    have z : (b-x)^2 ≤ (2+|x|)^2 := by
        rw [← sq_abs]
        exact pow_le_pow_left₀ (abs_nonneg _)
            ((abs_sub _ _).trans (add_le_add_right j _)) 2
    have m : |p.signal x - x| ≤ |x|+6 := by
        apply le_of_sq_le_sq _ (by positivity)
        rw [sq_abs]
        nlinarith only [z,w,q,risk_nonneg p.receiver (p.signal x),abs_nonneg x]
    have y := abs_add_le (p.signal x - x) x
    rw [sub_add_cancel] at y
    linarith only [m,y]

theorem inner_lip (r : Regular p) (h : Located p a.toSix) (l : Bool) (i : Index) :
        PhysicalLip p l (a.atPrev l i) (a.atCut l i) (if i = 5 then 0.041 else 0.05) := by
    obtain ⟨a₁,a₂,a₃,a₄,_⟩ := Cal.side_ramps r h l (h.step l).band.ordered le_rfl
    fin_cases i
    · have k := Cal.widen (Shape.whole h.ranked.middle.band r.ordered) (by norm_num)
      cases l
      · exact k.physical
      have z := k.mirror
      rw [neg_neg] at z
      exact Shape.Ramp.physical (p := p) (l := true) z
    · exact a₁.physical
    · exact a₂.physical
    · exact a₃.physical
    · exact a₄.physical
    exact (Shape.whole (h.step l).band (r.ordered_side l)).physical

theorem of_calibration (r : Regular p) (h : Calibrated p a side)
        (o : ∀ l, after p l (a.h l) ∈ Ioo (44.441:ℝ) 44.709) :
        Ready p a := by
    refine ⟨r.toStationary,fun l i => (h.sharp.motion h.cap l i).le,
        growth_of_center r h,inner_lip r h.located,
        fun l => Ioo_subset_Icc_self (h.sharp.outer l).1,fun l => Ioo_subset_Icc_self (o l),?_⟩
    intro l x k
    have j := (h.chain.step l 0).branch
    rw [a.start] at j
    have s := h.chain.strip r.toStationary l
    exact (Shape.whole j (r.ordered_side l)).through ⟨k.1,by linarith [k.2]⟩

end Panel

namespace Panel

open Reference

/-! A scalar balance at one physical observation. Both orientations of
the middle interval give the same contribution. Only one is charged. -/

def term (y g u : ℝ) := (u-g)*phi (y-u)

def row (y g : ℝ) (l : Bool) (u : ℝ) := term y g (orient l u)

structure Reading where
    g : ℝ
    band : Bool → Index → ℝ
    ray : Bool → ℝ

def Reading.half (w : Reading) (l : Bool) :=
    (∑ i : Fin 5, w.band l i.succ) + w.ray l

def Reading.Balanced (w : Reading) :=
    ∀ l, w.band l 0 + w.half false + w.half true = 0

def read (p : Policy) (a : Chart) (y : ℝ) : Reading where
    g := p.receiver y
    band l i := ∫ x in Ioo (a.atPrev l i) (a.atCut l i),
        row y (p.receiver y) l (enc p l x) ∂source
    ray l := exteriorTest p a l (row y (p.receiver y) l)

variable {p : Policy} {a : Chart} {l : Bool} {x u v : ℝ}

theorem term_cont (y g : ℝ) : Continuous (term y g) := by
    unfold term
    exact (continuous_id.sub continuous_const).mul
        (continuous_phi.comp (continuous_const.sub continuous_id))

theorem row_cont (y g : ℝ) (l : Bool) : Continuous (row y g l) := by
    cases l
    · exact term_cont y g
    exact (term_cont y g).comp continuous_neg

theorem term_int {f : ℝ → ℝ} (m : Measurable f) (y g : ℝ) :
        Integrable (fun x => term y g (f x)) source := by
    simp only [term,sub_mul]
    exact (numerator_integrable m y).sub ((kernel_integrable m y).const_mul g)

theorem row_int (s : Stationary p) (y g : ℝ) (l : Bool) :
        Integrable (fun x => row y g l (enc p l x)) source := by
    apply term_int
    cases l
    · exact p.measurable_signal
    exact (s.ordered_side true).measurable.neg

theorem balance (s : Stationary p) (y : ℝ) :
        (∫ x, term y (p.receiver y) (p.signal x) ∂source) = 0 := by
    simp only [term,sub_mul]
    rw [integral_sub (numerator_integrable p.measurable_signal y)
        ((kernel_integrable p.measurable_signal y).const_mul _),integral_const_mul,mul_comm,
        s.bayes]
    exact sub_eq_zero.mpr (density_mul_posterior p.measurable_signal y).symm

theorem reflect_int (p : Policy) {f : ℝ → ℝ} (k : Measurable f) (s : Set ℝ) :
        (∫ x in s, f (p.signal x) ∂source) =
        ∫ x in ((-·) ⁻¹' s), f (-enc p true x) ∂source := by
    rw [Cal.neg_source s,integral_map (f := fun x => f (p.signal x))
        (φ := fun x : ℝ => -x) measurable_neg.aemeasurable
        (k.comp p.measurable_signal).aestronglyMeasurable]
    simp [enc,turn,reflect]

theorem read_central (p : Policy) (a : Chart) (y : ℝ) :
        (read p a y).band true 0 = (read p a y).band false 0 := by
    change _ = ∫ x in Ioo (-a.t true) (a.t false), term y (p.receiver y) (p.signal x) ∂source
    rw [reflect_int p (term_cont _ _).measurable]
    have i : ((-·) ⁻¹' Ioo (-a.t true) (a.t false)) = Ioo (-a.t false) (a.t true) := by
        ext x
        simp only [mem_preimage,mem_Ioo,neg_neg,neg_lt,and_comm]
    rw [i]
    rfl

theorem ray_add {f : ℝ → ℝ} (m : Integrable f source) (h : u ≤ v) :
        (∫ x in Ioi u, f x ∂source) = (∫ x in Ioo u v, f x ∂source) +
            ∫ x in Ioi v, f x ∂source := by
    rw [← Cal.cut_ray h,integral_add_measure m.restrict m.restrict]

theorem read_half (m : Ready p a) (y : ℝ) (l : Bool) :
        (∫ x in Ioi (a.t l), row y (p.receiver y) l (enc p l x) ∂source) =
            (read p a y).half l := by
    have e (i : Index) : a.atPrev l i ≤ a.atCut l i :=
        ((m.basic.valid l i).1.trans (m.basic.valid l i).2).le
    have r := row_int m.stat y (p.receiver y) l
    rw [ray_add r (show a.t l ≤ a.v l from e 1),ray_add r (show a.v l ≤ a.u l from e 2),
        ray_add r (show a.u l ≤ a.w l from e 3),ray_add r (show a.w l ≤ a.y l from e 4),
        ray_add r (show a.y l ≤ a.h l from e 5)]
    simp only [Reading.half,Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty,
        add_zero,add_assoc]
    rfl

theorem read_balanced (m : Ready p a) (y : ℝ) : (read p a y).Balanced := by
    have j := term_int p.measurable_signal y (p.receiver y)
    have d : -a.t true ≤ a.t false :=
        ((m.basic.valid false 0).1.trans (m.basic.valid false 0).2).le
    have v := balance m.stat y
    rw [← source_parts d,integral_add_measure (j.restrict.add_measure j.restrict) j.restrict,
        integral_add_measure j.restrict j.restrict,
        reflect_int p (term_cont _ _).measurable (Iio _)] at v
    have t : ((-·) ⁻¹' Iio (-a.t true)) = Ioi (a.t true) := by ext; simp
    rw [t] at v
    intro l
    have b : (read p a y).band l 0 = (read p a y).band false 0 := by
        cases l
        · rfl
        exact read_central _ _ _
    rw [b,← read_half m,← read_half m]
    exact v

end Panel

namespace Panel

open Quad

/-! Scalar tests on an exterior ray. The mixed observation is evaluated
on the first law. This separates translation of the test from variation
of the physical measure in the bounded Lipschitz norm. -/

def admissible (h b x u : ℝ) : Prop :=
    b ≤ u ∧ u ≤ 2*|x|+6 ∧ (x < h+5.2 → u-b ≤ (1/13)*(x-h))

def Ray (l : Bool) (h y g r : ℝ) : Prop :=
    ∃ b ∈ Icc (44.441:ℝ) 44.709, Hull (source.restrict (Ioi h))
        (fun x z => ∃ u, admissible h b x u ∧ z = row y g l u) r

def Dual (l : Bool) (y g c : ℝ) : Prop :=
    0 < c ∧ (∀ u, 44.441 ≤ u → |row y g l u| ≤ c) ∧
    ∀ u v, 44.441 ≤ u → 44.441 ≤ v → |row y g l u - row y g l v| ≤ c*|u-v|

def RayGap (l : Bool) (h y g r Y G R d : ℝ) : Prop :=
    ∃ b ∈ Icc (44.441:ℝ) 44.709, ∃ m : ℝ,
        (∀ c, Dual l Y G c → |m-R| ≤ c*(d*survival 40.312)) ∧
        ∀ α β : ℝ, Below (source.restrict (Ioi h)) (fun x z =>
            ∃ u, admissible h b x u ∧ z = α*row y g l u + β*row Y G l u) (α*r+β*m)

variable {p q : Policy} {a b : Chart} {y g c d x : ℝ} {l : Bool}

theorem Ready.tail (m : Ready p a) (l : Bool) (j : a.h l < x) :
        admissible (a.h l) (after p l (a.h l)) x (enc p l x) := by
    refine ⟨(m.stat.ordered_side l).rightLim_le j,?_,fun k => m.strip l x ⟨j,k⟩⟩
    apply (le_abs_self _).trans
    cases l
    · exact m.growth x
    simpa [enc,turn,reflect] using m.growth (-x)

theorem Ready.ray (m : Ready p a) (y : ℝ) (l : Bool) :
        Ray l (a.h l) y (read p a y).g ((read p a y).ray l) := by
    refine ⟨_,m.out l,hull (row_int m.stat y _ l).restrict ?_ rfl⟩
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x k
    exact ⟨_,m.tail l k,rfl⟩

def clipped (l : Bool) (y g c u : ℝ) := row y g l (max 44.441 u) / c

theorem Dual.clamp (h : Dual l y g c) :
        (∀ x, |clipped l y g c x| ≤ 1) ∧
        ∀ x z, |clipped l y g c x - clipped l y g c z| ≤ |x-z| := by
    constructor
    · intro x
      rw [clipped,abs_div,abs_of_pos h.1,div_le_one h.1]
      exact h.2.1 _ (le_max_left _ _)
    intro x z
    rw [clipped,clipped,← sub_div,abs_div,abs_of_pos h.1,div_le_iff₀ h.1,mul_comm]
    refine (h.2.2 _ _ (le_max_left _ _) (le_max_left _ _)).trans
        (mul_le_mul_of_nonneg_left ?_ h.1.le)
    simp only [max_def]
    split_ifs <;> rw [abs_le] <;> constructor <;>
        linarith [le_abs_self (x-z),neg_le_abs (x-z)]

theorem Ready.clip (m : Ready p a) (l : Bool) (y g c : ℝ) :
        exteriorTest p a l (clipped l y g c) = exteriorTest p a l (row y g l)/c := by
    unfold exteriorTest
    rw [← integral_div]
    apply setIntegral_congr_fun measurableSet_Ioi
    intro x k
    have j := (m.out l).1.trans (m.tail l k).1
    simp only [clipped,max_eq_right j]

theorem ready_gap (m : Ready p a) (n : Ready q b) (h : BLBound p a q b d)
        (y Y : ℝ) (l : Bool) :
        RayGap l (a.h l) y (read p a y).g ((read p a y).ray l)
            Y (read q b Y).g ((read q b Y).ray l) d := by
    let g := q.receiver Y
    refine ⟨_,m.out l,exteriorTest p a l (row Y g l),?_,?_⟩
    · intro c k
      have j := h l _ k.clamp.1 k.clamp.2
      rw [m.clip,n.clip,← sub_div,abs_div,abs_of_pos k.1,div_le_iff₀ k.1,mul_comm] at j
      exact j
    intro α β
    have i := ((row_int m.stat y (p.receiver y) l).restrict (s := Ioi (a.h l))).const_mul α
    have j := ((row_int m.stat Y g l).restrict (s := Ioi (a.h l))).const_mul β
    refine Quad.below (i.add j) ?_ ?_
    · filter_upwards [ae_restrict_mem measurableSet_Ioi] with x k
      exact ⟨_,m.tail l k,rfl⟩
    simp only [Pi.add_apply,integral_add i j,integral_const_mul]
    exact le_rfl

end Panel

end

end Witsenhausen.Anchor

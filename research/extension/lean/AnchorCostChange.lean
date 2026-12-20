import AnchorAffineIntegral

/-! Add the finite core contributions exactly once. Only the outer
piece on the forward side has a moving primitive boundary, and its
coefficient is the average outgoing action at the fifth cut. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Occupied

open Panel Reference

variable {p q : Policy} {a b : Chart} {g : ℝ → ℝ} {d C : ℝ} {l : Bool}

def leftValue (p : Policy) (a : Chart) (l : Bool) := after p l (a.y l)

def average (p : Policy) (a : Chart) (q : Policy) (b : Chart) (l : Bool) :=
    (leftValue p a l+leftValue q b l)/2

def bill (p : Policy) (a : Chart) (q : Policy) (b : Chart) (l : Bool) :=
    average p a q b l * (a.h l-b.h l)

theorem left_value (h : Root p a) (l : Bool) : leftValue p a l ∈ Icc (35.87:ℝ) 36.3 := by
    have e : a.y l ≤ a.h l := by
        linarith only [(h.core.sides l).fifth.2,(h.core.sides l).sixth.1]
    have z := (h.core.sides l).fifth_range _ (left_mem_Icc.mpr e)
    rwa [trace,if_pos rfl] at z

theorem Paired.average_range (h : Paired p a q b d) (l : Bool) :
        average p a q b l ∈ Icc (35.87:ℝ) 36.3 := by
    obtain ⟨u,v⟩ := left_value h.one l
    obtain ⟨w,y⟩ := left_value h.two l
    unfold average
    constructor <;> linarith

theorem panel_int (h : Root p a) (f : Fixed g) (k : Kind) (l : Bool) (i : Index) (r : Bool) :
        Integrable (fun z => (panel p a l i r z).val k g) Shape.uniform :=
    have e : Valid i (a.atPrev l i) (a.atCut l i) := (of_root h).basic.valid l i
    node_int ((h.core.sides l).lip i) f k (e.range r).1 (e.range r).2.1 (e.range r).2.2

theorem Paired.block_le (h : Paired p a q b d) (s : ChangeCells) (f : Fixed g)
        (k : Kind) (l : Bool) (i : Index) :
        |block k g p a l i - block k g q b l i - innerBoundary k i true (bill p a q b l)| ≤
            (baseCap k i false+baseCap k i true)*d := by
    have v (r : Bool) := matched (A := panel p a l i r) (B := panel q b l i r)
        (k := k) f (panel_int h.one f k l i r) (panel_int h.two f k l i r)
        (fun _ z => s.inner _ _ _ h.edges l i r _ z _ _
            (cap_sample h.one l i r z) (cap_sample h.two l i r z)
            (h.close l i r z) _ (h.average_range l) k)
    have a₁ : innerBoundary k i false (bill p a q b l) = 0 := by simp [innerBoundary]
    have e := v false
    have u := v true
    change |_ - _ - innerBoundary k i false (bill p a q b l)| ≤ _ at e
    change |_ - _ - innerBoundary k i true (bill p a q b l)| ≤ _ at u
    rw [a₁,sub_zero] at e
    rw [panel_eq h.one f,panel_eq h.two f,Fintype.sum_bool,Fintype.sum_bool,abs_le]
    constructor <;> linarith only [(abs_le.mp e).1,(abs_le.mp e).2,
        (abs_le.mp u).1,(abs_le.mp u).2]

def forward (k : Kind) (g : ℝ → ℝ) (p : Policy) (a : Chart) (l : Bool) :=
    ∑ i : Index, block k g p a l i

def opposite (k : Kind) (g : ℝ → ℝ) (p : Policy) (a : Chart) (l : Bool) :=
    ∑ i : Fin 5, block k g p a l i.succ

def centerBound (k : Kind) : ℝ := if k = .money then 0.004 else 0.80

theorem charges (k : Kind) :
        (∑ i : Index, (baseCap k i false+baseCap k i true)) ≤ centerBound k ∧
        (k ≠ .head → (∑ i : Fin 5, (baseCap k i.succ false+baseCap k i.succ true)) ≤
            if k = .money then 0.004 else 0.03) := by
    cases k <;> simp +decide [Fin.sum_univ_succ,baseCap,centerBound] <;> norm_num

theorem Paired.forward_le (h : Paired p a q b d) (s : ChangeCells) (f : Fixed g)
        (k : Kind) (l : Bool) :
        |forward k g p a l - forward k g q b l -
            (if k = .head then bill p a q b l else 0)| ≤ centerBound k*d := by
    have u : (∑ i : Index, innerBoundary k i true (bill p a q b l)) =
            if k = .head then bill p a q b l else 0 := by
        cases k <;> simp +decide [innerBoundary]
    rw [← u,forward,forward,← Finset.sum_sub_distrib,← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum
        fun i _ => h.block_le s f k l i).trans ?_)
    rw [← Finset.sum_mul]
    exact mul_le_mul_of_nonneg_right (charges k).1 h.pos.le

theorem Paired.opposite_le (h : Paired p a q b d) (s : ChangeCells) (f : Fixed g)
        (k : Kind) (u : k ≠ .head) (l : Bool) :
        |opposite k g p a l - opposite k g q b l| ≤
            (if k = .money then 0.004 else 0.03)*d := by
    have v (i : Fin 5) :
            |block k g p a l i.succ-block k g q b l i.succ| ≤
                (baseCap k i.succ false+baseCap k i.succ true)*d := by
        simpa only [innerBoundary,u,false_and,if_false,sub_zero] using h.block_le s f k l i.succ
    rw [opposite,opposite,← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum fun i _ => v i).trans ?_)
    rw [← Finset.sum_mul]
    exact mul_le_mul_of_nonneg_right ((charges k).2 u) h.pos.le

end Occupied

namespace Occupied

open Panel Distance Lateral

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ} {d z t x y : ℝ}

/-! Fractional coordinates on an exterior layer. The signal speed
uses the smaller relative input and the actual difference in lengths. -/

def layer (p : Policy) (a : Chart) (l : Bool) (n : ℕ) :=
    nodeAt p l (a.cut l n) (a.cut l (n+1)) (a.cut l n) (a.cut l (n+1))

theorem relpos (h : Root p a) (l : Bool) (n : ℕ) (e : z ∈ Icc (0:ℝ) 1) :
        a.len l n*z ∈ Icc 0 (a.len l n) := by
    have k : 0 ≤ a.len l n := le_trans (by norm_num) (h.length l n).1
    exact ⟨mul_nonneg k e.1,mul_le_of_le_one_right k e.2⟩

structure InLayer (A : Node) (s : ℝ) : Prop where
    source : s ≤ A.x
    signal : |A.v| ≤ 2*A.x+6
    width : A.w ∈ Icc 0 A.x

theorem layer_limits (h : Root p a) (l : Bool) (n : ℕ) (e : z ∈ Icc (0:ℝ) 1) :
        InLayer (layer p a l n z) (a.cut l n) := by
    let j := band p a l n
    have b : Zone j := root_zone h l n
    have w : Physical p l j false 23 := physical_root h l n
    have i := mix_mem w.hi.le e
    have t := w.trace_range i
    have k : j.length ≤ 1.24*j.E := b.next.step.2
    have d : j.E ≤ 0.30*j.T := b.next.distance.2
    have u : 40.312 ≤ j.T := b.level
    have m : j.length ≤ j.T := by linarith only [k,d,u]
    have v : 0.03*j.T+1.9 ≤ j.b-j.T ∧ j.b-j.T ≤ 0.056*j.T+3.5 := b.here.shift
    refine ⟨i.1,?_,⟨sub_nonneg.mpr w.hi.le,m.trans i.1⟩⟩
    change |trace p l j.T j.V (mix j.T j.V z)| ≤ 2*mix j.T j.V z+6
    rw [abs_le]
    constructor <;> linarith only [t.1,t.2,i.1,u,m,v.1,v.2]

theorem layer_speed (h : Paired p a q b d) (l : Bool) (n : ℕ) (e : z ∈ Icc (0:ℝ) 1) :
        let A := layer p a l n z
        let B := layer q b l n z
        let D := Distance.scale d n
        |A.x-B.x| ≤ 24*D ∧ |A.v-B.v| ≤ 2.41*D ∧ |A.w-B.w| ≤ 25*D := by
    let D := Distance.scale d n
    have u := (h.bounds l n).2
    have v := (h.bounds l (n+1)).2
    rw [scale_succ] at v
    have m := h.length l n
    have k : 0 ≤ D := (scale_pos h.pos n).le
    refine ⟨?_,?_,m⟩
    · let A := a.cut l n-b.cut l n
      let B := a.cut l (n+1)-b.cut l (n+1)
      change |mix (a.cut l n) _ z-mix (b.cut l n) _ z| ≤ 24*D
      rw [show mix (a.cut l n) (a.cut l (n+1)) z-mix (b.cut l n) (b.cut l (n+1)) z =
          (1-z)*A+z*B by unfold A B mix; ring]
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul,abs_mul,abs_of_nonneg (sub_nonneg.mpr e.2),abs_of_nonneg e.1]
      have a' : |A| ≤ 24*D := u.trans (by change D ≤ 24*D; linarith only [k])
      have b' : |B| ≤ 24*D := v
      exact (add_le_add (mul_le_mul_of_nonneg_left a' (sub_nonneg.mpr e.2))
          (mul_le_mul_of_nonneg_left b' e.1)).trans_eq (by ring)
    have b' := h.traces (relpos h.one l n e) (relpos h.two l n e)
    refine b'.trans ?_
    rw [← sub_mul,abs_mul,abs_of_nonneg e.1]
    have f := mul_le_of_le_one_right (abs_nonneg (a.len l n-b.len l n)) e.2
    have i := mul_le_mul_of_nonneg_right
        (min_le_right (min (a.len l n*z) (b.len l n*z)) 8) k
    unfold D at *
    linarith only [m,f,i,k]

theorem mix_alt (x y z : ℝ) : mix x y z = (1-z)*x+z*y := by unfold mix; ring

theorem mix_mono {X Y : ℝ} (u : x ≤ X) (v : y ≤ Y) (e : t ∈ Icc (0:ℝ) 1) :
        mix x y t ≤ mix X Y t := by
    rw [mix_alt,mix_alt X]
    exact add_le_add (mul_le_mul_of_nonneg_left u (sub_nonneg.mpr e.2))
        (mul_le_mul_of_nonneg_left v e.1)

theorem InLayer.along {A B : Node} (u : InLayer A x) (v : InLayer B y)
        (e : t ∈ Icc (0:ℝ) 1) : InLayer (A.along B t) (min x y) := by
    refine ⟨?_,?_,⟨?_,mix_mono v.width.2 u.width.2 e⟩⟩
    · simpa only [mix,sub_self,zero_mul,add_zero,Node.along] using mix_mono
          ((min_le_right x y).trans v.source) ((min_le_left x y).trans u.source) e
    · simp only [Node.along,abs_le]
      constructor
      · exact le_trans (by unfold mix; exact le_of_eq (by ring))
            (mix_mono (abs_le.mp v.signal).1 (abs_le.mp u.signal).1 e)
      exact (mix_mono (abs_le.mp v.signal).2 (abs_le.mp u.signal).2 e).trans_eq
          (by unfold mix; ring)
    simpa only [mix,sub_self,zero_mul,add_zero,Node.along] using mix_mono v.width.1 u.width.1 e

end Occupied

namespace Occupied

open Distance Lateral

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ} {d z x : ℝ} {g : ℝ → ℝ}

/-! An exterior rate bound at the interpolated point suffices. Half
of the Gaussian exponent is reserved to sum the variations over all
retained bands, uniformly in the truncation. -/

theorem half_drop (h : Paired p a q b d) (l : Bool) (n : ℕ)
        (e : min (a.cut l n) (b.cut l n) ≤ x) :
        H ≤ x ∧ Real.exp (-exponent H x/2) ≤ 0.001^n := by
    have v : H ≤ x := (le_min (show H ≤ a.cut l n from (root_zone h.one l n).level)
        (show H ≤ b.cut l n from (root_zone h.two l n).level)).trans e
    have c : sourcePDF x ≤ decay^n*sourcePDF H := by
        rcases min_le_iff.mp e with i|i
        · exact (sourcePDF_mono (le_trans
            (by norm_num : (0:ℝ) ≤ 40.312) (root_zone h.one l n).level) i).trans
                (decay_bound h.one l n).2
        exact (sourcePDF_mono (le_trans
            (by norm_num : (0:ℝ) ≤ 40.312) (root_zone h.two l n).level) i).trans
                (decay_bound h.two l n).2
    rw [density_fall H,mul_le_mul_iff_left₀ (sourcePDF_pos _)] at c
    refine ⟨v,le_of_sq_le_sq ?_ (by positivity)⟩
    rw [pow_two,← Real.exp_add,add_halves,← pow_mul,mul_comm n, pow_mul,
        show (0.001:ℝ)^2 = decay by norm_num [decay]]
    exact c

theorem layer_test (h : Paired p a q b d) (c : ChangeCells)
        (k : Kind) (e : k ≠ .head) (l : Bool) (n : ℕ) (i : z ∈ Icc (0:ℝ) 1) :
        (layer p a l n z).Test (layer q b l n z) k 0
            (0.0002*d*(1-0.024)*0.024^n) := by
    let A := layer p a l n z
    let B := layer q b l n z
    let D := Distance.scale d n
    have y : 0 < D := scale_pos h.pos n
    obtain ⟨a₁,a₂,a₃⟩ := layer_speed h l n i
    intro t ht r s u v w
    let C := A.along B t
    have m : InLayer C (min (a.cut l n) (b.cut l n)) :=
        (layer_limits h.one l n i).along (layer_limits h.two l n i) ht
    have j := half_drop h l n m.source
    have div {x z : ℝ} (q : |x| ≤ z*D) : |x/D| ≤ z := by
        rwa [abs_div,abs_of_pos y,div_le_iff₀ y]
    have z₁ := c.exterior C.x C.v C.w ((A.x-B.x)/D) ((A.v-B.v)/D) ((A.w-B.w)/D)
        _ _ j.1 m.signal m.width (div a₁) (div a₂) (div a₃) u v w k e
    have lin : k.rate C.x C.v C.w ((A.x-B.x)/D) ((A.v-B.v)/D) ((A.w-B.w)/D) r s =
            A.motion B k t r s / D := by
        simp only [Node.motion,C,Kind.rate,Kind.dot]
        split <;> ring
    rw [lin,abs_div,abs_of_pos y,div_le_iff₀ y] at z₁
    rw [sub_zero]
    refine z₁.trans ((mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left j.2 (by norm_num)) y.le).trans ?_)
    unfold D Distance.scale
    rw [show (0.024:ℝ) = 0.001*24 by norm_num,mul_pow]
    linarith only [mul_nonneg (pow_nonneg (by norm_num : (0:ℝ) ≤ 0.001) n)
        (mul_nonneg (pow_nonneg (by norm_num : (0:ℝ) ≤ 24) n) h.pos.le)]

def layerSum (k : Kind) (g : ℝ → ℝ) (p : Policy) (a : Chart) (l : Bool) (n : ℕ) :=
    total k g p l (a.cut l n) (a.cut l (n+1))

theorem Paired.layer_le (h : Paired p a q b d) (s : ChangeCells) (f : Fixed g)
        (k : Kind) (u : k ≠ .head) (l : Bool) (n : ℕ) :
        |layerSum k g p a l n-layerSum k g q b l n| ≤
            0.0002*d*(1-0.024)*0.024^n := by
    have u₁ := advancing h.one l (Nat.lt_succ_self n)
    have u₂ := advancing h.two l (Nat.lt_succ_self n)
    have t := matched (A := layer p a l n) (B := layer q b l n) f
        (node_int (h.one.geometry l n).lip f k le_rfl u₁ le_rfl)
        (node_int (h.two.geometry l n).lip f k le_rfl u₂ le_rfl)
        (fun _ i => layer_test h s k u l n i)
    rw [sub_zero] at t
    rw [layerSum,layerSum,total_eq k g p l le_rfl u₁ le_rfl,
        total_eq k g q l le_rfl u₂ le_rfl]
    exact t

end Occupied

namespace Occupied

open Panel Reference Distance

variable {p q : Policy} {a b : Chart} {g : ℝ → ℝ} {d u v : ℝ}

/-! Compare the two full costs by freezing each of the two endpoint
receivers. The Bayes inequalities are used only for the limiting
integrals. No optimality with respect to the encoder is needed. -/

theorem price_int (h : Root p a) (f : Fixed g) (l : Bool) :
        Integrable (envelope (enc p l) g) source := by
    have i := (Lateral.physical_root h l 0).moderate
    have m : Moderate (fun x => (enc p l x-x)^2/25 + Fixed.riskCap (enc p l x)) := by
        unfold Fixed.riskCap
        fun_prop
    refine (m.integrable 0 25).mono'
        ((conditional_continuous f.mod).measurable.comp
            (measurable_id.prodMk i.measurable)).aestronglyMeasurable ?_
    filter_upwards with x
    rw [Real.norm_eq_abs,abs_of_nonneg (envelope_nn _ _ _)]
    exact add_le_add le_rfl (f.price _)

theorem finite (h : Root p a) (f : Fixed g) : gaussianCost p.signal g ≠ ⊤ := by
    have i : Integrable (envelope p.signal g) source := price_int h f false
    have e : gaussianCost p.signal g =
            ∫⁻ x, ENNReal.ofReal (envelope p.signal g x) ∂source :=
        lintegral_congr fun x => loss_eq f.mod p.signal x
    rw [e,← ofReal_integral_eq_lintegral_ofReal i (.of_forall (envelope_nn _ _))]
    exact ENNReal.ofReal_ne_top

theorem price_real (h : Root p a) (f : Fixed g) :
        (gaussianCost p.signal g).toReal = ∫ x, envelope p.signal g x ∂source :=
    (cost_real p.measurable_signal f.mod (finite h f)).2.symm

theorem minimize_receiver (h : Root p a) (f : Fixed g) :
        (cost p).toReal ≤ (gaussianCost p.signal g).toReal := by
    let u : Policy := ⟨p.signal,g,p.measurable_signal,f.mod.measurable⟩
    have e : bayes u = p := by
        have w : p.receiver = posterior p.signal := h.equations.bayes
        cases p
        unfold bayes u
        congr
        exact w.symm
    have m : cost u ≠ ⊤ := finite (p := p) h f
    have y := bayes_le m
    rw [e] at y
    exact ENNReal.toReal_mono m y

theorem total_money (g : ℝ → ℝ) (p : Policy) (l : Bool) (e : u ≤ v) :
        total .money g p l u v = ∫ x in Ioo u v, envelope (enc p l) g x ∂source := by
    rw [source_integral measurableSet_Ioo,total,intervalIntegral.integral_of_le e,
        integral_Ioc_eq_integral_Ioo]
    rfl

def lastPrice (g : ℝ → ℝ) (p : Policy) (a : Chart) (l : Bool) :=
    ∫ x in Ioi (a.h l), envelope (enc p l) g x ∂source

theorem price_limit (h : Root p a) (f : Fixed g) (l : Bool) :
        Tendsto (fun N => ∑ n ∈ Finset.range N, layerSum .money g p a l n)
            atTop (𝓝 (lastPrice g p a l)) := by
    have y (n : ℕ) :
            layerSum .money g p a l n = part a l n (envelope (enc p l) g) :=
        total_money g p l (advancing h l (Nat.lt_succ_self n)).le
    simp_rw [y]
    exact exhaustion h l (price_int h f l)

theorem order (h : Root p a) (l : Bool) (i : Index) : a.atPrev l i < a.atCut l i :=
    ((of_root h).basic.valid l i).1.trans ((of_root h).basic.valid l i).2

theorem price_half (h : Root p a) (f : Fixed g) (l : Bool) :
        (∫ x in Ioi (a.t l), envelope (enc p l) g x ∂source) =
            opposite .money g p a l+lastPrice g p a l := by
    have i := price_int h f l
    rw [ray_add i (show a.t l ≤ a.v l from (order h l 1).le),
        ray_add i (show a.v l ≤ a.u l from (order h l 2).le),
        ray_add i (show a.u l ≤ a.w l from (order h l 3).le),
        ray_add i (show a.w l ≤ a.y l from (order h l 4).le),
        ray_add i (show a.y l ≤ a.h l from (order h l 5).le)]
    have e (j : Index) : block .money g p a l j = _ :=
        total_money g p l (order h l j).le
    simp only [opposite,e,Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty,
        add_zero,add_assoc]
    rfl

theorem reflect_price (p : Policy) (a : Chart) (f : Fixed g) :
        (∫ x in Iio (-a.t true), envelope p.signal g x ∂source) =
            ∫ x in Ioi (a.t true), envelope (enc p true) (reflect g) x ∂source := by
    have m : Measurable (envelope p.signal g) :=
        (conditional_continuous f.mod).measurable.comp (measurable_id.prodMk p.measurable_signal)
    rw [Cal.neg_source,integral_map (φ := fun x : ℝ => -x) measurable_neg.aemeasurable
        m.aestronglyMeasurable,show ((-·) ⁻¹' Iio (-a.t true)) = Ioi (a.t true)
            by ext; simp]
    apply integral_congr_ae
    filter_upwards with x
    simp only [envelope,conditional,enc,turn,if_true,risk_reflect f.mod.measurable,reflect,neg_neg]
    ring

end Occupied

namespace Occupied

open Panel Reference Distance

variable {p q : Policy} {a b : Chart} {g : ℝ → ℝ} {d : ℝ}

/-! Exhaust the exterior after the uniform finite comparisons. Compare
the limiting costs once with each fixed receiver to obtain the signed
cost bound in both directions. -/

theorem Fixed.mirror (f : Fixed g) : Fixed (reflect g) := by
    refine ⟨f.mod.reflect,fun y => ?_⟩
    simpa only [reflect,show -g (-y)-y = -(g (-y)- -y) by ring,abs_neg] using f.drift (-y)

theorem price_split (h : Root p a) (f : Fixed g) :
        (gaussianCost p.signal g).toReal =
            forward .money g p a false + lastPrice g p a false +
            (opposite .money (reflect g) p a true + lastPrice (reflect g) p a true) := by
    have i : Integrable (envelope p.signal g) source := price_int h f false
    have m : -a.t true ≤ a.t false := (order h false 0).le
    have u : (∫ x in Ioi (a.t false), envelope p.signal g x ∂source) =
            opposite .money g p a false + lastPrice g p a false :=
        price_half h f false
    rw [price_real h f,← source_parts m,integral_add_measure (i.restrict.add_measure i.restrict)
        i.restrict,integral_add_measure i.restrict i.restrict,
        reflect_price _ _ f,price_half h f.mirror,u]
    have e : block .money g p a false 0 =
            ∫ x in Ioo (-a.t true) (a.t false), envelope p.signal g x ∂source :=
        total_money g p false m
    rw [forward,Fin.sum_univ_succ,e,add_assoc _ _ (lastPrice g p a false)]
    rfl

theorem Paired.fixed_price (h : Paired p a q b d) (s : ChangeCells) (f : Fixed g) :
        |(gaussianCost p.signal g).toReal-(gaussianCost q.signal g).toReal| ≤ 0.01*d := by
    have c := h.forward_le s f .money false
    have e := h.opposite_le s f.mirror .money (by decide) true
    have r (l : Bool) {v : ℝ → ℝ} (m : Fixed v) :
            |lastPrice v p a l-lastPrice v q b l| ≤ 0.0002*d :=
        geometric (price_limit h.one m l) (price_limit h.two m l)
            (mul_nonneg (by norm_num) h.pos.le) (by norm_num : (0:ℝ) ≤ 0.024)
            (h.layer_le s m .money (by decide) l)
    have u := r false f
    have v := r true f.mirror
    simp only [centerBound,if_true,show Kind.money ≠ Kind.head by decide,
        if_false,sub_zero] at c e
    rw [price_split h.one f,price_split h.two f,abs_le]
    constructor <;> linarith only [h.pos,(abs_le.mp c).1,(abs_le.mp c).2,
        (abs_le.mp e).1,(abs_le.mp e).2,(abs_le.mp u).1,(abs_le.mp u).2,
        (abs_le.mp v).1,(abs_le.mp v).2]

theorem Paired.cost (h : Paired p a q b d) (s : ChangeCells) :
        |(cost p).toReal-(cost q).toReal| ≤ 0.01*d := by
    have u : Fixed p.receiver := fixed h.one false
    have v : Fixed q.receiver := fixed h.two false
    have w := (abs_le.mp (h.fixed_price s u)).1
    have x := (abs_le.mp (h.fixed_price s v)).2
    exact abs_le.mpr ⟨w.trans (sub_le_sub_left (minimize_receiver h.two u) _),
        (sub_le_sub (minimize_receiver h.one v) (le_refl _)).trans x⟩

end Occupied

end

end Witsenhausen.Anchor
